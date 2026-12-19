function Invoke-Transpose {
    <#
    .SYNOPSIS
    Given an input text output it transposed.

    .DESCRIPTION
    Rows become columns and columns become rows. Handles lines of different lengths with proper padding and trimming.
    #>
    [CmdletBinding()]
    Param(
        [string]$Text
    )

    if ([string]::IsNullOrEmpty($Text)) {
        return ""
    }

    # Split by newline, handling both CRLF and LF
    $lines = $Text -split '\r?\n'
    
    # Find the maximum length of any line to know how many columns we have
    $maxLen = 0
    foreach ($line in $lines) {
        if ($line.Length -gt $maxLen) {
            $maxLen = $line.Length
        }
    }

    $resultLines = @()

    for ($c = 0; $c -lt $maxLen; $c++) {
        # Find the last row that actually has a character at this column index
        $lastRow = -1
        for ($r = $lines.Length - 1; $r -ge 0; $r--) {
            if ($lines[$r].Length -gt $c) {
                $lastRow = $r
                break
            }
        }

        # If no row reaches this column, we can skip it (safety check)
        if ($lastRow -eq -1) {
            continue
        }

        $rowChars = @()
        # Build the transposed row up to the last relevant row
        for ($r = 0; $r -le $lastRow; $r++) {
            if ($lines[$r].Length -gt $c) {
                $rowChars += $lines[$r][$c]
            } else {
                # Pad with a space if this specific line is too short
                $rowChars += ' '
            }
        }
        
        $resultLines += -join $rowChars
    }

    return $resultLines -join "`n"
}