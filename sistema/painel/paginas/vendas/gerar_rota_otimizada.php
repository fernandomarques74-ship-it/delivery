<?php
@session_start();

require_once(__DIR__ . "/../../../conexao.php");
if (file_exists(__DIR__ . "/RotaManager.php")) {
    require_once(__DIR__ . "/RotaManager.php");
} else {
    error_log("Arquivo RotaManager.php não encontrado em " . __DIR__);
}

// Cabeçalho JSON
header('Content-Type: application/json');

// Verifica se a extensão cURL está ativa no servidor
if (!function_exists('curl_init')) {
    echo json_encode(['status' => 'erro', 'erro' => 'A extensão cURL não está ativa no seu PHP. Adicione a linha "extension=curl" no seu php.ini e reinicie o Apache.']);
    exit;
}

// 1. Configurações do Restaurante (evitando warnings)
$rest_lat = $latitude_rest ?? '';
$rest_lng = $longitude_rest ?? '';
$api_key  = $chave_api_maps ?? '';

if (empty($api_key) || empty($rest_lat)) {
    echo json_encode(['status' => 'erro', 'erro' => 'API Key ou Coordenadas do restaurante não configuradas no menu Configurações.']);
    exit;
}

// Inicializa o Gerenciador de Rota
if (class_exists('RotaManager')) { $rotaManager = new RotaManager($pdo, $api_key); }

try {
// 2. Coleta de Destinos
$ids_selecionados = $_GET['ids'] ?? '';
// Sanitização para garantir que temos apenas números e vírgulas
$ids_selecionados = preg_replace('/[^0-9,]/', '', $ids_selecionados);

if (!empty($ids_selecionados)) {
    // Verificação preventiva da coluna ref_api para evitar crash em sistemas desatualizados
    $checkCol = $pdo->query("SHOW COLUMNS FROM vendas LIKE 'ref_api'");
    $hasRefApi = $checkCol->rowCount() > 0;
    $colRef = $hasRefApi ? "v.ref_api, " : "";

    $query = $pdo->query("SELECT v.id, v.pedido, $colRef c.nome, c.rua, c.numero, c.bairro, c.cidade 
                          FROM vendas as v 
                          INNER JOIN clientes as c ON v.cliente = c.id 
                          WHERE v.id IN ($ids_selecionados)");
} else {
    $query = $pdo->query("SELECT v.id, v.pedido, c.nome, c.rua, c.numero, c.bairro, c.cidade 
                          FROM vendas as v 
                          INNER JOIN clientes as c ON v.cliente = c.id 
                          WHERE v.status = 'Entrega' AND v.entrega = 'Delivery'
                          ORDER BY v.id ASC");
}

if (!$query) {
    echo json_encode(['status' => 'erro', 'erro' => 'Erro na consulta de pedidos selecionados.']);
    exit;
}

$entregas_db = $query->fetchAll(PDO::FETCH_ASSOC);

if (count($entregas_db) === 0) {
    echo json_encode(['status' => 'erro', 'erro' => 'Nenhum pedido selecionado ou com status "Entrega" encontrado.']);
    exit;
}

$enderecos_originais = [];
$dados_pedidos = [];
$waypoints_coords = [];

foreach ($entregas_db as $item) {
    $addr = "{$item['rua']}, {$item['numero']} - {$item['bairro']}, {$item['cidade']} - PR";
    
    $ref_api = $item['ref_api'] ?? null;
    // Busca geolocalização
    $geo = (isset($rotaManager)) ? $rotaManager->getOrGeocode($item['id'], $item['nome'], $addr, $ref_api) : null;

    if ($geo) {
        $waypoints_coords[] = $geo['latitude'] . "," . $geo['longitude'];
        $dados_pedidos[] = [
            'db_id' => $geo['id'] ?? 0,
            'pedido' => $item['pedido'],
            'cliente' => $item['nome'],
            'endereco' => $addr,
            'coords' => "{$geo['latitude']},{$geo['longitude']}"
        ];
    }
}

if (count($waypoints_coords) === 0) {
    echo json_encode(['status' => 'erro', 'erro' => 'O Google não conseguiu encontrar as coordenadas dos endereços. Verifique se a Geocoding API está ativa.']);
    exit;
}

// 3. Montar URL para Otimização (Directions API)
$origin = "{$rest_lat},{$rest_lng}";
$waypoints_str = "optimize:true|" . implode('|', $waypoints_coords);

$url_otimizacao = "https://maps.googleapis.com/maps/api/directions/json?origin=" . urlencode($origin) . "&destination=" . urlencode($origin) . "&waypoints=" . urlencode($waypoints_str) . "&key=$api_key";

$ch = curl_init();
curl_setopt($ch, CURLOPT_URL, $url_otimizacao);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false); // Necessário para XAMPP/Localhost

$response = curl_exec($ch);

if (curl_errno($ch)) {
    $error_msg = curl_error($ch);
    curl_close($ch);
    echo json_encode(['status' => 'erro', 'erro' => 'Erro de conexão cURL: ' . $error_msg]);
    exit;
}
curl_close($ch);

$data = json_decode($response, true);

if (isset($data['status']) && $data['status'] === 'OK') {
    // O Google nos dá a ordem otimizada no campo [waypoint_order]
    $ordem_otimizada = $data['routes'][0]['waypoint_order'];
    $coords_ordenadas = [];
    $pedidos_ordenados = [];
    
    foreach ($ordem_otimizada as $posicao => $index) {
        $p = $dados_pedidos[$index];
        $coords_ordenadas[] = $p['coords'];
        $pedidos_ordenados[] = $p;
        
        if (isset($rotaManager) && $p['db_id'] > 0) {
            $rotaManager->atualizarOrdem($p['db_id'], ($posicao + 1));
        }
    }

    // 4. Gerar Link Final para o App do Motoboy
    // Passamos os endereços já na ordem que o Google otimizou
    $link_final = "https://www.google.com/maps/dir/?api=1&origin=" . urlencode($origin) . 
                  "&destination=" . urlencode($origin) . 
                  "&waypoints=" . urlencode(implode('|', $coords_ordenadas)) . 
                  "&travelmode=driving";

    echo json_encode([
        'status' => 'sucesso',
        'total_paradas' => count($pedidos_ordenados),
        'link_rota' => $link_final,
        'pedidos' => $pedidos_ordenados
    ], JSON_UNESCAPED_SLASHES);

} elseif (isset($data['status'])) {
    echo json_encode(['status' => 'erro', 
        'erro' => 'Erro na API do Google: ' . $data['status'],
        'detalhes' => $data['error_message'] ?? 'Verifique o faturamento e permissões da chave.'
    ]);
} else {
    echo json_encode(['status' => 'erro', 
        'erro' => 'Resposta inválida da API do Google.',
        'detalhes' => $response
    ]);
}
} catch (Exception $e) {
    echo json_encode([
        'status' => 'erro',
        'erro' => 'Exceção interna: ' . $e->getMessage()
    ]);
}
?>
