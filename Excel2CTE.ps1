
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

$b = $a[1]
$output += "      ('$b')
"

for ($i = 2; $i -lt $l; $i++) {
  $b = $a[$i]
  $output += "    , ('$b')
"
}

$b = $a[0]
$output += "  ) q ($b)
)"
# $output

Set-Clipboard $output
