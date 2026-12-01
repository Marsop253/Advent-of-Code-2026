# Import array from Advent of Code - Day 1
$Data = Import-CSV ".\Day 1\AOC-Day1-Input.csv"

# Select 3 least common IDs
$Bottom3 = $Data |
    Group-Object -Property id |
    Sort-Object Count -Descending |
    Select-Object -Last 3

#Multiply 3 least common IDs together to find Part 2 answer
$answer = 1 # Declare $answer integer variable
foreach ($id in $Bottom3) {
    $answer *= [int64]$id.Name
}

# Display answer
Write-Host "Answer: $answer"