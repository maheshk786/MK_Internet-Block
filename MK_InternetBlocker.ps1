Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

# ================= CONFIG =================
$RulesPath = Join-Path $env:LOCALAPPDATA "MK_InternetRules"
if (!(Test-Path $RulesPath)) {
    New-Item -ItemType Directory -Path $RulesPath | Out-Null
}

function Is-ValidName($name) {
    return $name -match '^[a-zA-Z0-9_]+$'
}

function Open-Donate {
    Start-Process "https://ko-fi.com/maheshkarande"
}

# ================= COLORS =================
$ColorBg      = [System.Drawing.Color]::FromArgb(245,245,247)
$ColorCard    = [System.Drawing.Color]::White
$ColorHeader  = [System.Drawing.Color]::FromArgb(0,122,255)
$ColorText    = [System.Drawing.Color]::FromArgb(28,28,30)
$ColorSubText = [System.Drawing.Color]::FromArgb(99,99,102)
$ColorGreen   = [System.Drawing.Color]::FromArgb(52,199,89)
$ColorRed     = [System.Drawing.Color]::FromArgb(255,59,48)
$ColorGrayBtn = [System.Drawing.Color]::FromArgb(142,142,147)
$ColorBlueBtn = [System.Drawing.Color]::FromArgb(0,122,255)

# ================= FONTS =================
$FontTitle   = New-Object System.Drawing.Font("Segoe UI",16,[System.Drawing.FontStyle]::Bold)
$FontSection = New-Object System.Drawing.Font("Segoe UI",11,[System.Drawing.FontStyle]::Bold)
$FontNormal  = New-Object System.Drawing.Font("Segoe UI",10)

# ================= FORM =================
$form = New-Object System.Windows.Forms.Form
$form.Text = "Internet Firewall Manager"
$form.Size = New-Object System.Drawing.Size(860,560)
$form.StartPosition = "CenterScreen"
$form.BackColor = $ColorBg
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.Font = $FontNormal
$form.AutoScaleMode = "Dpi"
$form.ShowInTaskbar = $true
$form.ControlBox = $true

$form.Add_FormClosing({
    param($sender, $e)
    $e.Cancel = $false
    [System.Windows.Forms.Application]::Exit()
})

# ================= HEADER =================
$header = New-Object System.Windows.Forms.Panel
$header.Dock = "Top"
$header.Height = 80
$header.BackColor = $ColorHeader
$form.Controls.Add($header)

$title = New-Object System.Windows.Forms.Label
$title.Text = "Internet Control"
$title.Font = $FontTitle
$title.ForeColor = "White"
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(24,14)
$header.Controls.Add($title)

$subtitle = New-Object System.Windows.Forms.Label
$subtitle.Text = "Windows Firewall Manager"
$subtitle.Font = $FontNormal
$subtitle.ForeColor = [System.Drawing.Color]::FromArgb(230,240,255)
$subtitle.AutoSize = $true
$subtitle.Location = New-Object System.Drawing.Point(26,46)
$header.Controls.Add($subtitle)

# ================= LEFT CARD =================
$leftCard = New-Object System.Windows.Forms.Panel
$leftCard.Location = New-Object System.Drawing.Point(24,110)
$leftCard.Size = New-Object System.Drawing.Size(380,330)
$leftCard.BackColor = $ColorCard
$form.Controls.Add($leftCard)

$leftTitle = New-Object System.Windows.Forms.Label
$leftTitle.Text = "Block Internet"
$leftTitle.Font = $FontSection
$leftTitle.ForeColor = $ColorText
$leftTitle.AutoSize = $true
$leftTitle.Location = New-Object System.Drawing.Point(16,16)
$leftCard.Controls.Add($leftTitle)

$lblPath = New-Object System.Windows.Forms.Label
$lblPath.Text = "Application"
$lblPath.ForeColor = $ColorSubText
$lblPath.AutoSize = $true
$lblPath.Location = New-Object System.Drawing.Point(16,56)
$leftCard.Controls.Add($lblPath)

$txtPath = New-Object System.Windows.Forms.TextBox
$txtPath.Location = New-Object System.Drawing.Point(16,76)
$txtPath.Size = New-Object System.Drawing.Size(260,28)
$txtPath.ReadOnly = $true
$leftCard.Controls.Add($txtPath)

$btnBrowse = New-Object System.Windows.Forms.Button
$btnBrowse.Text = "Browse"
$btnBrowse.Size = New-Object System.Drawing.Size(80,28)
$btnBrowse.Location = New-Object System.Drawing.Point(284,76)
$leftCard.Controls.Add($btnBrowse)

$lblRule = New-Object System.Windows.Forms.Label
$lblRule.Text = "Rule Name"
$lblRule.ForeColor = $ColorSubText
$lblRule.AutoSize = $true
$lblRule.Location = New-Object System.Drawing.Point(16,120)
$leftCard.Controls.Add($lblRule)

$txtRule = New-Object System.Windows.Forms.TextBox
$txtRule.Location = New-Object System.Drawing.Point(16,140)
$txtRule.Size = New-Object System.Drawing.Size(348,28)
$leftCard.Controls.Add($txtRule)

$hint = New-Object System.Windows.Forms.Label
$hint.Text = "Prefix applied automatically: MK_Internet_"
$hint.Font = New-Object System.Drawing.Font("Segoe UI",8)
$hint.ForeColor = $ColorSubText
$hint.AutoSize = $true
$hint.Location = New-Object System.Drawing.Point(16,174)
$leftCard.Controls.Add($hint)

