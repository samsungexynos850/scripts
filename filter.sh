#!/bin/bash

INPUT="commits.txt"
OUTPUT="filtered_commits.txt"

mapfile -t FS_SUBJECTS < <(git log --pretty=format:"%s" -- fs/)

ALL_SUBJECTS=$(printf "%s\n" "${FS_SUBJECTS[@]}")

> "$OUTPUT"

while read -r commit; do
    # skip empty lines
    [ -z "$commit" ] && continue

    # get the subject line of this commit
    subject=$(git log -n 1 --pretty=format:"%s" "$commit")

    # check if that subject exists in fs/ history
    if ! grep -Fxq "$subject" <<< "$ALL_SUBJECTS"; then
        echo "$commit" >> "$OUTPUT"
    fi
done < "$INPUT"
