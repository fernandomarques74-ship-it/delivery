<?php
require_once("../../../conexao.php");

// Definindo cabeçalho JSON para a resposta da API
header('Content-Type: application/json');

/**
 * 1. TRATAMENTO DE SEGURANÇA E CONFIGURAÇÕES
 * Recuperamos as coordenadas do restaurante e a chave da API do Maps.
 * Usamos o operador null coalescing (??) para evitar avisos de "Undefined variable" no error_log.
 */
$rest_lat = $latitude_rest ?? '';
$rest_lng = $longitude_rest ?? '';
$api_key  = $chave_api_maps ?? '';
$nome_rest = $nome_sistema ?? 'Restaurante';

if (empty($api_key) || empty($rest_lat) || empty($rest_lng)) {
    echo json_encode(['erro' => 'Configurações de API ou coordenadas do restaurante não encontradas no banco de dados.']);
    exit;
}

/**
 * 2. CONSULTA DE PEDIDOS LOCAIS
 * Buscamos pedidos com status 'Entrega' vinculando a tabela clientes para obter o endereço completo.
 */
$query = $pdo->query("SELECT v.id, c.nome as cliente, c.rua, c.numero, c.bairro, c.cidade 
                      FROM vendas as v 
                      INNER JOIN clientes as c ON v.cliente = c.id 
                      WHERE v.status = 'Entrega' 
                      AND v.entrega = 'Delivery' 
                      ORDER BY v.id ASC");
$pedidos_locais = $query->fetchAll(PDO::FETCH_ASSOC);

/**
 * 3. INTEGRAÇÃO IFOOD (MOCK)
 * Estrutura preparada para integração via cURL com a API oficial do iFood futuramente.
 */
$pedidos_ifood = [
    [
        'id' => 'IF-7750',
        'cliente' => 'Marcos (iFood)',
        'endereco' => 'Rua XV de Novembro, 1200 - Centro, Curitiba - PR'
    ],
    [
        'id' => 'IF-7751',
        'cliente' => 'Julia (iFood)',
        'endereco' => 'Avenida República Argentina, 2100 - Água Verde, Curitiba - PR'
    ]
];

/**
 * 4. UNIFICAÇÃO DOS PONTOS DE ENTREGA
 */
$pontos_entrega = [];

foreach ($pedidos_locais as $p) {
    $endereco_formatado = "{$p['rua']}, {$p['numero']} - {$p['bairro']}, {$p['cidade']} - PR";
    $pontos_entrega[] = [
        'id' => $p['id'], 
        'cliente' => $p['cliente'], 
        'fonte' => 'Sistema Local', 
        'endereco' => $endereco_formatado
    ];
}

foreach ($pedidos_ifood as $if) {
    $pontos_entrega[] = [
        'id' => $if['id'], 
        'cliente' => $if['cliente'], 
        'fonte' => 'iFood', 
        'endereco' => $if['endereco']
    ];
}

if (empty($pontos_entrega)) {
    echo json_encode(['mensagem' => 'Nenhum pedido pendente para roteirização no momento.']);
    exit;
}

/**
 * 5. GEOCODIFICAÇÃO (Endereço -> Coordenadas)
 */
$waypoints_coords = [];
$lista_com_coordenadas = [];

foreach ($pontos_entrega as $ponto) {
    $url_geo = "https://maps.googleapis.com/maps/api/geocode/json?address=" . urlencode($ponto['endereco']) . "&key=" . $api_key;
    $resp_geo = @file_get_contents($url_geo);
    $data_geo = json_decode($resp_geo);

    if ($data_geo && $data_geo->status == 'OK') {
        $loc = $data_geo->results[0]->geometry->location;
        $waypoints_coords[] = "{$loc->lat},{$loc->lng}";
        
        $ponto['lat'] = $loc->lat;
        $ponto['lng'] = $loc->lng;
        $lista_com_coordenadas[] = $ponto;
    }
}

/**
 * 6. OTIMIZAÇÃO DE ROTA (Google Directions API)
 */
$origin = "{$rest_lat},{$rest_lng}";
$waypoints_param = "optimize:true|" . implode('|', $waypoints_coords);

$url_dir = "https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$origin&waypoints=$waypoints_param&key=$api_key";
$data_dir = json_decode(@file_get_contents($url_dir));

if ($data_dir && $data_dir->status == 'OK') {
    $ordem_indices = $data_dir->routes[0]->waypoint_order;
    $pedidos_ordenados = [];
    foreach ($ordem_indices as $idx) { 
        $pedidos_ordenados[] = $lista_com_coordenadas[$idx]; 
    }

    // Link final: usamos a ordem já otimizada pelo Directions API para o link do Maps do entregador
    $coords_finais = array_map(function($p) { return "{$p['lat']},{$p['lng']}"; }, $pedidos_ordenados);
    $link_maps = "https://www.google.com/maps/dir/?api=1&origin=$origin&destination=$origin&waypoints=" . urlencode(implode('|', $coords_finais)) . "&travelmode=driving";

    echo json_encode([
        'status' => 'sucesso',
        'restaurante' => $nome_rest,
        'total_pedidos' => count($pedidos_ordenados),
        'link_rota' => $link_maps, 
        'pedidos_ordenados' => $pedidos_ordenados
    ], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
} else {
    echo json_encode([
        'erro' => 'Não foi possível otimizar a rota.',
        'status_google' => $data_dir->status ?? 'Erro de conexão'
    ]);
}