$btnBlock = New-Object System.Windows.Forms.Button
$btnBlock.Text = "Block Internet"
$btnBlock.Font = $FontSection
$btnBlock.Size = New-Object System.Drawing.Size(348,46)
$btnBlock.Location = New-Object System.Drawing.Point(16,240)
$btnBlock.BackColor = $ColorGreen
$btnBlock.ForeColor = "White"
$btnBlock.FlatStyle = "Flat"
$leftCard.Controls.Add($btnBlock)

# ================= RIGHT CARD =================
$rightCard = New-Object System.Windows.Forms.Panel
$rightCard.Location = New-Object System.Drawing.Point(432,110)
$rightCard.Size = New-Object System.Drawing.Size(400,330)
$rightCard.BackColor = $ColorCard
$form.Controls.Add($rightCard)

$rightTitle = New-Object System.Windows.Forms.Label
$rightTitle.Text = "Blocked Applications"
$rightTitle.Font = $FontSection
$rightTitle.ForeColor = $ColorText
$rightTitle.AutoSize = $true
$rightTitle.Location = New-Object System.Drawing.Point(16,16)
$rightCard.Controls.Add($rightTitle)

$listRules = New-Object System.Windows.Forms.ListBox
$listRules.Location = New-Object System.Drawing.Point(16,50)
$listRules.Size = New-Object System.Drawing.Size(368,170)
$listRules.Font = $FontNormal
$rightCard.Controls.Add($listRules)

$btnUnblock = New-Object System.Windows.Forms.Button
$btnUnblock.Text = "Unblock Selected"
$btnUnblock.Font = $FontSection
$btnUnblock.Size = New-Object System.Drawing.Size(368,42)
$btnUnblock.Location = New-Object System.Drawing.Point(16,226)
$btnUnblock.BackColor = $ColorRed
$btnUnblock.ForeColor = "White"
$btnUnblock.FlatStyle = "Flat"
$rightCard.Controls.Add($btnUnblock)

# ================= STATUS =================
$status = New-Object System.Windows.Forms.Label
$status.Dock = "Bottom"
$status.Height = 32
$status.Padding = "16,0,0,0"
$status.TextAlign = "MiddleLeft"
$status.Text = "Ready"
$status.ForeColor = $ColorText
$form.Controls.Add($status)

# ================= DONATE + EXIT =================
$btnDonate = New-Object System.Windows.Forms.Button
$btnDonate.Text = "Donate ☕"
$btnDonate.Size = New-Object System.Drawing.Size(100,30)
$btnDonate.Location = New-Object System.Drawing.Point(650,455)
$btnDonate.BackColor = $ColorBlueBtn
$btnDonate.ForeColor = "White"
$btnDonate.FlatStyle = "Flat"
$form.Controls.Add($btnDonate)

$btnExit = New-Object System.Windows.Forms.Button
$btnExit.Text = "Exit"
$btnExit.Size = New-Object System.Drawing.Size(80,30)
$btnExit.Location = New-Object System.Drawing.Point(760,455)
$btnExit.BackColor = $ColorGrayBtn
$btnExit.ForeColor = "White"
$btnExit.FlatStyle = "Flat"
$form.Controls.Add($btnExit)

$btnDonate.Add_Click({ Open-Donate })
$btnExit.Add_Click({ $form.Close() })

# ================= LOAD RULES =================
function Load-Rules {
    $listRules.Items.Clear()
    Get-ChildItem $RulesPath -Filter *.json -ErrorAction SilentlyContinue | ForEach-Object {
        $json = Get-Content $_.FullName | ConvertFrom-Json
        $listRules.Items.Add($json.RuleName)
    }
}
Load-Rules

# ================= BROWSE =================
$btnBrowse.Add_Click({
    $ofd = New-Object System.Windows.Forms.OpenFileDialog
    $ofd.Filter = "Executable (*.exe)|*.exe"
    if ($ofd.ShowDialog($form) -eq [System.Windows.Forms.DialogResult]::OK) {
        $txtPath.Text = $ofd.FileName
        $exeName = [System.IO.Path]::GetFileNameWithoutExtension($ofd.FileName)
        $exeName = $exeName -replace '[^a-zA-Z0-9_]', ''
        $txtRule.Text = $exeName
        $status.Text = "Selected $($ofd.SafeFileName)"
    }
})

# ================= EVENTS =================
$btnBlock.Add_Click({
    if (!$txtPath.Text) { $status.Text = "Select an application"; return }
    if (!(Is-ValidName $txtRule.Text)) { $status.Text = "Invalid rule name"; return }

    $ruleName = "MK_Internet_$($txtRule.Text)"
    $jsonFile = Join-Path $RulesPath "$ruleName.json"
    if (Test-Path $jsonFile) { $status.Text = "Rule already exists"; return }

    netsh advfirewall firewall add rule `
        name="$ruleName" dir=out action=block `
        program="$($txtPath.Text)" enable=yes | Out-Null

    @{
        RuleName = $ruleName
        Program  = $txtPath.Text
        Created  = (Get-Date)
    } | ConvertTo-Json | Set-Content $jsonFile

    Load-Rules
    $txtPath.Clear()
    $txtRule.Clear()
    $status.Text = "Internet blocked"
})

$btnUnblock.Add_Click({
    if (!$listRules.SelectedItem) { $status.Text = "Select a rule"; return }

    $ruleName = $listRules.SelectedItem.ToString()
    $jsonFile = Join-Path $RulesPath "$ruleName.json"

    netsh advfirewall firewall delete rule name="$ruleName" | Out-Null
    if (Test-Path $jsonFile) { Remove-Item $jsonFile -Force }

    Load-Rules
    $status.Text = "Internet unblocked"
})

# ================= RUN =================
$form.ShowDialog()
