<?php
require_once("../../../conexao.php");

// Definindo cabeçalho JSON para a resposta
header('Content-Type: application/json');

// 1. Recuperar Configurações do Restaurante (já extraídas no conexao.php)
// Garantindo que as variáveis existam para evitar Warnings
$rest_lat = $latitude_rest ?? '';
$rest_lng = $longitude_rest ?? '';
$api_key  = $chave_api_maps ?? '';

if (empty($api_key) || empty($rest_lat) || empty($rest_lng)) {
    echo json_encode(['erro' => 'Configurações de API ou Coordenadas do Restaurante não encontradas.']);
    exit;
}

// 2. Consultar Pedidos Locais (Preparando ou Entrega)
$query = $pdo->query("SELECT v.id, v.cliente as id_cliente, c.rua, c.numero, c.bairro, c.cidade 
                      FROM vendas as v 
                      INNER JOIN clientes as c ON v.cliente = c.id 
                      WHERE (v.status = 'Preparando' OR v.status = 'Entrega') 
                      AND v.entrega = 'Delivery' 
                      ORDER BY v.id ASC");
$pedidos_locais = $query->fetchAll(PDO::FETCH_ASSOC);

// 3. Simular/Integrar Pedidos iFood (Exemplo de estrutura vindo da API)
$pedidos_ifood = [
    [
        'id' => 'IF-9981',
        'cliente' => 'João iFood (Simulado)',
        'endereco' => 'Rua XV de Novembro, 500 - Centro, Curitiba - PR'
    ],
    [
        'id' => 'IF-9982',
        'cliente' => 'Maria iFood (Simulado)',
        'endereco' => 'Avenida Sete de Setembro, 3000 - Rebouças, Curitiba - PR'
    ]
];

// 4. Padronizar todos os endereços para Geocodificação
$pontos_entrega = [];

// Processar Locais
foreach ($pedidos_locais as $p) {
    $endereco_completo = "{$p['rua']}, {$p['numero']} - {$p['bairro']}, {$p['cidade']} - PR";
    $pontos_entrega[] = ['id' => $p['id'], 'origem' => 'Sistema Local', 'endereco' => $endereco_completo];
}

// Processar iFood
foreach ($pedidos_ifood as $if) {
    $pontos_entrega[] = ['id' => $if['id'], 'origem' => 'iFood', 'endereco' => $if['endereco']];
}

if (count($pontos_entrega) === 0) {
    echo json_encode(['status' => 'vazio', 'mensagem' => 'Nenhum pedido para entrega no momento.']);
    exit;
}

// 5. Função de Geocodificação e Construção de Waypoints
$waypoints = [];
$pontos_com_coordenadas = [];

foreach ($pontos_entrega as $ponto) {
    $url_geo = "https://maps.googleapis.com/maps/api/geocode/json?address=" . urlencode($ponto['endereco']) . "&key=" . $api_key;
    $resp_geo = @file_get_contents($url_geo);
    $data_geo = json_decode($resp_geo);

    if ($data_geo && $data_geo->status == 'OK') {
        $loc = $data_geo->results[0]->geometry->location;
        $coord = "{$loc->lat},{$loc->lng}";
        $waypoints[] = $coord;
        
        // Guardamos as coordenadas para uso posterior
        $ponto['lat'] = $loc->lat;
        $ponto['lng'] = $loc->lng;
        $pontos_com_coordenadas[] = $ponto;
    }
}

// 6. Solicitar Otimização de Rota ao Google Directions API
// O objetivo aqui é obter a ordem correta dos endereços (Waypoints)
$origin = "{$rest_lat},{$rest_lng}";
$destination = "{$rest_lat},{$rest_lng}"; // Retorno ao restaurante
$waypoints_str = "optimize:true|" . implode('|', $waypoints);

$url_directions = "https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$destination&waypoints=$waypoints_str&key=$api_key";

$resp_dir = @file_get_contents($url_directions);
$data_dir = json_decode($resp_dir);

if ($data_dir && $data_dir->status == 'OK') {
    $ordem_indices = $data_dir->routes[0]->waypoint_order;
    $lista_ordenada = [];

    // Montando a lista na sequência otimizada
    foreach ($ordem_indices as $index) {
        $lista_ordenada[] = $pontos_com_coordenadas[$index];
    }

    // 7. Gerar Link Final do Google Maps para o Entregador
    // Nota: O link do Google Maps para o usuário final não suporta optimizeWaypoints, 
    // por isso passamos os waypoints já na ordem que o Directions API nos deu.
    $coords_ordenadas = array_map(function($p) { return "{$p['lat']},{$p['lng']}"; }, $lista_ordenada);
    $google_maps_link = "https://www.google.com/maps/dir/?api=1&origin=" . urlencode($origin) . "&destination=" . urlencode($destination) . "&waypoints=" . urlencode(implode('|', $coords_ordenadas)) . "&travelmode=driving";

    echo json_encode([
        'restaurante' => $nome_sistema ?? 'Delivery',
        'total_pedidos' => count($lista_ordenada),
        'rota_otimizada' => $lista_ordenada,
        'mapa_link' => $google_maps_link,
        'status' => 'sucesso'
    ], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
} else {
    echo json_encode([
        'erro' => 'Não foi possível otimizar a rota.',
        'status_google' => $data_dir->status ?? 'Erro desconhecido'
    ]);
}

?>