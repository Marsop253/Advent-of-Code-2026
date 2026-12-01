# Import array from Advent of Code - Day 1
$Data = Import-CSV ".\Day 1\AOC-Day1-Input.csv"

# Select 3 most common IDs
$Top3 = $Data |
    Group-Object -Property id |
    Sort-Object Count -Descending |
    Select-Object -First 3

#Multiply 3 most common IDs together to find Part 1 answer
$answer = 1 # Declare $answer integer variable
foreach ($id in $Top3) {
    $answer *= [int64]$id.Name
}

# Display answer
Write-Host "Answer: $answer"