<?php
require_once __DIR__ . '/../config/database.php';
if (session_status() !== PHP_SESSION_ACTIVE) session_start();

function e($v): string { return htmlspecialchars((string)$v, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
function url(string $path=''): string { return BASE_URL . '/' . ltrim($path, '/'); }
function redirect(string $path): never { header('Location: ' . url($path)); exit; }
function csrf_token(): string {
    if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32));
    return $_SESSION['csrf'];
}
function csrf_field(): string { return '<input type="hidden" name="csrf" value="' . e(csrf_token()) . '">'; }
function verify_csrf(): void {
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $token = $_POST['csrf'] ?? '';
        if (!is_string($token) || !hash_equals($_SESSION['csrf'] ?? '', $token)) {
            http_response_code(419); exit('Your form session expired. Please go back and try again.');
        }
    }
}
function current_user(): ?array { return $_SESSION['user'] ?? null; }
function require_login(): array {
    $u = current_user();
    if (!$u) redirect('login.php');
    return $u;
}
function require_role(string $role): array {
    $u = require_login();
    if (($u['role'] ?? '') !== $role) { http_response_code(403); exit('Access denied.'); }
    return $u;
}
function flash(string $message, string $type='success'): void { $_SESSION['flash'] = [$message, $type]; }
function show_flash(): void {
    if (!empty($_SESSION['flash'])) {
        [$m,$t] = $_SESSION['flash']; unset($_SESSION['flash']);
        echo '<div class="alert alert-' . e($t) . ' alert-dismissible fade show">' . e($m) . '<button class="btn-close" data-bs-dismiss="alert"></button></div>';
    }
}
function owned_invitation(int $id, int $userId): array {
    $s=db()->prepare('SELECT * FROM invitations WHERE id=? AND user_id=?'); $s->execute([$id,$userId]);
    $row=$s->fetch(); if(!$row){http_response_code(404);exit('Invitation not found.');} return $row;
}
function upload_image(string $field): ?string {
    if (empty($_FILES[$field]['name'])) return null;
    $f=$_FILES[$field];
    if ($f['error'] !== UPLOAD_ERR_OK || $f['size'] > MAX_UPLOAD_BYTES) throw new RuntimeException('Image upload failed or exceeds 5 MB.');
    $mime=(new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']);
    $allowed=['image/jpeg'=>'jpg','image/png'=>'png','image/webp'=>'webp'];
    if (!isset($allowed[$mime]) || @getimagesize($f['tmp_name']) === false) throw new RuntimeException('Only JPG, PNG and WEBP images are allowed.');
    $name=bin2hex(random_bytes(16)).'.'.$allowed[$mime];
    if (!is_dir(UPLOAD_DIR)) mkdir(UPLOAD_DIR,0755,true);
    if (!move_uploaded_file($f['tmp_name'],UPLOAD_DIR.'/'.$name)) throw new RuntimeException('Could not save uploaded image.');
    return $name;
}
function public_image(?string $name): string {
    return $name ? url('uploads/'.rawurlencode($name)) : url('assets/img/couple-placeholder.svg');
}
function language_text(string $language, string $en, string $hi, string $gu): string {
    return match($language) {'Hindi'=>$hi,'Gujarati'=>$gu,default=>$en};
}
