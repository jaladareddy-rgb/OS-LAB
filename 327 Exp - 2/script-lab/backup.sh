
#!/usr/bin/env bash
set -u

mkdir -p backup || exit 1
count=0

for file in *.txt
do
    [ -f "$file" ] || continue

    if [ -e "backup/$file" ]; then
        echo "Skipped: $file (exists)"
    elif cp -- "$file" backup/; then
        echo "Copied: $file"
        count=$((count + 1))
    else
        echo "Copy failed: $file" >&2
        exit 1
    fi
done

echo "Files copied: $count"
