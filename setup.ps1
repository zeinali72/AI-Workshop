#Requires -Version 5.1

# ============================================================
#  AI Fridays - Toolbox Installer  (setup.ps1)
#  Interactive package manager with per-package pages
# ============================================================

$packages = @(
    [ordered]@{ Num=1; Name='Git';         Type='winget'; Pkg='Git.Git';                    VerCmd='git --version';    Needs=@() }
    [ordered]@{ Num=2; Name='Python 3.12'; Type='winget'; Pkg='Python.Python.3.12';         VerCmd='python --version'; Needs=@() }
    [ordered]@{ Num=3; Name='Node.js LTS'; Type='winget'; Pkg='OpenJS.NodeJS.LTS';          VerCmd='node --version';   Needs=@() }
    [ordered]@{ Num=4; Name='VSCode';      Type='winget'; Pkg='Microsoft.VisualStudioCode'; VerCmd='code --version';   Needs=@() }
    [ordered]@{ Num=5; Name='GitHub CLI';  Type='winget'; Pkg='GitHub.cli';                 VerCmd='gh --version';     Needs=@(1) }
    [ordered]@{ Num=6; Name='Claude CLI';  Type='npm';    Pkg='@anthropic-ai/claude-code';  VerCmd='claude --version'; Needs=@(3) }
    [ordered]@{ Num=7; Name='Gemini CLI';  Type='npm';    Pkg='@google/gemini-cli';         VerCmd='gemini --version'; Needs=@(3) }
    [ordered]@{ Num=8; Name='LM Studio';   Type='winget'; Pkg='ElementLabs.LMStudio';       VerCmd='';                 Needs=@() }
)

# ─── Helpers ──────────────────────────────────────────────────────────────────

function cmd-exists($name) {
    return $null -ne (Get-Command $name -ErrorAction SilentlyContinue)
}

function get-version($verCmd) {
    if (-not $verCmd) { return '' }
    try {
        $parts = $verCmd -split ' '
        $out = & $parts[0] $parts[1..($parts.Count - 1)] 2>&1 | Select-Object -First 1
        return "$out".Trim()
    } catch { return '' }
}

function ensure-npm-path {
    if (-not (cmd-exists 'npm')) { return }
    try {
        $prefix = (& npm config get prefix 2>&1 | Select-Object -First 1).Trim()
        if ($prefix -and (Test-Path $prefix) -and ($env:PATH -notlike "*$prefix*")) {
            $env:PATH = "$prefix;$env:PATH"
        }
    } catch {}
}

function get-pkg($num) {
    return $packages | Where-Object { $_.Num -eq $num } | Select-Object -First 1
}

# ─── Status checks ────────────────────────────────────────────────────────────

function pkg-installed($p) {
    if ($p.Type -eq 'winget') {
        if (-not (cmd-exists 'winget')) { return $false }
        & winget list --id $p.Pkg -e --accept-source-agreements 2>&1 | Out-Null
        return $LASTEXITCODE -eq 0
    }
    if (-not (cmd-exists 'npm')) { return $false }
    & npm list -g $p.Pkg --depth=0 2>&1 | Out-Null
    return $LASTEXITCODE -eq 0
}

function pkg-status($p) {
    $inst = pkg-installed $p
    $ver  = if ($inst) { get-version $p.VerCmd } else { '' }
    return @{ Installed = $inst; Version = $ver }
}

function status-label($s) {
    if ($s.Installed) {
        $v = if ($s.Version) { "  $($s.Version)" } else { '' }
        return "[INSTALLED]$v"
    }
    return '[not installed]'
}

# ─── Package operations ───────────────────────────────────────────────────────

function do-install($p) {
    if ($p.Type -eq 'winget') {
        if (-not (cmd-exists 'winget')) { return $false }
        & winget install --id $p.Pkg -e --silent --accept-package-agreements --accept-source-agreements 2>&1 | Out-Null
    } else {
        if (-not (cmd-exists 'npm')) { return $false }
        ensure-npm-path
        & npm install -g $p.Pkg --silent 2>&1 | Out-Null
    }
    return $LASTEXITCODE -eq 0
}

