<?php 
@session_start();
require_once('../../sistema/conexao.php');

$id = $_POST['id'];
$acao = $_POST['acao'];
$sessao = isset($_SESSION['sessao_usuario']) ? $_SESSION['sessao_usuario'] : '';

$query = $pdo->prepare("SELECT * FROM guarnicoes where id = :id");
$query->bindValue(':id', $id);
$query->execute();
$res = $query->fetchAll(PDO::FETCH_ASSOC);
$id_produto = $res[0]['produto'];

$query = $pdo->prepare("SELECT * FROM produtos where id = :id_produto");
$query->bindValue(':id_produto', $id_produto);
$query->execute();
$res = $query->fetchAll(PDO::FETCH_ASSOC);
$guarnicoes = $res[0]['guarnicoes'];

$query = $pdo->prepare("SELECT * FROM temp where sessao = :sessao and tabela = 'guarnicoes' and carrinho = '0'");
$query->bindValue(':sessao', $sessao);
$query->execute();
$res = $query->fetchAll(PDO::FETCH_ASSOC);
$total_guarnicoes = @count($res);

if($acao != 'Não'){
    if($total_guarnicoes >=  $guarnicoes){
        echo 'Você não pode escolher mais de '.$guarnicoes.' Guarnições!';
        exit();
    }

    $insert = $pdo->prepare("INSERT INTO temp SET sessao = :sessao, tabela = 'guarnicoes', id_item = :id, carrinho = '0', data = curDate()"); 
    $insert->bindValue(':sessao', $sessao);
    $insert->bindValue(':id', $id);
    $insert->execute();
}else{
    $delete = $pdo->prepare("DELETE FROM temp WHERE id_item = :id and sessao = :sessao and tabela = 'guarnicoes' and carrinho = '0'"); 
    $delete->bindValue(':id', $id);
    $delete->bindValue(':sessao', $sessao);
    $delete->execute();
}

echo 'Alterado com Sucesso';
?>
