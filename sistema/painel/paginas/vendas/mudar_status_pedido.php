<?php
require_once("../../../conexao.php");

$id = $_POST['id'];
$novoStatus = $_POST['status'];

try {
    $stmt = $pdo->prepare("UPDATE vendas SET status = :status WHERE id = :id");
    $stmt->bindValue(':status', $novoStatus);
    $stmt->bindValue(':id', $id);
    $stmt->execute();
    echo 'Status alterado com sucesso!';
} catch (PDOException $e) {
    echo 'Erro ao alterar status: ' . $e->getMessage();
}
?>