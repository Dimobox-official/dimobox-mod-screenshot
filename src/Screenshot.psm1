function Initialize-DimoboxPlugin($Api) {
    $Api.Commands['shot'] = [pscustomobject]@{
        Title = 'Screenshot'; Description = 'Скриншот всех экранов в PNG'
        Handler = { param($Text)
            Add-Type -AssemblyName System.Windows.Forms, System.Drawing
            $b = [System.Windows.Forms.SystemInformation]::VirtualScreen
            $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
            $g = [System.Drawing.Graphics]::FromImage($bmp)
            $g.CopyFromScreen($b.Left, $b.Top, 0, 0, $bmp.Size)
            $dir = Join-Path $env:USERPROFILE 'Pictures\Dimobox'
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
            $f = Join-Path $dir ('shot_{0:yyyyMMdd_HHmmss}.png' -f (Get-Date))
            $bmp.Save($f, [System.Drawing.Imaging.ImageFormat]::Png)
            $g.Dispose(); $bmp.Dispose()
            "Скриншот сохранён: $f"
        }
    }
}
Export-ModuleMember -Function Initialize-DimoboxPlugin
