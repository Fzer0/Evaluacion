<?php
include "config.php";
include "utils.php";

$dbConn = connect($db);

header("Content-Type: application/json");

// Maneja las peticiones según el método HTTP
switch ($_SERVER['REQUEST_METHOD']) {
    case 'GET':
        try {
            if (isset($_GET['idCategoria'])) {
                $sql = "SELECT * FROM categorias WHERE idCategoria = :idCategoria";
                $statement = $dbConn->prepare($sql);
                $statement->bindValue(':idCategoria', $_GET['idCategoria']);
                $statement->execute();
                $result = $statement->fetch(PDO::FETCH_ASSOC);
                http_response_code($result ? 200 : 404);
                echo json_encode($result ?: ['error' => 'Categoría no encontrada']);
            } else {
                $sql = "SELECT * FROM categorias";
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
        $input = getJsonData();
        if (!isset($input['nombre'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campo requerido faltante: nombre']);
            exit();
        }
        try {
            $sql = "INSERT INTO categorias (nombre) VALUES (:nombre)";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':nombre', $input['nombre']);
            $statement->execute();
            $lastId = $dbConn->lastInsertId();
            http_response_code(201);
            echo json_encode(['idCategoria' => $lastId, 'nombre' => $input['nombre']]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'PUT':
        $input = getJsonData();
        if (!isset($input['idCategoria']) || !isset($input['nombre'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campos requeridos faltantes: idCategoria y nombre']);
            exit();
        }
        try {
            $sql = "UPDATE categorias SET nombre = :nombre WHERE idCategoria = :idCategoria";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':idCategoria', $input['idCategoria']);
            $statement->bindValue(':nombre', $input['nombre']);
            $statement->execute();
            http_response_code(200);
            echo json_encode(['message' => 'Categoría actualizada correctamente']);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'DELETE':
        $input = getJsonData();
        if (!isset($input['idCategoria'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campo requerido faltante: idCategoria']);
            exit();
        }
        try {
            $sql = "DELETE FROM categorias WHERE idCategoria = :idCategoria";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':idCategoria', $input['idCategoria']);
            $statement->execute();
            http_response_code(200);
            echo json_encode(['message' => 'Categoría eliminada correctamente']);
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
