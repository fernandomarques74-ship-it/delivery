<?php
require_once("../../sistema/conexao.php");

header('Content-Type: application/json');

// Mock de um pedido iFood
// Em uma integração real, esses dados viriam da API do iFood (via cURL, por exemplo)
$mock_ifood_order = [
    'ifood_order_id' => 'IFD-' . time() . rand(100, 999), // ID único do iFood
    'customer_name' => 'Cliente iFood (Simulado)',
    'customer_phone' => '(99) 99999-9999', // Mock phone
    'delivery_address' => 'Rua das Flores, 123 - Centro, Curitiba - PR', // Mock address
    'total_amount' => 65.50,
    'delivery_fee' => 7.50,
    'payment_method' => 'Online (iFood)',
    'items' => [
        ['name' => 'Pizza Grande', 'quantity' => 1, 'price' => 45.00],
        ['name' => 'Coca-Cola 2L', 'quantity' => 1, 'price' => 13.00],
    ]
];

// 1. Encontrar ou criar cliente no sistema local
$cliente_id = 0;
$cliente_nome = $mock_ifood_order['customer_name'];
$cliente_telefone = preg_replace('/[^0-9]/', '', $mock_ifood_order['customer_phone']); // Limpa o telefone
$endereco_partes = explode(' - ', $mock_ifood_order['delivery_address']);
$rua_numero = explode(', ', $endereco_partes[0]);
$rua = $rua_numero[0] ?? '';
$numero = $rua_numero[1] ?? '';
$bairro_cidade = explode(', ', $endereco_partes[1]);
$bairro = $bairro_cidade[0] ?? '';
$cidade = $bairro_cidade[1] ?? '';
$complemento = ''; // Mock, pode ser vazio

// Tenta encontrar o cliente pelo telefone
$stmt_cliente = $pdo->prepare("SELECT id FROM clientes WHERE telefone = :telefone");
$stmt_cliente->bindValue(':telefone', $mock_ifood_order['customer_phone']);
$stmt_cliente->execute();
$res_cliente = $stmt_cliente->fetch(PDO::FETCH_ASSOC);

if ($res_cliente) {
    $cliente_id = $res_cliente['id'];
} else {
    // Se não encontrar, cria um novo cliente mock
    $stmt_insert_cliente = $pdo->prepare("INSERT INTO clientes (nome, telefone, rua, numero, bairro, cidade, data) VALUES (:nome, :telefone, :rua, :numero, :bairro, :cidade, CURDATE())");
    $stmt_insert_cliente->bindValue(':nome', $cliente_nome);
    $stmt_insert_cliente->bindValue(':telefone', $mock_ifood_order['customer_phone']);
    $stmt_insert_cliente->bindValue(':rua', $rua);
    $stmt_insert_cliente->bindValue(':numero', $numero);
    $stmt_insert_cliente->bindValue(':bairro', $bairro);
    $stmt_insert_cliente->bindValue(':cidade', $cidade);
    $stmt_insert_cliente->execute();
    $cliente_id = $pdo->lastInsertId();
}

// 2. Inserir o pedido na tabela 'vendas'
$valor_total_pedido = $mock_ifood_order['total_amount'];
$taxa_entrega_ifood = $mock_ifood_order['delivery_fee'];
$tipo_pgto_ifood = $mock_ifood_order['payment_method'];
$obs_ifood = 'Pedido iFood: ' . $mock_ifood_order['ifood_order_id'];

// Gerar um número de pedido único com prefixo IFD-
$ultimo_pedido_local = $pdo->query("SELECT pedido FROM vendas WHERE pedido LIKE 'IFD-%' ORDER BY id DESC LIMIT 1")->fetchColumn();
$novo_pedido_numero = 1;
if ($ultimo_pedido_local) {
    $partes = explode('-', $ultimo_pedido_local);
    if (count($partes) > 1 && is_numeric(end($partes))) {
        $novo_pedido_numero = (int)end($partes) + 1;
    }
}
$pedido_prefixado = 'IFD-' . $novo_pedido_numero;


$stmt_venda = $pdo->prepare("INSERT INTO vendas (cliente, valor, total_pago, troco, data, hora, status, pago, obs, taxa_entrega, tipo_pgto, usuario_baixa, entrega, mesa, nome_cliente, cupom, entregador, pago_entregador, pedido, impressao, ref_api) 
                             VALUES (:cliente, :valor, :total_pago, :troco, CURDATE(), CURTIME(), :status, :pago, :obs, :taxa_entrega, :tipo_pgto, :usuario_baixa, :entrega, :mesa, :nome_cliente, :cupom, :entregador, :pago_entregador, :pedido, :impressao, :ref_api)");

$stmt_venda->bindValue(':cliente', $cliente_id);
$stmt_venda->bindValue(':valor', $valor_total_pedido);
$stmt_venda->bindValue(':total_pago', $valor_total_pedido); // iFood orders are usually pre-paid
$stmt_venda->bindValue(':troco', 0.00);
$stmt_venda->bindValue(':status', 'Iniciado'); // Status para aparecer na esteira
$stmt_venda->bindValue(':pago', 'Sim'); // iFood orders are usually pre-paid
$stmt_venda->bindValue(':obs', $obs_ifood);
$stmt_venda->bindValue(':taxa_entrega', $taxa_entrega_ifood);
$stmt_venda->bindValue(':tipo_pgto', $tipo_pgto_ifood);
$stmt_venda->bindValue(':usuario_baixa', 0); // Pode ser um ID de usuário padrão para iFood
$stmt_venda->bindValue(':entrega', 'Delivery');
$stmt_venda->bindValue(':mesa', '');
$stmt_venda->bindValue(':nome_cliente', $cliente_nome);
$stmt_venda->bindValue(':cupom', 0.00);
$stmt_venda->bindValue(':entregador', null);
$stmt_venda->bindValue(':pago_entregador', 'Não');
$stmt_venda->bindValue(':pedido', $pedido_prefixado);
$stmt_venda->bindValue(':impressao', 'Sim'); // Pode ser 'Sim' para impressão automática
$stmt_venda->bindValue(':ref_api', $mock_ifood_order['ifood_order_id']);

try {
    $pdo->beginTransaction();
    $stmt_venda->execute();
    $venda_id = $pdo->lastInsertId();

    $pdo->commit();
    echo json_encode(['status' => 'sucesso', 'mensagem' => 'Pedido iFood simulado inserido com sucesso!', 'pedido_id' => $venda_id, 'numero_pedido' => $pedido_prefixado]);
} catch (PDOException $e) {
    $pdo->rollBack();
    echo json_encode(['status' => 'erro', 'mensagem' => 'Erro ao inserir pedido: ' . $e->getMessage()]);
}
?>