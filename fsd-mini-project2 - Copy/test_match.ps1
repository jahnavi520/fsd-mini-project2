$raw = Get-Content 'data\scholarships.json' -Raw | ConvertFrom-Json
$matches = @()
foreach ($item in $raw) {
    $e = $item.eligibility
    $gMatch = ($e.genders -contains 'Female' -or $e.genders -contains 'ALL' -or $e.genders -contains 'Any')
    $cMatch = ($e.castes -contains 'OBC' -or $e.castes -contains 'BC' -or $e.castes -contains 'ALL')
    $sMatch = ($e.states -contains 'Telangana' -or $e.states -contains 'ALL')
    $iMatch = (150000 -le $e.maxIncome)
    $gpaMatch = (8.5 -ge $e.minGpa)
    $dMatch = ($e.degrees -contains 'ALL' -or ($e.degrees -contains 'B.Tech') -or ($e.degrees -contains 'B.E.'))
    
    if ($gMatch -and $cMatch -and $sMatch -and $iMatch -and $gpaMatch -and $dMatch) {
        $matches += $item
    }
}
Write-Host "Total matched: $($matches.Count)"
foreach ($m in $matches) {
    Write-Host "- $($m.id): $($m.title)"
}
