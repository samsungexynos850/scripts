#!/bin/bash

INPUT="commits.txt"
OUTPUT="filtered.txt"

# Load all subjects from kernel/bpf into one big string
TARGET_LOG=$(git log --pretty=format:"%s" -- kernel/bpf)

# Empty output
> "$OUTPUT"

while IFS= read -r hash; do
    [ -z "$hash" ] && continue

    # Get subject for the commit
    subject=$(git log -1 --pretty=format:"%s" "$hash")

    # Substring match: Does TARGET_LOG contain subject?
    if [[ "$TARGET_LOG" == *"$subject"* ]]; then
        # subject exists inside target → filter out
        echo "Filtered: $hash  ($subject)" >&2
    else
        # subject NOT found → keep it
        echo "$hash" >> "$OUTPUT"
    fi

done < "$INPUT"

echo "Done. Filtered list written to $OUTPUT"
