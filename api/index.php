<?php

declare(strict_types=1);

$root = realpath(__DIR__ . '/..');
if ($root === false) {
    http_response_code(500);
    exit('Root aplikasi tidak ditemukan.');
}

require_once $root . '/config/config.php';
require_once $root . '/config/session.php';

/**
 * Resolusi path relatif di dalam root (mendukung fallback case-insensitive di Linux).
 *
 * @return array{0: string, 1: string}|null [realPath, relPathNormalized]
 */
function vercel_resolve_path(string $root, string $relPath): ?array
{
    $relPath = trim($relPath, '/');
    if ($relPath === '') {
        $exact = $root . DIRECTORY_SEPARATOR . 'index.php';
        $real  = realpath($exact);
        return ($real !== false && is_file($real)) ? [$real, 'index.php'] : null;
    }

    $segments = array_values(array_filter(explode('/', $relPath), fn($s) => $s !== ''));
    foreach ($segments as $seg) {
        if ($seg === '.' || $seg === '..' || str_starts_with($seg, '.')) {
            return null;
        }
    }

    $current = $root;
    $resolvedSegments = [];

    foreach ($segments as $seg) {
        $candidate = $current . DIRECTORY_SEPARATOR . $seg;
        if (file_exists($candidate)) {
            $current = $candidate;
            $resolvedSegments[] = $seg;
            continue;
        }

        if (!is_dir($current)) {
            return null;
        }

        $found = null;
        $entries = @scandir($current);
        if (is_array($entries)) {
            foreach ($entries as $entry) {
                if ($entry === '.' || $entry === '..') {
                    continue;
                }
                if (strcasecmp($entry, $seg) === 0) {
                    $found = $entry;
                    break;
                }
            }
        }

        if ($found === null) {
            return null;
        }

        $current = $current . DIRECTORY_SEPARATOR . $found;
        $resolvedSegments[] = $found;
    }

    if (is_dir($current)) {
        $indexCandidate = $current . DIRECTORY_SEPARATOR . 'index.php';
        if (is_file($indexCandidate)) {
            $current = $indexCandidate;
            $resolvedSegments[] = 'index.php';
        } else {
            return null;
        }
    }

    $real = realpath($current);
    if ($real === false || !is_file($real)) {
        return null;
    }

    $rootPrefix = rtrim($root, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
    if (!str_starts_with($real, $rootPrefix)) {
        return null;
    }

    return [$real, implode('/', $resolvedSegments)];
}

$uriPath = parse_url((string) ($_SERVER['REQUEST_URI'] ?? '/'), PHP_URL_PATH);
$uriPath = is_string($uriPath) ? rawurldecode($uriPath) : '/';
$uriPath = str_replace("\0", '', $uriPath);
$relPath = ltrim($uriPath, '/');

/* Izinkan kompatibilitas jika ada akses dengan prefix /paud-monitoring/ */
if (str_starts_with(strtolower($relPath), 'paud-monitoring/')) {
    $relPath = substr($relPath, strlen('paud-monitoring/'));
} elseif (strtolower($relPath) === 'paud-monitoring') {
    $relPath = '';
}

$firstSeg = strtolower(explode('/', $relPath)[0] ?? '');
$blockedPrefixes = ['api', 'config', 'templates', 'vendor', 'cron'];

if (
    in_array($firstSeg, $blockedPrefixes, true) ||
    preg_match('/(^|\/)\./', $relPath) ||
    preg_match('/\.(sql|log|bat|md|txt|json|lock|env)$/i', $relPath)
) {
    http_response_code(403);
    exit('Akses ditolak.');
}

$resolved = vercel_resolve_path($root, $relPath);

if ($resolved === null) {
    http_response_code(404);
    exit('Halaman tidak ditemukan.');
}

[$targetFile, $normalizedRel] = $resolved;

if (strtolower(pathinfo($targetFile, PATHINFO_EXTENSION)) !== 'php') {
    http_response_code(403);
    exit('Akses ditolak.');
}

$_SERVER['SCRIPT_NAME']     = '/' . $normalizedRel;
$_SERVER['PHP_SELF']        = $_SERVER['SCRIPT_NAME'];
$_SERVER['SCRIPT_FILENAME'] = $targetFile;

chdir(dirname($targetFile));
require $targetFile;
