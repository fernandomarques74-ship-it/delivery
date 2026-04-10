<?php 

require_once("../../../conexao.php");

$tabela = 'mesas';



$id = $_POST['id'];

$query = $pdo->prepare("DELETE FROM $tabela WHERE id = :id");
$query->bindValue(":id", $id);
$query->execute();

echo 'Excluído com Sucesso';

?>