<?php
include "config.php";
include "utils.php";

$dbConn = connect($db);

header("Content-Type: application/json");

// Maneja las peticiones GET para el login
if ($_SERVER['REQUEST_METHOD'] == 'GET') {
    if (isset($_GET['nomloginUsuario']) && isset($_GET['contraseniaUsario'])) {
        try {
            $sql = "SELECT * FROM tblUsuario WHERE (nomloginUsuario = :nomloginUsuario OR correoUsuario = :nomloginUsuario) AND contraseniaUsario = :contraseniaUsario";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':nomloginUsuario', $_GET['nomloginUsuario']);
            $statement->bindValue(':contraseniaUsario', $_GET['contraseniaUsario']);
            $statement->execute();
            $result = $statement->fetchAll(PDO::FETCH_ASSOC);

            if ($result) {
                http_response_code(200);
                echo json_encode($result);
            } else {
                http_response_code(404);
                echo json_encode(['error' => 'Usuario o contraseña incorrectos']);
            }
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
    } else {
        http_response_code(400);
        echo json_encode(['error' => 'Se requiere nomloginUsuario y contraseniaUsario']);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Método no permitido']);
}
?>
