# Starts the Claude Code session that the glasses talk to (Windows version of start.sh).
# Leave this window open while you use the glasses.
#   .\start-glasses.ps1                     only this laptop can connect (for testing)
#   .\start-glasses.ps1 -Listen <address>   the iPhone can connect on that address
param([string]$Listen = '127.0.0.1')

$ErrorActionPreference = 'Stop'
Set-Location "$PSScriptRoot\session"
$env:VISIONCLAUDE_HOST = $Listen
$env:ENABLE_CLAUDEAI_MCP_SERVERS = 'false'
$env:ENABLE_TOOL_SEARCH = 'false'

# Keep Windows from idle-sleeping while this runs. Closing the lid can still sleep it.
Add-Type -Namespace Glasses -Name Power -MemberDefinition '[DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint flags);'
[void][Glasses.Power]::SetThreadExecutionState([uint32]2147483649)
try {
    claude --model sonnet --tools 'Read,WebSearch' --setting-sources 'project,local' --strict-mcp-config --mcp-config .mcp.json --dangerously-load-development-channels server:visionclaude
} finally {
    [void][Glasses.Power]::SetThreadExecutionState([uint32]2147483648)
}
