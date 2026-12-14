<?php

if (defined('PAUD_CONFIG_LOADED')) {
    return;
}
define('PAUD_CONFIG_LOADED', true);

date_default_timezone_set('Asia/Jakarta');

if (!function_exists('app_env')) {
    function app_env(string $key, ?string $default = null): ?string
    {
        $val = $_ENV[$key] ?? $_SERVER[$key] ?? getenv($key);
        if ($val === false || $val === null || $val === '') {
            return $default;
        }
        return (string) $val;
    }
}

if (!function_exists('app_is_vercel')) {
    function app_is_vercel(): bool
    {
        return app_env('VERCEL') !== null || app_env('VERCEL_ENV') !== null;
    }
}

if (!function_exists('app_is_https')) {
    function app_is_https(): bool
    {
        if (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') {
            return true;
        }
        if ((int) ($_SERVER['SERVER_PORT'] ?? 0) === 443) {
            return true;
        }
        $proto = strtolower((string) ($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? ''));
        return $proto === 'https';
    }
}

if (!function_exists('app_base_url')) {
    function app_base_url(): string
    {
        $override = app_env('APP_BASE_URL');
        if ($override !== null) {
            return rtrim($override, '/');
        }

        $script = str_replace('\\', '/', (string) ($_SERVER['SCRIPT_NAME'] ?? ''));
        $folders = ['admin', 'guru', 'orangtua', 'auth'];
        $posMin = null;

        foreach ($folders as $folder) {
            $pos = strpos($script, '/' . $folder . '/');
            if ($pos !== false && ($posMin === null || $pos < $posMin)) {
                $posMin = $pos;
            }
        }

        if ($posMin !== null) {
            return substr($script, 0, $posMin);
        }

        if (str_ends_with($script, '/index.php')) {
            return rtrim(substr($script, 0, -strlen('/index.php')), '/');
        }

        return '';
    }
}

if (!function_exists('app_url')) {
    function app_url(string $path = ''): string
    {
        $base = app_base_url();
        $clean = ltrim($path, '/');
        return $clean === '' ? ($base === '' ? '/' : $base . '/') : $base . '/' . $clean;
    }
}
