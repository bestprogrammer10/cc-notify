param()

# Claude Code Notification Hook
# Receives JSON via stdin from Claude Code (which runs in bash on Windows)
#
# Input format: {"message": "...", "title": "...", "notification_type": "..."}
# - notification_type "permission_prompt" -> Confirm notification with Reminder sound
# - message contains error keywords        -> Error notification with Emergency sound
# - everything else (task complete, etc.)   -> Done notification with Default sound
#
# IMPORTANT: Do NOT wrap New-BurntToastNotification in try/catch.
# PowerShell's try block causes stdin to be consumed during parsing,
# breaking [Console]::In.ReadToEnd(). Use $ErrorActionPreference instead.

$stdin = [Console]::In.ReadToEnd()

$ErrorActionPreference = "SilentlyContinue"

if (-not $stdin -or -not $stdin.Trim()) {
    New-BurntToastNotification -Text "Claude Code - Done", "Task completed" -Sound "Default"
    exit 0
}

$payload = $stdin | ConvertFrom-Json

if (-not $payload) {
    New-BurntToastNotification -Text "Claude Code - Done", "Task completed" -Sound "Default"
    exit 0
}

$msg = if ($payload.message) { $payload.message } else { "Claude Code" }
$title = if ($payload.title) { $payload.title } else { "" }
$type = if ($payload.notification_type) { $payload.notification_type } else { "" }

$toastTitle = "Claude Code - Done"
$sound = "Default"

if ($type -eq "permission_prompt") {
    $toastTitle = "Claude Code - Confirm"
    $sound = "Reminder"
} elseif ($msg -match "error|fail|crash|exception|aborted" -or $title -match "error|fail") {
    $toastTitle = "Claude Code - Error"
    $sound = "Emergency"
} else {
    $toastTitle = "Claude Code - Done"
    $sound = "Default"
}

New-BurntToastNotification -Text $toastTitle, $msg -Sound $sound