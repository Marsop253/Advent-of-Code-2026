# Import string from Advent of Code - Day 2
$Program = ((Get-Content -Path ".\Day 2\AOC-Day2-Input.txt" -Raw).Trim()).ToCharArray() # Trim whitespace, then turn each character into a new line

# Declare waypoint pattern
$Pattern = "roygbv"

# Declare current position
$CurrentPosition = 0

# Declare total distance traveled
$TotalDistanceTraveled = 0

# Group instructions by color
$RemainingColors = $Program | Group-Object

# Continue until all color groups have been used
while ($RemainingColors.Count -gt 0) {

    $BestColor = $null
    $BestDistance = 0

    # Compare each remaining color
    foreach ($Color in $RemainingColors) {

        $NextWaypoint = $Pattern.IndexOf($Color.Name)

        # Find distance from current position to this color
        $DistanceTraveled = ($NextWaypoint - $CurrentPosition + 6) % 6

        # Same color means a full loop
        if ($DistanceTraveled -eq 0) {
            $DistanceTraveled = 6
        }

        # Is this color farther than our current best choice?
        if ($DistanceTraveled -gt $BestDistance) {
            $BestDistance = $DistanceTraveled
            $BestColor = $Color
        }
    }

    # First instruction travels BestDistance.
    # Every duplicate of that color travels 6.
    $TotalDistanceTraveled += $BestDistance
    $TotalDistanceTraveled += ($BestColor.Count - 1) * 6

    # Robot finishes at this color
    $CurrentPosition = $Pattern.IndexOf($BestColor.Name)

    # Remove this color group
    $RemainingColors = $RemainingColors | Where-Object Name -ne $BestColor.Name
}

# And the answer is...
Write-Host "Total Distance Traveled: $TotalDistanceTraveled"