Function Get-LineUp() {
    <#
    .SYNOPSIS
    Produce a greeting for customer in a line.
    
    .DESCRIPTION
    Given a name and a number, your task is to produce a sentence using that name and that number as an ordinal numeral.

    .PARAMETER Name
    String represents name of the customer.

    .PARAMETER Number
    Integer represents the order of the customer in line. (1 to 999)

    .EXAMPLE
    Get-LineUp -Name "Exercism" -Number 1
    Returns: "Exercism, you are the 1st customer we serve today. Thank you!"
    #>
    [CmdletBinding()]
    Param(
        [string]$Name,
        [int]$Number
    )
    
    # Check the last two digits to handle the "teens" exception (11, 12, 13, 111, 112, etc.)
    $lastTwo = $Number % 100
    
    if ($lastTwo -ge 11 -and $lastTwo -le 13) {
        $suffix = "th"
    } else {
        # For all other numbers, check only the last digit
        $lastOne = $Number % 10
        switch ($lastOne) {
            1 { $suffix = "st" }
            2 { $suffix = "nd" }
            3 { $suffix = "rd" }
            default { $suffix = "th" }
        }
    }
    
    # Format the final string using the -f operator for clean interpolation
    return "{0}, you are the {1}{2} customer we serve today. Thank you!" -f $Name, $Number, $suffix
}