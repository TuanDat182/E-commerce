<?php
session_start();

date_default_timezone_set('Asia/Ho_Chi_Minh');

define('PATH_ROOT', __DIR__ . '/../');

$baseUrl = str_replace('/public/index.php', '', $_SERVER['SCRIPT_NAME']);
define('BASE_URL', $baseUrl);

require_once PATH_ROOT . 'config/database.php';
require_once PATH_ROOT . 'app/controllers/BaseController.php';
require_once PATH_ROOT . 'app/models/BaseModel.php';


$requestUrl = isset($_GET['url']) ? rtrim($_GET['url'], '/') : '';
$url = !empty($requestUrl) ? explode('/', $requestUrl) : ['home'];

if ($url[0] === 'admin') {
    $controllerName = ucfirst($url[1] ?? 'Dashboard') . 'Controller';
    $controllerPath = PATH_ROOT . 'app/controllers/admin/' . $controllerName . '.php';
    $action = $url[2] ?? 'index';
    $params = array_slice($url, 3);
} else {
    $controllerName = ucfirst($url[0]) . 'Controller';
    $controllerPath = PATH_ROOT . 'app/controllers/client/' . $controllerName . '.php';
    $action = $url[1] ?? 'index';
    $params = array_slice($url, 2);
}
if (file_exists($controllerPath)) { 
    require_once $controllerPath;
    $controller = new $controllerName();

    if (method_exists($controller, $action)) {
        call_user_func_array([$controller, $action], $params);
    } else {
        die("Lỗi: Action '$action' không tồn tại trong controller '$controllerName'.");
    }
} else {
    die("Lỗi: Không tìm thấy controller '$controllerName' tại đường dẫn '$controllerPath'.");
}
?>