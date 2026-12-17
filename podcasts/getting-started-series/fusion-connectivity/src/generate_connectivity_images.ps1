param(
    [string]$EpisodeRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$imageDirectory = Join-Path $EpisodeRoot 'images'
New-Item -ItemType Directory -Force -Path $imageDirectory | Out-Null

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function New-Card {
    param(
        [int]$X,
        [int]$Y,
        [int]$Width,
        [int]$Height,
        [string]$Title,
        [string]$Line1 = '',
        [string]$Line2 = '',
        [string]$Class = 'node'
    )

    $titleY = $Y + 46
    $line1Y = $Y + 82
    $line2Y = $Y + 112
    $centerX = $X + [math]::Floor($Width / 2)
    $text = @(
        "<g filter='url(#shadow)'>",
        "<rect class='$Class' x='$X' y='$Y' width='$Width' height='$Height' rx='22'/>",
        "<text class='card-title' x='$centerX' y='$titleY' text-anchor='middle'>$Title</text>"
    )
    if ($Line1) { $text += "<text class='card-text' x='$centerX' y='$line1Y' text-anchor='middle'>$Line1</text>" }
    if ($Line2) { $text += "<text class='card-text' x='$centerX' y='$line2Y' text-anchor='middle'>$Line2</text>" }
    $text += '</g>'
    return ($text -join "`n")
}

function New-Link {
    param(
        [int]$X1,
        [int]$Y1,
        [int]$X2,
        [int]$Y2,
        [string]$Label = '',
        [string]$Class = 'link'
    )

    $midX = [math]::Floor(($X1 + $X2) / 2)
    $midY = [math]::Floor(($Y1 + $Y2) / 2) - 14
    $result = "<line class='$Class' x1='$X1' y1='$Y1' x2='$X2' y2='$Y2' marker-end='url(#arrow)'/>"
    if ($Label) {
        $labelWidth = [math]::Max(120, ($Label.Length * 13) + 28)
        $labelX = $midX - [math]::Floor($labelWidth / 2)
        $result += "`n<rect class='tag-bg' x='$labelX' y='$($midY - 22)' width='$labelWidth' height='32' rx='16'/>"
        $result += "`n<text class='tag' x='$midX' y='$midY' text-anchor='middle'>$Label</text>"
    }
    return $result
}

function New-WirelessLink {
    param(
        [int]$X1,
        [int]$Y1,
        [int]$X2,
        [int]$Y2,
        [string]$Label = ''
    )

    return New-Link -X1 $X1 -Y1 $Y1 -X2 $X2 -Y2 $Y2 -Label $Label -Class 'wireless-link'
}

function Write-ConnectivityImage {
    param(
        [string]$Name,
        [string]$Title,
        [string]$Subtitle,
        [string]$Body
    )

    $svgPath = Join-Path $imageDirectory ($Name + '.svg')
    $pngPath = Join-Path $imageDirectory ($Name + '.png')
    $svg = @"
<svg xmlns="http://www.w3.org/2000/svg" width="1672" height="941" viewBox="0 0 1672 941">
  <defs>
    <linearGradient id="background" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#06172d"/>
      <stop offset="0.58" stop-color="#0b2442"/>
      <stop offset="1" stop-color="#071426"/>
    </linearGradient>
    <radialGradient id="glow" cx="50%" cy="48%" r="55%">
      <stop offset="0" stop-color="#0b4968" stop-opacity="0.52"/>
      <stop offset="1" stop-color="#071426" stop-opacity="0"/>
    </radialGradient>
    <filter id="shadow" x="-20%" y="-20%" width="140%" height="150%">
      <feGaussianBlur in="SourceAlpha" stdDeviation="10" result="blur"/>
      <feOffset in="blur" dx="0" dy="10" result="offsetBlur"/>
      <feComponentTransfer in="offsetBlur" result="shadowAlpha"><feFuncA type="linear" slope="0.65"/></feComponentTransfer>
      <feMerge><feMergeNode in="shadowAlpha"/><feMergeNode in="SourceGraphic"/></feMerge>
    </filter>
    <filter id="cyanGlow" x="-40%" y="-40%" width="180%" height="180%">
      <feGaussianBlur stdDeviation="5" result="blur"/>
      <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
    </filter>
    <marker id="arrow" markerWidth="10" markerHeight="10" refX="9" refY="3" orient="auto" markerUnits="strokeWidth">
      <path d="M0,0 L0,6 L9,3 z" fill="#36d7f2"/>
    </marker>
    <style>
      .page-title { fill:#f7fbff; font:700 54px 'Segoe UI',Arial,sans-serif; }
      .page-subtitle { fill:#80def1; font:400 26px 'Segoe UI',Arial,sans-serif; }
      .footer { fill:#6d9ab8; font:600 19px 'Segoe UI',Arial,sans-serif; letter-spacing:1px; }
      .node { fill:#102b48; stroke:#36d7f2; stroke-width:3; }
      .fusion { fill:#173552; stroke:#ffa940; stroke-width:4; }
      .soft { fill:#10233b; stroke:#587a99; stroke-width:2; }
      .card-title { fill:#f7fbff; font:700 27px 'Segoe UI',Arial,sans-serif; }
      .card-text { fill:#b9d6e8; font:400 21px 'Segoe UI',Arial,sans-serif; }
      .small { fill:#b9d6e8; font:400 18px 'Segoe UI',Arial,sans-serif; }
      .section { fill:#ffa940; font:700 31px 'Segoe UI',Arial,sans-serif; }
      .big { fill:#f7fbff; font:700 64px 'Segoe UI',Arial,sans-serif; }
      .big-blue { fill:#36d7f2; font:700 44px 'Segoe UI',Arial,sans-serif; }
      .link { stroke:#36d7f2; stroke-width:6; fill:none; }
      .wireless-link { stroke:#36d7f2; stroke-width:5; stroke-dasharray:12 10; fill:none; }
      .amber-link { stroke:#ffa940; stroke-width:6; fill:none; }
      .tag-bg { fill:#07172b; stroke:#24506d; stroke-width:1; opacity:0.96; }
      .tag { fill:#d9f7ff; font:600 18px 'Segoe UI',Arial,sans-serif; }
      .badge { fill:#ffa940; }
      .badge-text { fill:#07172b; font:700 20px 'Segoe UI',Arial,sans-serif; }
      .table-header { fill:#123955; stroke:#36d7f2; stroke-width:2; }
      .table-row { fill:#0d2741; stroke:#28506d; stroke-width:1.5; }
      .table-row-alt { fill:#112e49; stroke:#28506d; stroke-width:1.5; }
      .table-title { fill:#f7fbff; font:700 22px 'Segoe UI',Arial,sans-serif; }
      .table-text { fill:#d6e9f5; font:400 18px 'Segoe UI',Arial,sans-serif; }
      .check { fill:#78e08f; font:700 25px 'Segoe UI',Arial,sans-serif; }
      .warn { fill:#ffa940; font:700 24px 'Segoe UI',Arial,sans-serif; }
    </style>
  </defs>
  <rect width="1672" height="941" fill="url(#background)"/>
  <rect width="1672" height="941" fill="url(#glow)"/>
  <g opacity="0.14" stroke="#36d7f2" stroke-width="2">
    <path d="M40 180 L230 85 L410 165 L585 70" fill="none"/>
    <path d="M1180 80 L1370 160 L1585 70" fill="none"/>
    <path d="M30 760 L205 835 L390 770" fill="none"/>
    <circle cx="230" cy="85" r="6" fill="#36d7f2"/><circle cx="410" cy="165" r="6" fill="#36d7f2"/>
    <circle cx="1370" cy="160" r="6" fill="#36d7f2"/><circle cx="205" cy="835" r="6" fill="#36d7f2"/>
  </g>
  <text class="page-title" x="84" y="78">$Title</text>
  <text class="page-subtitle" x="86" y="116">$Subtitle</text>
  <line x1="84" y1="139" x2="1588" y2="139" stroke="#1b5774" stroke-width="2"/>
  $Body
  <line x1="84" y1="884" x2="1588" y2="884" stroke="#1b5774" stroke-width="2"/>
  <text class="footer" x="84" y="918">LCC FUSION</text>
  <text class="footer" x="1588" y="918" text-anchor="end">MODERN LAYOUT AUTOMATION</text>
</svg>
"@

    [System.IO.File]::WriteAllText($svgPath, $svg, $utf8NoBom)
    & inkscape.com $svgPath --export-png=$pngPath --export-width=1672 --export-height=941 | Out-Null
    if (-not (Test-Path -LiteralPath $pngPath)) {
        throw "Inkscape did not create $pngPath"
    }
}

# 01 - Episode title
$body = @()
$body += New-Card 630 285 412 210 'Fusion LCC Node' 'One system' 'Several connection choices' 'fusion'
$body += New-Card 125 255 300 145 'Wired' 'CAN / USB Serial' 'Node Bus / Local I/O'
$body += New-Card 1247 255 300 145 'Wireless' 'BLE / Bluetooth / Wi-Fi' 'ESP-NOW / LinkNow'
$body += New-Link 425 330 630 360 'Permanent paths'
$body += New-WirelessLink 1247 360 1042 360 'Mobile and remote'
$body += "<text class='big-blue' x='836' y='605' text-anchor='middle'>Choose the connection that fits each job</text>"
$body += "<text class='card-text' x='836' y='662' text-anchor='middle'>One layout can freely mix wired and wireless Fusion connections</text>"
Write-ConnectivityImage '01-fusion-connectivity' 'Fusion Connectivity' 'Planning wired and wireless communications' ($body -join "`n")

# 02 - Wired or wireless
$body = @()
$body += "<rect class='soft' x='110' y='210' width='680' height='540' rx='30' filter='url(#shadow)'/>"
$body += "<rect class='soft' x='882' y='210' width='680' height='540' rx='30' filter='url(#shadow)'/>"
$body += "<text class='section' x='450' y='270' text-anchor='middle'>Usually Choose Wired</text>"
$body += "<text class='section' x='1222' y='270' text-anchor='middle'>Usually Choose Wireless</text>"
$wiredItems = @('Permanent equipment','Practical cable route','Predictable communications','Easy to trace and service','Local Node Bus hardware')
$wirelessItems = @('Cable crosses an aisle','Finished scenery blocks route','Computer or display must move','Remote I/O is easier to power locally','Mobility adds real value')
for ($i=0; $i -lt 5; $i++) {
    $y = 340 + ($i * 76)
    $body += "<circle cx='170' cy='$($y - 8)' r='12' fill='#36d7f2'/><text class='card-title' x='205' y='$y'>$($wiredItems[$i])</text>"
    $body += "<circle cx='942' cy='$($y - 8)' r='12' fill='#ffa940'/><text class='card-title' x='977' y='$y'>$($wirelessItems[$i])</text>"
}
$body += "<rect class='fusion' x='533' y='782' width='606' height='64' rx='32'/><text class='card-title' x='836' y='823' text-anchor='middle'>Start with the layout need - then choose the technology</text>"
Write-ConnectivityImage '02-wired-or-wireless' 'Wired or Wireless?' 'The layout need makes the choice easier' ($body -join "`n")

# 03 - Wired connection roles
$body = @()
$body += New-Card 75 285 240 160 'Windows' 'CDI Tool' 'Serial Terminal'
$body += New-Card 380 285 240 160 'CAN Adapter' 'CAN / SLCAN' 'Computer to network'
$body += New-Card 685 285 240 160 'Fusion Node' 'LCC and CDI' 'USB Serial' 'fusion'
$body += New-Card 990 285 240 160 'Node Bus Hub' 'Local card bus' 'Power connections'
$body += New-Card 1295 285 240 160 'I/O Hardware' 'Cards / breakouts' 'Layout devices'
$body += New-Link 315 345 380 345 'USB'
$body += New-Link 620 345 685 345 'CAN BUS'
$body += New-Link 925 345 990 345 'Node Bus'
$body += New-Link 1230 345 1295 345 'Local I/O'
$body += "<path class='link' d='M195 445 C195 650 805 650 805 445' marker-end='url(#arrow)'/><rect class='tag-bg' x='405' y='600' width='380' height='38' rx='19'/><text class='tag' x='595' y='626' text-anchor='middle'>USB Serial reaches one Fusion Node</text>"
$body += "<text class='card-text' x='836' y='760' text-anchor='middle'>CAN Network, USB Serial, Node Bus, and local I/O are separate wired paths</text>"
Write-ConnectivityImage '03-wired-connections' 'Wired Connection Roles' 'Each cable path has one clear responsibility' ($body -join "`n")

# 04 - CAN network and termination
$body = @()
$body += New-Card 130 315 330 170 'Other LCC Node' 'Physical network end' 'Manual termination if required'
$body += New-Card 671 315 330 170 'Fusion LCC Node' 'Middle of CAN Network' 'No end termination' 'fusion'
$body += New-Card 1212 315 330 170 'Fusion LCC Node' 'Physical network end' 'Automatic termination' 'fusion'
$body += New-Link 460 385 671 385 'CAN BUS Cable'
$body += New-Link 1001 385 1212 385 'CAN BUS Cable'
$body += "<circle class='badge' cx='295' cy='566' r='52'/><text class='badge-text' x='295' y='560' text-anchor='middle'>120</text><text class='badge-text' x='295' y='585' text-anchor='middle'>ohm</text>"
$body += "<circle class='badge' cx='1377' cy='566' r='52'/><text class='badge-text' x='1377' y='560' text-anchor='middle'>120</text><text class='badge-text' x='1377' y='585' text-anchor='middle'>ohm</text>"
$body += "<text class='big-blue' x='836' y='710' text-anchor='middle'>Exactly two CAN terminations</text>"
$body += "<text class='card-text' x='836' y='756' text-anchor='middle'>One at each physical end - none in the middle</text>"
Write-ConnectivityImage '04-can-network' 'Plan the Wired CAN Network' 'One continuous bus with two physical ends' ($body -join "`n")

# 05 - Wireless connection roles
$body = @()
$body += New-Card 651 360 370 175 'Fusion LCC Node' 'Local wireless services' 'No Internet required' 'fusion'
$body += New-Card 90 205 300 135 'Windows Computer' 'BLE: CDI and CAN' ''
$body += New-Card 90 610 300 135 'Phone / Tablet' 'Bluetooth Serial' 'Messages and commands'
$body += New-Card 1282 205 300 135 'Web Browser' 'Wi-Fi AP or router' 'CDI / status / OTA'
$body += New-Card 1282 610 300 135 'Fusion LCC Node' 'Wi-Fi or ESP-NOW' 'Wireless CAN link'
$body += New-Card 480 690 300 135 'Node Bus Bridge' 'ESP-NOW remote I/O' 'LinkNow setup'
$body += New-Card 892 690 300 135 'Wireless Display' 'ESP-NOW text / buttons' 'LinkNow setup'
$body += New-WirelessLink 390 270 651 405 'BLE'
$body += New-WirelessLink 390 670 651 500 'Bluetooth Serial'
$body += New-WirelessLink 1282 270 1021 405 'Wi-Fi'
$body += New-WirelessLink 1282 670 1021 500 'Wi-Fi / ESP-NOW'
$body += New-WirelessLink 780 690 780 535 'ESP-NOW'
$body += New-WirelessLink 892 755 892 535 'ESP-NOW'
Write-ConnectivityImage '05-wireless-connections' 'Wireless Connection Roles' 'BLE, Bluetooth, Wi-Fi, and ESP-NOW solve different problems' ($body -join "`n")

# 06 - Wireless dependencies table
$body = @()
$x = @(70, 330, 760, 1190)
$w = @(260, 430, 430, 410)
$headers = @('Option','Initial setup','Long-term dependency','Local access planning')
for ($c=0; $c -lt 4; $c++) {
    $body += "<rect class='table-header' x='$($x[$c])' y='190' width='$($w[$c])' height='62'/><text class='table-title' x='$($x[$c] + 18)' y='230'>$($headers[$c])</text>"
}
$rows = @(
    @('BLE','Select Node in app','BLE device and app','Confirm intended nearby Node'),
    @('Bluetooth Serial','Pair or select Node','Bluetooth device and app','Access to messages and commands'),
    @('Wi-Fi Access Point','Select Node network','Fusion Node and browser','No router or Internet required'),
    @('Router Wi-Fi','Enter SSID and password','Router and credentials','Update Nodes if credentials change'),
    @('ESP-NOW bridge','Set bridge IDs in CDI','Compatible Fusion Nodes','Update IDs after replacement'),
    @('Fusion LinkNow','Start on both devices','Linked Fusion devices','Relink after device replacement')
)
for ($r=0; $r -lt $rows.Count; $r++) {
    $y = 252 + ($r * 86)
    $rowClass = if (($r % 2) -eq 0) {'table-row'} else {'table-row-alt'}
    for ($c=0; $c -lt 4; $c++) {
        $body += "<rect class='$rowClass' x='$($x[$c])' y='$y' width='$($w[$c])' height='86'/><text class='table-text' x='$($x[$c] + 18)' y='$($y + 50)'>$($rows[$r][$c])</text>"
    }
}
$body += "<text class='card-text' x='836' y='815' text-anchor='middle'>Router Wi-Fi creates the largest continuing infrastructure and credential dependency</text>"
Write-ConnectivityImage '06-wireless-dependencies' 'Plan Setup and Long-Term Dependencies' 'The first connection is only part of the planning decision' ($body -join "`n")

# 07 - LinkNow
$body = @()
$body += New-Card 170 325 360 185 'Fusion LCC Node' 'Start LinkNow' '30-second pairing window' 'fusion'
$body += New-Card 1142 230 360 160 'Node Bus Bridge' 'Start LinkNow' 'Remote I/O'
$body += New-Card 1142 560 360 160 'Wireless Display' 'Start LinkNow' 'Status and buttons'
$body += New-WirelessLink 530 390 1142 310 'Automatic pairing'
$body += New-WirelessLink 530 455 1142 640 'Automatic pairing'
$body += "<rect class='soft' x='600' y='560' width='430' height='180' rx='26'/><text class='section' x='815' y='610' text-anchor='middle'>No Shared GUI Required</text><text class='card-text' x='815' y='653' text-anchor='middle'>No Wi-Fi name or password</text><text class='card-text' x='815' y='686' text-anchor='middle'>No PIN or confirmation screen</text><text class='card-text' x='815' y='719' text-anchor='middle'>ESP-NOW carries normal messages afterward</text>"
$body += "<text class='big-blue' x='836' y='805' text-anchor='middle'>Fusion-specific, simple, local device linking</text>"
Write-ConnectivityImage '07-linknow' 'Fusion LinkNow' 'Pair supported Fusion devices without a configuration screen' ($body -join "`n")

# 08 - Mixed layout
$body = @()
$body += "<line class='link' x1='135' y1='470' x2='1500' y2='470'/>"
$body += "<rect class='tag-bg' x='455' y='430' width='210' height='38' rx='19'/><text class='tag' x='560' y='456' text-anchor='middle'>Wired CAN backbone</text>"
$body += New-Card 135 350 300 155 'Node Bus A' 'Node Card and I/O' 'Wired Node Bus' 'fusion'
$body += New-Card 686 350 300 155 'Node Bus B' 'Node Card and I/O' 'Wired Node Bus' 'fusion'
$body += New-Card 1237 350 300 155 'Other LCC Node' 'Shared CAN Network' ''
$body += New-Card 145 165 290 125 'Windows Laptop' 'BLE CDI access' ''
$body += New-Card 690 165 290 125 'Web Browser' 'Wi-Fi administration' ''
$body += New-Card 480 650 300 135 'Node Bus Bridge' 'ESP-NOW remote I/O' 'LinkNow'
$body += New-Card 895 650 300 135 'Wireless Display' 'ESP-NOW status / buttons' 'LinkNow'
$body += New-WirelessLink 290 290 290 350 'BLE'
$body += New-WirelessLink 835 290 835 350 'Wi-Fi'
$body += New-WirelessLink 835 505 630 650 'ESP-NOW'
$body += New-WirelessLink 835 505 1045 650 'ESP-NOW'
$body += "<text class='card-text' x='836' y='830' text-anchor='middle'>Use each wired or wireless connection where it provides a clear practical benefit</text>"
Write-ConnectivityImage '08-mixed-layout' 'One Layout Can Mix Connections' 'A practical Fusion layout does not need one universal transport' ($body -join "`n")

# 09 - Closing guides
$body = @()
$body += "<g filter='url(#shadow)'><rect class='node' x='170' y='220' width='570' height='455' rx='28'/><rect x='170' y='220' width='570' height='90' rx='28' fill='#143a58'/><text class='section' x='455' y='278' text-anchor='middle'>Wired Connectivity</text><text class='card-title' x='220' y='365'>CAN Network</text><text class='card-title' x='220' y='425'>CAN / SLCAN adapters</text><text class='card-title' x='220' y='485'>USB Serial</text><text class='card-title' x='220' y='545'>Node Bus and local I/O</text><text class='card-text' x='220' y='620'>Permanent, traceable connections</text></g>"
$body += "<g filter='url(#shadow)'><rect class='node' x='932' y='220' width='570' height='455' rx='28'/><rect x='932' y='220' width='570' height='90' rx='28' fill='#143a58'/><text class='section' x='1217' y='278' text-anchor='middle'>Wireless Connectivity</text><text class='card-title' x='982' y='365'>BLE and Bluetooth Serial</text><text class='card-title' x='982' y='425'>Wi-Fi AP or router</text><text class='card-title' x='982' y='485'>ESP-NOW bridges</text><text class='card-title' x='982' y='545'>Fusion LinkNow</text><text class='card-text' x='982' y='620'>Mobile and remote connections</text></g>"
$body += "<rect class='fusion' x='390' y='735' width='892' height='76' rx='38'/><text class='card-title' x='836' y='783' text-anchor='middle'>Start with the layout need - plan the connection that fits each job</text>"
Write-ConnectivityImage '09-connectivity-guides' 'Two Companion Planning Guides' 'The video teaches the choices; the guides remain the detailed reference' ($body -join "`n")

Write-Output "Created nine SVG and PNG connectivity images in $imageDirectory"
