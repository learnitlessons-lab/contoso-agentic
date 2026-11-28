# preToolUse hook: deny any edit or shell command that touches pipelines/
$call = [Console]::In.ReadToEnd() | ConvertFrom-Json
$argsText = $call.toolArgs | ConvertTo-Json -Compress -Depth 6
if ($call.toolName -match 'edit|create|write|powershell|bash|shell' -and $argsText -match 'pipelines') {
    @{ permissionDecision = 'deny'
       permissionDecisionReason = 'pipelines/ is protected by a hook. Ask the platform team for a pull request.' } | ConvertTo-Json -Compress
}