function do-update($p) {
    if ($p.Type -eq 'winget') {
        if (-not (cmd-exists 'winget')) { return $false }
        & winget upgrade --id $p.Pkg -e --silent --accept-package-agreements --accept-source-agreements 2>&1 | Out-Null
    } else {
        if (-not (cmd-exists 'npm')) { return $false }
        & npm update -g $p.Pkg --silent 2>&1 | Out-Null
    }
    return $LASTEXITCODE -eq 0
}

function do-uninstall($p) {
    if ($p.Type -eq 'winget') {
        if (-not (cmd-exists 'winget')) { return $false }
        & winget uninstall --id $p.Pkg -e --silent 2>&1 | Out-Null
    } else {
        if (-not (cmd-exists 'npm')) { return $false }
        & npm uninstall -g $p.Pkg --silent 2>&1 | Out-Null
    }
    return $LASTEXITCODE -eq 0
}

# ─── Pages ────────────────────────────────────────────────────────────────────

function refresh-statuses {
    Write-Host '  Checking package status...' -NoNewline
    $s = @{}
    foreach ($p in $packages) { $s[$p.Num] = pkg-status $p }
    Write-Host ' done.'
    return $s
}

function page-main {
    $statuses = refresh-statuses

    while ($true) {
        Clear-Host
        Write-Host ''
        Write-Host '  ============================================'
        Write-Host '        AI Fridays - Toolbox Installer'
        Write-Host '  ============================================'
        Write-Host ''
        Write-Host '  #  Package            Status'
        Write-Host '  -  -------            ------'
        foreach ($p in $packages) {
            Write-Host ("  [{0}] {1,-18} {2}" -f $p.Num, $p.Name, (status-label $statuses[$p.Num]))
        }
        Write-Host ''
        Write-Host '  [1-8] Package page   [S] Refresh   [A] Install all   [U] Update all   [Q] Quit'
        Write-Host ''

        $choice = (Read-Host '  Choice').Trim()
        switch ($choice.ToUpper()) {
            'Q' { return }
            'S' { $statuses = refresh-statuses }
            'A' { page-install-all; $statuses = refresh-statuses }
            'U' { page-update-all;  $statuses = refresh-statuses }
            { $_ -match '^[1-8]$' } { page-package (get-pkg ([int]$choice)); $statuses = refresh-statuses }
        }
    }
}

function page-status {
    Clear-Host
    Write-Host ''
    Write-Host '  ============================================'
    Write-Host '               Package Status'
    Write-Host '  ============================================'
    Write-Host ''
    Write-Host '  #  Package            Status'
    Write-Host '  -  -------            ------'
    foreach ($p in $packages) {
        $s = pkg-status $p
        Write-Host ("  [{0}] {1,-18} {2}" -f $p.Num, $p.Name, (status-label $s))
    }
    Write-Host ''
    Read-Host '  Press Enter to go back' | Out-Null
}

