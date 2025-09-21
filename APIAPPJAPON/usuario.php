<?php
include "config.php";
include "utils.php";

$dbConn = connect($db);

header("Content-Type: application/json");

// Maneja las peticiones según el método HTTP
switch ($_SERVER['REQUEST_METHOD']) {
    case 'GET':
        try {
            if (isset($_GET['idUsuario'])) {
                $sql = "SELECT * FROM tblUsuario WHERE idUsuario = :idUsuario";
                $statement = $dbConn->prepare($sql);
                $statement->bindValue(':idUsuario', $_GET['idUsuario']);
                $statement->execute();
                $result = $statement->fetch(PDO::FETCH_ASSOC);
                http_response_code($result ? 200 : 404);
                echo json_encode($result ?: ['error' => 'Usuario no encontrado']);
            } else {
                $sql = "SELECT * FROM tblUsuario";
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
        if (!isset($input['cedulaUsuario']) || !isset($input['nombresUsuario']) || !isset($input['apellidosUsuarios']) || !isset($input['correoUsuario']) || !isset($input['nomloginUsuario']) || !isset($input['contraseniaUsario']) || !isset($input['idRol'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campos requeridos faltantes']);
            exit();
        }
        try {
            $sql = "INSERT INTO tblUsuario (cedulaUsuario, nombresUsuario, apellidosUsuarios, correoUsuario, nomloginUsuario, contraseniaUsario, idRol) VALUES (:cedulaUsuario, :nombresUsuario, :apellidosUsuarios, :correoUsuario, :nomloginUsuario, :contraseniaUsario, :idRol)";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':cedulaUsuario', $input['cedulaUsuario']);
            $statement->bindValue(':nombresUsuario', $input['nombresUsuario']);
            $statement->bindValue(':apellidosUsuarios', $input['apellidosUsuarios']);
            $statement->bindValue(':correoUsuario', $input['correoUsuario']);
            $statement->bindValue(':nomloginUsuario', $input['nomloginUsuario']);
            $statement->bindValue(':contraseniaUsario', $input['contraseniaUsario']);
            $statement->bindValue(':idRol', $input['idRol']);
            $statement->execute();
            $lastId = $dbConn->lastInsertId();
            http_response_code(201);
            echo json_encode(['idUsuario' => $lastId, 'nomloginUsuario' => $input['nomloginUsuario']]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'DELETE':
        $input = $_POST;
        if (!isset($input['idUsuario'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campo requerido faltante: idUsuario']);
            exit();
        }
        try {
            $sql = "DELETE FROM tblUsuario WHERE idUsuario = :idUsuario";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':idUsuario', $input['idUsuario']);
            $statement->execute();
            http_response_code(200);
            echo json_encode(['message' => 'Usuario eliminado correctamente']);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
        }
        break;

    case 'PUT':
        $input = getJsonData();
        if (!isset($input['idUsuario'])) {
            http_response_code(400);
            echo json_encode(['error' => 'Campo requerido faltante: idUsuario']);
            exit();
        }
        try {
            $sql = "UPDATE tblUsuario SET cedulaUsuario = :cedulaUsuario, nombresUsuario = :nombresUsuario, apellidosUsuarios = :apellidosUsuarios, correoUsuario = :correoUsuario, nomloginUsuario = :nomloginUsuario, contraseniaUsario = :contraseniaUsario, idRol = :idRol WHERE idUsuario = :idUsuario";
            $statement = $dbConn->prepare($sql);
            $statement->bindValue(':idUsuario', $input['idUsuario']);
            $statement->bindValue(':cedulaUsuario', $input['cedulaUsuario']);
            $statement->bindValue(':nombresUsuario', $input['nombresUsuario']);
            $statement->bindValue(':apellidosUsuarios', $input['apellidosUsuarios']);
            $statement->bindValue(':correoUsuario', $input['correoUsuario']);
            $statement->bindValue(':nomloginUsuario', $input['nomloginUsuario']);
            $statement->bindValue(':contraseniaUsario', $input['contraseniaUsario']);
            $statement->bindValue(':idRol', $input['idRol']);
            $statement->execute();
            http_response_code(200);
            echo json_encode(['message' => 'Usuario actualizado correctamente']);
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
