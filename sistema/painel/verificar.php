<?php 
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
if(!isset($_SESSION['id']) || $_SESSION['id'] == ""){
	echo "<script>window.location='../index.php'</script>";
	exit();
}
?>
