<?php

define('LARAVEL_START', microtime(true));

require '/home/eraxondemo/kyc-system/vendor/autoload.php';

$app = require_once '/home/eraxondemo/kyc-system/bootstrap/app.php';

$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);

$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

$response->send();

$kernel->terminate($request, $response);