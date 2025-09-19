<#
    Kez

    
#>
[CmdletBinding()]
param (
    [Parameter()]
    [Int32]
    $Max = 500
)

#
# Main

[Int32]$minMod = 11;
[Int32]$maxMod = $max / 4 + 1;
for ($modulus = $minMod; $modulus -le $maxMod; $modulus = $modulus + 2) {
    if ($modulus % 2) {
        $a = @();
        # Write-Output "Considering Modulus: ${modulus}"
        for ($index = 1; $index -le $max; $index++) {
            if ($index % $modulus -eq 0) {
                $a += $index;
            }
        }
        #$a = @($a | Select-Object -SkipLast 1)
        [string]$text = $a -join ", "
        $text = $text.Trim();
        $text = "( " + $text + " )";
        [Int32]$ct = $a.Count;
        Write-Output "Divisor: ${modulus}, Count: ${ct}: $text" 
    }
}

