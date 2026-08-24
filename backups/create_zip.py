import os
import zipfile

root_dir = r"e:\laragon\www\nsmmarketing"
output_zip = r"e:\laragon\www\nsmmarketing\backups\nsmmarketing_full_backup_2026-08-23.zip"

exclude_dirs = {"node_modules", "vendor", ".git", "backups", "scratch"}

print(f"Creating full project backup ZIP: {output_zip}")

with zipfile.ZipFile(output_zip, 'w', zipfile.ZIP_DEFLATED) as zipf:
    for current_root, dirs, files in os.walk(root_dir):
        # Filter out excluded directories in-place
        dirs[:] = [d for d in dirs if d not in exclude_dirs]
        
        for file in files:
            file_path = os.path.join(current_root, file)
            arcname = os.path.relpath(file_path, root_dir)
            try:
                zipf.write(file_path, arcname)
            except Exception as e:
                print(f"Skipping {arcname}: {e}")

print("ZIP Backup creation completed successfully!")