function page-package($p) {
    $msg = ''
    while ($true) {
        $s = pkg-status $p

        Clear-Host
        Write-Host ''
        Write-Host '  ============================================'
        Write-Host "    [$($p.Num)] $($p.Name)"
        Write-Host '  ============================================'
        if ($msg) { Write-Host "  $msg" }
        $msg = ''
        Write-Host ''

        if ($s.Installed) {
            $ver = if ($s.Version) { $s.Version } else { 'n/a' }
            Write-Host '  Status:  INSTALLED'
            Write-Host "  Version: $ver"
            Write-Host ''
            Write-Host '  [U] Update    [X] Uninstall    [B] Back'
        } else {
            Write-Host '  Status:  NOT INSTALLED'
            if ($p.Needs.Count -gt 0) {
                $reqNames = ($packages | Where-Object { $p.Needs -contains $_.Num } |
                             ForEach-Object { $_.Name }) -join ', '
                Write-Host "  Needs:   $reqNames  (auto-installed)"
            }
            if ($p.Type -eq 'winget' -and -not (cmd-exists 'winget')) {
                Write-Host ''
                Write-Host '  [!] winget not found - update App Installer from Microsoft Store'
            }
            Write-Host ''
            Write-Host '  [I] Install    [B] Back'
        }
        Write-Host ''

        $action = (Read-Host '  Action').Trim().ToUpper()
        switch ($action) {
            'B' { return }
            'I' {
                if (-not $s.Installed) {
                    foreach ($n in $p.Needs) {
                        $dep = get-pkg $n
                        if (-not (pkg-installed $dep)) {
                            Write-Host "  >> Installing $($dep.Name) (dependency)..."
                            do-install $dep | Out-Null
                        }
                    }
                    ensure-npm-path
                    Write-Host "  >> Installing $($p.Name)..."
                    if (do-install $p) {
                        $msg = "[OK] $($p.Name) installed successfully"
                    } else {
                        $msg = "[FAIL] $($p.Name) installation failed"
                    }
                }
            }
            'U' {
                if ($s.Installed) {
                    Write-Host "  >> Updating $($p.Name)..."
                    if (do-update $p) {
                        $msg = "[OK] $($p.Name) updated to latest"
                    } else {
                        $msg = "[INFO] $($p.Name) is already at latest version"
                    }
                }
            }
            'X' {
                if ($s.Installed) {
                    Write-Host "  >> Uninstalling $($p.Name)..."
                    if (do-uninstall $p) {
                        $msg = "[OK] $($p.Name) uninstalled"
                    } else {
                        $msg = "[FAIL] $($p.Name) uninstall failed"
                    }
                }
            }
        }
    }
}

function page-install-all {
    Clear-Host
    Write-Host ''
    Write-Host '  ============================================'
    Write-Host '              Install All'
    Write-Host '  ============================================'
    Write-Host ''
    $confirm = (Read-Host '  Install all packages? (Y/n)').Trim()
    if ($confirm -ieq 'n') { return }

    $results = @()
    foreach ($p in $packages) {
        if (pkg-installed $p) {
            $results += "[ALREADY]   $($p.Name)"
            continue
        }
        foreach ($n in $p.Needs) {
            $dep = get-pkg $n
            if (-not (pkg-installed $dep)) {
                Write-Host "  >> $($dep.Name) (dependency)..."
                do-install $dep | Out-Null
            }
        }
        ensure-npm-path
        Write-Host "  >> $($p.Name)..."
        if (do-install $p) {
            $ver = if ($p.VerCmd) { " -> $(get-version $p.VerCmd)" } else { '' }
            $results += "[INSTALLED] $($p.Name)$ver"
        } else {
            $results += "[FAIL]      $($p.Name)"
        }
    }

    Write-Host ''
    Write-Host '  ============================================'
    Write-Host '                  Summary'
    Write-Host '  ============================================'
    foreach ($r in $results) { Write-Host "  $r" }
    Write-Host ''
    Read-Host '  Press Enter to return' | Out-Null
}

function page-update-all {
    Clear-Host
    Write-Host ''
    Write-Host '  ============================================'
    Write-Host '              Update All'
    Write-Host '  ============================================'
    Write-Host ''
    $confirm = (Read-Host '  Update all installed packages? (Y/n)').Trim()
    if ($confirm -ieq 'n') { return }

    $results = @()
    foreach ($p in $packages) {
        if (-not (pkg-installed $p)) {
            $results += "[SKIP]     $($p.Name)  (not installed)"
            continue
        }
        Write-Host "  >> $($p.Name)..."
        if (do-update $p) {
            $ver = if ($p.VerCmd) { " -> $(get-version $p.VerCmd)" } else { '' }
            $results += "[UPDATED]  $($p.Name)$ver"
        } else {
            $results += "[LATEST]   $($p.Name)"
        }
    }

    Write-Host ''
    Write-Host '  ============================================'
    Write-Host '                  Summary'
    Write-Host '  ============================================'
    foreach ($r in $results) { Write-Host "  $r" }
    Write-Host ''
    Read-Host '  Press Enter to return' | Out-Null
}

# ─── Entry point ──────────────────────────────────────────────────────────────
page-main
