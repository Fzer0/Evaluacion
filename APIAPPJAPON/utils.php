<?php
// Función para establecer la conexión a la base de datos
function connect($db) {
    try {
        $conn = new PDO("mysql:host={$db['host']};dbname={$db['db']}", $db['username'], $db['password']);
        $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $conn;
    } catch (PDOException $exception) {
        // En caso de error, muestra un mensaje y termina la ejecución
        exit("Error de conexión a la base de datos: " . $exception->getMessage());
    }
}

// Función para obtener datos del cuerpo de una solicitud JSON
function getJsonData() {
    $json = file_get_contents('php://input');
    return json_decode($json, true);
}
?>
