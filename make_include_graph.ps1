$srcDir = "."
$out = "include_graph.dot"

"digraph includes {" | Out-File $out -Encoding ASCII

Get-ChildItem $srcDir -File | Where-Object { $_.Name -match "\.(cpp|hpp)$" } | ForEach-Object {
    $file = $_.FullName
    $from = $_.Name

    Get-Content $file | ForEach-Object {
        if ($_ -match '^\s*#\s*include\s+"([^"]+)"') {
            $to = $Matches[1]
            $edge = "`"$from`" -> `"$to`";"
            $edge | Out-File $out -Append -Encoding ASCII
        }
    }
}

"}" | Out-File $out -Append -Encoding ASCII

Write-Host "Generated include_graph.dot (ASCII, no BOM)"
