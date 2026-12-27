<#
.SYNOPSIS
Finds spaces and line breaks hidden at the start or end of the values in an If/Else condition.

.DESCRIPTION
Reads the JSON you copy from an If/Else step's Code view in a Copilot Studio workflow, or a whole workflow
definition, and lists every comparison value that has whitespace at either end. It only reads the text you
give it. It doesn't sign in to anything or use Copilot Credits.

Exit code 0 means nothing was found, and 1 means it found something. If the text can't be read, the script
stops with an error.

.PARAMETER Path
A file with the copied JSON. Leave it out to read the clipboard.

.EXAMPLE
./Find-HiddenLineBreaks.ps1

.EXAMPLE
./Find-HiddenLineBreaks.ps1 -Path ./code-view/if-else-broken.json
#>
#Requires -Version 7.0
[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string] $Path
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$operators = 'equals', 'contains', 'startsWith', 'endsWith', 'greater', 'greaterOrEquals', 'less', 'lessOrEquals'

function Find-PaddedValue {
    <# .SYNOPSIS Walks the parsed JSON and returns each comparison value with whitespace at either end. #>
    param($Node)

    if ($Node -is [System.Collections.IDictionary]) {
        foreach ($key in $Node.Keys) {
            $child = $Node[$key]
            if ($key -eq 'expression' -and $child -is [string] -and $child.TrimStart().StartsWith('{')) {
                # Code view stores the condition as JSON inside a string, so it needs parsing again.
                Find-PaddedValue ($child | ConvertFrom-Json -AsHashtable -NoEnumerate)
            }
            elseif ($key -in $operators -and $child -is [System.Collections.IList] -and $child.Count -eq 2) {
                foreach ($index in 0, 1) {
                    $value = $child[$index]
                    if ($value -is [string] -and $value -ne $value.Trim()) {
                        [pscustomobject]@{
                            Operator   = $key
                            ComparedTo = $child[1 - $index]
                            Value      = $value | ConvertTo-Json
                        }
                    }
                }
            }
            else {
                Find-PaddedValue $child
            }
        }
    }
    elseif ($Node -is [System.Collections.IList]) {
        foreach ($item in $Node) { Find-PaddedValue $item }
    }
}

$text = if ($Path) { Get-Content -LiteralPath $Path -Raw } else { Get-Clipboard -Raw }
if ([string]::IsNullOrWhiteSpace($text)) {
    throw 'There is nothing to check. Copy the JSON from Code view, or pass a file with -Path.'
}

try {
    $json = $text | ConvertFrom-Json -AsHashtable -NoEnumerate
}
catch {
    throw "This isn't valid JSON. Use the copy button in Code view so that nothing is cut off. $($_.Exception.Message)"
}

$found = @(Find-PaddedValue $json)
if ($found.Count -eq 0) {
    Write-Output 'No hidden spaces or line breaks found.'
    exit 0
}

$found | Format-List
Write-Output "$($found.Count) value(s) to retype. Clear each Value box and type it again without pressing Enter."
exit 1
