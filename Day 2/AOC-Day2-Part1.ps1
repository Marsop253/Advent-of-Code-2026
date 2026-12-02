# Import string from Advent of Code - Day 2
$Program = ((Get-Content -Path ".\Day 2\AOC-Day2-Input.txt" -Raw).Trim()).ToCharArray() # Trim whitespace, then turn each character into a new line

# Declare waypoint pattern
$Pattern = "roygbv"

# Declare current position
$CurrentPosition = 0

# Declare total distance traveled
$TotalDistanceTraveled = 0

# foreach loop per instruction in the program
foreach ($Instruction in $Program) {
    # Declare next waypoint as an index of the current instruction
    $NextWaypoint = $Pattern.IndexOf($Instruction)

    # Find the forward distance between the current and next waypoint
    # Add 6 to handle wrapping past the end of the pattern
    # Remainder of 6 removes the extra full cycle when wrapping wasn't needed
    $DistanceTraveled = ($NextWaypoint - $CurrentPosition + 6) % 6

    # If our calculation leaves 0, then that means the same color was instructed. The distance traveled would be 6
    if ($DistanceTraveled -eq 0){
        $DistanceTraveled = 6
    }

    # Add the calculation to our total
    $TotalDistanceTraveled += $DistanceTraveled

    # The robot is now at the waypont
    $CurrentPosition = $NextWaypoint
}

# And the answer is...
Write-Host "Total Distance Traveled: $TotalDistanceTraveled"