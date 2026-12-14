<?php

require_once __DIR__ . '/config.php';

return [
    'token'    => app_env('FONNTE_TOKEN', 'Jmys1SHGo1V6uJBRmRop'),
    'endpoint' => app_env('FONNTE_ENDPOINT', 'https://api.fonnte.com/send'),
];
