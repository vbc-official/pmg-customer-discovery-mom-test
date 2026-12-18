<#
.SYNOPSIS
PowerShell runner for standalone skill repository pmg-customer-discovery-mom-test.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pmg-customer-discovery-mom-test'
)

$ErrorActionPreference = 'Stop'
$SkillId = '254'
$SkillSlug = 'pmg-customer-discovery-mom-test'
$RepoUrl = 'https://github.com/vbc-official/pmg-customer-discovery-mom-test.git'

$RequiredInputs = @(
    @{ Field = 'Riskiest Assumption to Test'; Detail = 'The core hypothesis about user pain, frequency, or willingness to switch that could invalidate the initiative.' },
    @{ Field = 'Target Participant Profile'; Detail = 'Specific role, company size, or usage behavior of interviewees to recruit.' },
    @{ Field = 'Current Product Context'; Detail = 'Brief summary of what exists today or what problem domain is being explored (kept hidden during early questions).' },
    @{ Field = 'Decision Threshold'; Detail = 'What signal would confirm or falsify the hypothesis after 5 to 10 interviews.' }
)
$Checklist = @(
    'Mom-Test compliant interview script with opening context, past-behavior prompts, and commitment asks.',
    'Banned-question check confirming zero hypothetical or leading prompts.',
    'Structured interview synthesis matrix separating observed facts, workarounds, and commitments.',
    'Go / Pivot / Kill recommendation tied to the initial riskiest assumptions.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Conducting Unbiased Customer Discovery Interviews Using The Mom Test'
            Category = 'Product Management & Agile'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
