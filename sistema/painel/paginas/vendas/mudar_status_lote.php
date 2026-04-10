<?php
require_once("../../../conexao.php");

$ids = $_POST['ids'];
$entregador = $_POST['entregador'];
$status = $_POST['status'];

try {
    // Atualiza status e entregador para todos os IDs enviados no lote
    $pdo->query("UPDATE vendas SET status = '$status', entregador = '$entregador' WHERE id IN ($ids)");
    echo 'Sucesso';
} catch (Exception $e) {
    echo 'Erro ao atualizar pedidos: ' . $e->getMessage();
}
?>