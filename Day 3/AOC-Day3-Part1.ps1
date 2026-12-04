# Import forest from Advent of Code - Day 3
$Map = Get-Content ".\Day 3\AOC-Day3-Input.txt"

# Identify forest size
$Height = $Map.Count
$Width  = $Map[0].Length

# Declare square counter
$Squares = 0

# For loop through entire forest
for ($Y = 0; $Y -lt $Height; $Y++) {

    for ($X = 0; $X -lt $Width; $X++) {

        # This position must be the top-left corner
        if ($Map[$Y][$X] -ne '#') {
            continue
        }

        # Try every possible square size
        for ($Size = 1; ; $Size++) {

            $Right  = $X + $Size
            $Bottom = $Y + $Size

            # Stop once the square would leave the map
            if ($Right -ge $Width -or $Bottom -ge $Height) {
                break
            }

            # Check the other three corners
            if (
                $Map[$Y][$Right] -eq '#' -and
                $Map[$Bottom][$X] -eq '#' -and
                $Map[$Bottom][$Right] -eq '#'
            ) {
                $Squares++
            }
        }
    }
}

$Squares