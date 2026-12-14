#!/bin/bash

# File Organizer

SOURCE="$HOME/project/file-organizer/Downloads"
DEST="$HOME/project/file-organizer/Organized"
LOG="$HOME/project/file-organizer/logs/organizer.log"

mkdir -p "$DEST/PDFs" "$DEST/Images" "$DEST/Documents" "$DEST/Archives" "$DEST/Scripts" "$DEST/Others"


echo "Starting file organization: $(date)" >> "$LOG"

for file in "$SOURCE"/*; do
    [ -f "$file" ] || continue

    filename=$(basename "$file")

        case "${filename##*.}" in
        pdf)
            target="PDFs"
            ;;
        jpg|jpeg|png)
            target="Images"
            ;;
        txt|doc|docx)
            target="Documents"
            ;;
        zip|tar|gz)
            target="Archives"
            ;;
        sh)
            target="Scripts"
            ;;
        *)
            target="Others"
            ;;
    esac

    mv -- "$file" "$DEST/$target/"

    echo "Moved: $filename -> $target" >> "$LOG"

done

echo "Organization completed: $(date)" >> "$LOG"