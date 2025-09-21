<?php
// Incluye tus archivos de configuración y utilidades
include "config.php";
include "utils.php";

$dbConn = connect($db);

header("Content-Type: application/json");

// Define los métodos permitidos
$allowedMethods = ['GET', 'POST', 'PUT', 'DELETE'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowedMethods)) {
    http_response_code(405);
    echo json_encode(['error' => 'Método no permitido']);
    exit();
}

// Lógica para el endpoint de Categorías
if (strpos($_SERVER['REQUEST_URI'], 'categorias.php') !== false) {
    switch ($_SERVER['REQUEST_METHOD']) {
        case 'GET':
            try {
                if (isset($_GET['idCategoria'])) {
                    $sql = "SELECT * FROM categorias WHERE idCategoria = :idCategoria";
                    $statement = $dbConn->prepare($sql);
                    $statement->bindValue(':idCategoria', $_GET['idCategoria']);
                    $statement->execute();
                    $result = $statement->fetch(PDO::FETCH_ASSOC);
                    if ($result) {
                        http_response_code(200);
                        echo json_encode($result);
                    } else {
                        http_response_code(404);
                        echo json_encode(['error' => 'Categoría no encontrada']);
                    }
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
            $input = json_decode(file_get_contents('php://input'), true);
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
            $input = json_decode(file_get_contents('php://input'), true);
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
            $input = json_decode(file_get_contents('php://input'), true);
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
    }
}

// Lógica para el endpoint de Productos
if (strpos($_SERVER['REQUEST_URI'], 'productos.php') !== false) {
    switch ($_SERVER['REQUEST_METHOD']) {
        case 'GET':
            try {
                if (isset($_GET['idProductos'])) {
                    $sql = "SELECT * FROM productos WHERE idProductos = :idProductos";
                    $statement = $dbConn->prepare($sql);
                    $statement->bindValue(':idProductos', $_GET['idProductos']);
                    $statement->execute();
                    $result = $statement->fetch(PDO::FETCH_ASSOC);
                    if ($result) {
                        http_response_code(200);
                        echo json_encode($result);
                    } else {
                        http_response_code(404);
                        echo json_encode(['error' => 'Producto no encontrado']);
                    }
                } else {
                    $sql = "SELECT * FROM productos";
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
            if (!isset($input['nombre']) || !isset($input['descripcion']) || !isset($input['precio']) || !isset($input['idCategoria'])) {
                http_response_code(400);
                echo json_encode(['error' => 'Campos requeridos faltantes']);
                exit();
            }
            
            try {
                if (isset($input['idProductos']) && !empty($input['idProductos'])) {
                    // Lógica para actualizar un producto existente
                    $sql = "UPDATE productos SET nombre = :nombre, descripcion = :descripcion, precio = :precio, idCategoria = :idCategoria WHERE idProductos = :idProductos";
                    $statement = $dbConn->prepare($sql);
                    $statement->bindValue(':nombre', $input['nombre']);
                    $statement->bindValue(':descripcion', $input['descripcion']);
                    $statement->bindValue(':precio', $input['precio']);
                    $statement->bindValue(':idCategoria', $input['idCategoria']);
                    $statement->bindValue(':idProductos', $input['idProductos']);
                    $statement->execute();
                    http_response_code(200);
                    echo json_encode(['message' => 'Producto actualizado correctamente']);
                } else {
                    // Lógica para agregar un nuevo producto
                    $sql = "INSERT INTO productos (nombre, descripcion, precio, idCategoria) VALUES (:nombre, :descripcion, :precio, :idCategoria)";
                    $statement = $dbConn->prepare($sql);
                    $statement->bindValue(':nombre', $input['nombre']);
                    $statement->bindValue(':descripcion', $input['descripcion']);
                    $statement->bindValue(':precio', $input['precio']);
                    $statement->bindValue(':idCategoria', $input['idCategoria']);
                    $statement->execute();
                    $lastId = $dbConn->lastInsertId();
                    http_response_code(201);
                    echo json_encode(['idProductos' => $lastId, 'nombre' => $input['nombre'], 'descripcion' => $input['descripcion'], 'precio' => $input['precio'], 'idCategoria' => $input['idCategoria']]);
                }
            } catch (PDOException $e) {
                http_response_code(500);
                echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
            }
            break;
        
        case 'DELETE':
            $input = $_POST; // Cambiado para aceptar datos de formulario
            if (!isset($input['idProductos'])) {
                http_response_code(400);
                echo json_encode(['error' => 'Campo requerido faltante: idProductos']);
                exit();
            }
            try {
                $sql = "DELETE FROM productos WHERE idProductos = :idProductos";
                $statement = $dbConn->prepare($sql);
                $statement->bindValue(':idProductos', $input['idProductos']);
                $statement->execute();
                http_response_code(200);
                echo json_encode(['message' => 'Producto eliminado correctamente']);
            } catch (PDOException $e) {
                http_response_code(500);
                echo json_encode(['error' => 'Error de base de datos: ' . $e->getMessage()]);
            }
            break;
    }
}
