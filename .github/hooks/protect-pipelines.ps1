# preToolUse hook: deny every tool call on pipelines/ except reading
$call = [Console]::In.ReadToEnd() | ConvertFrom-Json
$argsText = $call.toolArgs | ConvertTo-Json -Compress -Depth 6
$readOnly = $call.toolName -in 'view', 'rg', 'glob', 'grep'
if (-not $readOnly -and $argsText -match 'pipelines') {
    @{ permissionDecision = 'deny'
       permissionDecisionReason = 'pipelines/ is protected by a hook. Ask the platform team for a pull request.' } | ConvertTo-Json -Compress
}
