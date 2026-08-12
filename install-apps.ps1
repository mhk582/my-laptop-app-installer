$log = "C:\Windows\Temp\winget-install.log"
Start-Transcript -Path $log -Append

$apps = @(
    "Google.ChromeEnterprise",
    "Mozilla.Firefox",
    "WPSOffice.WPSOffice",
    "Microsoft.VisualStudioCode",
    "Postman.Postman",
    "dotPDN.Paint.NET",
    "RARLab.WinRAR",
    "WireGuard.WireGuard",
    "Cloudflare.Warp"
)

foreach ($app in $apps) {
    winget install --id $app --silent --accept-package-agreements --accept-source-agreements --override "/quiet /norestart"
}

Stop-Transcript