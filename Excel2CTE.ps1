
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

$output += "      ('$($a[1])')
"

for ($i = 2; $i -lt $l; $i++) {
    $output += "    , ('$($a[$i])')
"
}

$output += "  ) q ($($a[0]))
)"
# $output

Set-Clipboard $output
