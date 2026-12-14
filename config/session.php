<?php

require_once __DIR__ . '/config.php';

if (defined('PAUD_SESSION_INITIALIZED')) {
    return;
}
define('PAUD_SESSION_INITIALIZED', true);

if (!class_exists('AppDbSessionHandler')) {
    class AppDbSessionHandler implements SessionHandlerInterface
    {
        private mysqli $conn;
        private static bool $tableReady = false;

        public function __construct(mysqli $conn)
        {
            $this->conn = $conn;
        }

        private function ensureTable(): void
        {
            if (self::$tableReady) {
                return;
            }

            @mysqli_query(
                $this->conn,
                "CREATE TABLE IF NOT EXISTS `app_sessions` (
                    `id` varchar(128) NOT NULL,
                    `data` mediumtext NOT NULL,
                    `updated_at` int unsigned NOT NULL,
                    PRIMARY KEY (`id`),
                    KEY `idx_app_sessions_updated` (`updated_at`)
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci"
            );
            self::$tableReady = true;
        }

        public function open(string $path, string $name): bool
        {
            $this->ensureTable();
            return true;
        }

        public function close(): bool
        {
            return true;
        }

        public function read(string $id): string|false
        {
            $this->ensureTable();
            $stmt = mysqli_prepare($this->conn, 'SELECT data FROM app_sessions WHERE id = ? LIMIT 1');
            if (!$stmt) {
                return '';
            }
            mysqli_stmt_bind_param($stmt, 's', $id);
            mysqli_stmt_execute($stmt);
            $res = mysqli_stmt_get_result($stmt);
            $row = $res ? mysqli_fetch_assoc($res) : null;
            mysqli_stmt_close($stmt);

            return $row ? (string) $row['data'] : '';
        }

        public function write(string $id, string $data): bool
        {
            $this->ensureTable();
            $now = time();
            $stmt = mysqli_prepare(
                $this->conn,
                'INSERT INTO app_sessions (id, data, updated_at)
                 VALUES (?, ?, ?)
                 ON DUPLICATE KEY UPDATE data = VALUES(data), updated_at = VALUES(updated_at)'
            );
            if (!$stmt) {
                return false;
            }
            mysqli_stmt_bind_param($stmt, 'ssi', $id, $data, $now);
            $ok = mysqli_stmt_execute($stmt);
            mysqli_stmt_close($stmt);

            return $ok;
        }

        public function destroy(string $id): bool
        {
            $this->ensureTable();
            $stmt = mysqli_prepare($this->conn, 'DELETE FROM app_sessions WHERE id = ?');
            if (!$stmt) {
                return false;
            }
            mysqli_stmt_bind_param($stmt, 's', $id);
            $ok = mysqli_stmt_execute($stmt);
            mysqli_stmt_close($stmt);

            return $ok;
        }

        public function gc(int $max_lifetime): int|false
        {
            $this->ensureTable();
            $batas = time() - $max_lifetime;
            $stmt = mysqli_prepare($this->conn, 'DELETE FROM app_sessions WHERE updated_at < ?');
            if (!$stmt) {
                return false;
            }
            mysqli_stmt_bind_param($stmt, 'i', $batas);
            mysqli_stmt_execute($stmt);
            $terhapus = mysqli_stmt_affected_rows($stmt);
            mysqli_stmt_close($stmt);

            return $terhapus;
        }
    }
}

$useDbSession = app_is_vercel() || app_env('SESSION_DRIVER') === 'database';

if ($useDbSession && session_status() === PHP_SESSION_NONE) {
    require_once __DIR__ . '/database.php';

    if (isset($conn) && $conn instanceof mysqli) {
        session_set_cookie_params([
            'lifetime' => 0,
            'path'     => '/',
            'secure'   => app_is_https(),
            'httponly' => true,
            'samesite' => 'Lax',
        ]);

        $handler = new AppDbSessionHandler($conn);
        session_set_save_handler($handler, true);
    }
}
