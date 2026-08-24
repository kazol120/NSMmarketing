$exclude = @('node_modules', 'vendor', '.git', 'backups')
$files = Get-ChildItem -Path 'e:\laragon\www\nsmmarketing' | Where-Object { $exclude -notcontains $_.Name }
Compress-Archive -Path $files.FullName -DestinationPath 'e:\laragon\www\nsmmarketing\backups\nsmmarketing_full_backup_2026-08-23.zip' -Force
