# Starts the app on http://127.0.0.1:8124 for recording, with outbound integrations disabled:
#   - Zoom credentials are blanked, so no real meetings are created
#   - mail goes to storage/logs/laravel.log instead of being sent
#
# Notes:
#   - PowerShell deletes a variable assigned '', so a single space is used ("blank" to Laravel's filled()).
#   - `php artisan serve` re-reads .env in its child process and would undo these overrides,
#     so PHP's built-in server is started directly.
$app = Resolve-Path "$PSScriptRoot\..\..\.."
$env:ZOOM_ACCOUNT_ID = ' '
$env:ZOOM_CLIENT_ID = ' '
$env:ZOOM_CLIENT_SECRET = ' '
$env:ZOOM_USER_ID = ' '
$env:MAIL_MAILER = 'log'
$env:APP_URL = 'http://127.0.0.1:8124'

$code = "echo app(App\Services\ZoomService::class)->isConfigured() ? 'ZOOM-ON' : 'ZOOM-OFF';"
$check = & php "$app\artisan" tinker --execute=$code
if ($check -notmatch 'ZOOM-OFF') { throw "Zoom is still configured - refusing to start the recording server." }

Start-Process -FilePath php -WorkingDirectory "$app\public" -WindowStyle Hidden `
  -ArgumentList '-d', 'zend_extension=opcache', '-d', 'opcache.enable_cli=1', '-d', 'opcache.memory_consumption=256', `
    '-S', '127.0.0.1:8124', "$app\vendor\laravel\framework\src\Illuminate\Foundation\resources\server.php"
Write-Output 'Sandbox server: http://127.0.0.1:8124/admin  (Zoom off, mail -> log)'
