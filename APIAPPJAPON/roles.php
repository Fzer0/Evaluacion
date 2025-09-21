<?php
include "config.php";
include "utils.php";

$dbConn = connect($db);

header("Content-Type: application/json");

// Maneja las peticiones según el método HTTP
switch ($_SERVER['REQUEST_METHOD']) {
    case 'GET':
        try {
            if (isset($_GET['idRol'])) {
                $sql = "SELECT * FROM tblRol WHERE idRol = :idRol";
                $statement = $dbConn->prepare($sql);
                $statement->bindValue(':idRol', $_GET['idRol']);
                $statement->execute();
                $result = $statement->fetch(PDO::FETCH_ASSOC);
                http_response_code($result ? 200 : 404);
                echo json_encode($result ?: ['error' => 'Rol no encontrado']);
            } else {
                $sql = "SELECT * FROM tblRol";
                $statement = $dbConn->prepare($sql);
                $statement->execute();
                $result = $statement->fetchAll(PDO::FETCH_ASSOC);
                http_response_code(200);
                echo json_encode($result);
            }
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'POST':
        $input = $_POST;
        if (!isset($input['descripcionRol']) || !isset($input['estadoRol'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campos requeridos faltantes']);
            exit();
        }
        try {
            $sql = "INSERT INTO tblRol(descripcionRol, estadoRol) VALUES (:descripcionRol, :estadoRol)";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':descripcionRol', $input['descripcionRol']);
            $statement->bindValue(':estadoRol', $input['estadoRol']);
            $statement->execute();
            $lastId = $dbConn->lastInsertId();
            http_response_code(201);
            echo json_encode(['idRol' => $lastId, 'descripcionRol' => $input['descripcionRol'], 'estadoRol' => $input['estadoRol']]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'DELETE':
        $input = $_POST;
        if (!isset($input['idRol'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campo requerido faltante: idRol']);
            exit();
        }
        try {
            $sql = "DELETE FROM tblRol WHERE idRol = :idRol";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':idRol', $input['idRol']);
            $statement->execute();
            http_response_code(200);
            echo json_encode(['message' => 'Rol eliminado correctamente']);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'PUT':
        $input = getJsonData();
        if (!isset($input['idRol'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campo requerido faltante: idRol']);
            exit();
        }
        try {
            $sql = "UPDATE tblRol SET descripcionRol = :descripcionRol, estadoRol = :estadoRol WHERE idRol = :idRol";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':idRol', $input['idRol']);
            $statement->bindValue(':descripcionRol', $input['descripcionRol']);
            $statement->bindValue(':estadoRol', $input['estadoRol']);
            $statement->execute();
            http_response_code(200);
            echo json_encode(['message' => 'Rol actualizado correctamente']);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    default:
        http_response_code(405);
        echo json_encode(['error' => 'Método no permitido']);
        break;
}
?>
