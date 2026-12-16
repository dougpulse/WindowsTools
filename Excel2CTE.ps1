
$s = Get-Clipboard -Raw


$a = $s -split "\r\n|\n|\r"

$l = $a.Length - 1

$output = ""
$output += "with
a as (
  select *
  from (
    values
"

$b = $a[1] -split "\t"
$output += "      ('$($b -join "', '")')
"

for ($i = 2; $i -lt $l; $i++) {
  $b = $a[$i] -split "\t"
  $output += "    , ('$($b -join "', '")')
"
}

$b = $a[0] -split "\t"
$output += "  ) q ($($b -join ", "))
)"
# $output

Set-Clipboard $output
