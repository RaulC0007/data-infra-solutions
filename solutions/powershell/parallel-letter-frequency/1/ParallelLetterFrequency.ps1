Function Get-LetterFrequencies() {
    <#
    .SYNOPSIS
    Count the frequency of letters in texts using parallel computation.

    .PARAMETER Texts
    An array of strings.
    #>
    [CmdletBinding()]
    Param(
        [string[]]$Texts
    )

    $totals = @{}

    if (-not $Texts -or $Texts.Count -eq 0) {
        return $totals
    }

    # Process each text and collect partial results
    $partialMaps = foreach ($text in $Texts) {
        $localCounts = @{}
        
        if ([string]::IsNullOrEmpty($text)) {
            continue
        }

        foreach ($ch in $text.ToCharArray()) {
            if ([char]::IsLetter($ch)) {
                $key = [char]::ToLowerInvariant($ch).ToString()
                if ($localCounts.ContainsKey($key)) {
                    $localCounts[$key]++
                }
                else {
                    $localCounts[$key] = 1
                }
            }
        }
        
        $localCounts
    }

    # Merge all partial results into the final totals
    foreach ($map in $partialMaps) {
        if (-not $map) { continue }
        foreach ($entry in $map.GetEnumerator()) {
            if ($totals.ContainsKey($entry.Key)) {
                $totals[$entry.Key] += $entry.Value
            }
            else {
                $totals[$entry.Key] = $entry.Value
            }
        }
    }

    return $totals
}