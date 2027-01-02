#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
    printf 'Usage: %s <srcdir> <closed-source-dir> <open-source-dir>\n' "$0" >&2
    exit 2
fi

# GNU patch fuzz factor: 0 requires all context lines to match.
# Override per build with PATCH_FUZZ=1, PATCH_FUZZ=2, etc.
PATCH_FUZZ=${PATCH_FUZZ:-2}
if [[ ! "$PATCH_FUZZ" =~ ^[0-9]+$ ]]; then
    printf 'ERROR: PATCH_FUZZ must be a non-negative integer: %s\n' "$PATCH_FUZZ" >&2
    exit 2
fi

srcdir=$1
closed_source=$2
open_source=$3
series_file="$srcdir/series.resolved"

if [[ ! -f "$series_file" ]]; then
    printf 'ERROR: missing patch series: %s\n' "$series_file" >&2
    exit 1
fi

trim() {
    local value=$1
    value="${value#"${value%%[![:space:]]*}"}"
    value="${value%"${value##*[![:space:]]}"}"
    printf '%s' "$value"
}

printf 'GNU patch fuzz factor: %s\n' "$PATCH_FUZZ"

line_number=0
patch_number=0

while IFS= read -r line || [[ -n "$line" ]]; do
    line_number=$((line_number + 1))
    line=${line%$'\r'}
    line=$(trim "$line")

    [[ -z "$line" || "$line" == \#* ]] && continue

    target=
    patch_name=
    extra=
    IFS='|' read -r target patch_name extra <<< "$line"

    target=$(trim "$target")
    patch_name=$(trim "$patch_name")
    extra=$(trim "$extra")

    if [[ -z "$target" || -z "$patch_name" || -n "$extra" ]]; then
        printf 'ERROR: malformed series.resolved entry at line %d: %s\n' \
            "$line_number" "$line" >&2
        exit 1
    fi

    case "$target" in
        closed-kernel)
            target_dir="$srcdir/$closed_source/kernel"
            ;;
        open-kernel)
            target_dir="$srcdir/$open_source/kernel-open"
            ;;
        open-root)
            target_dir="$srcdir/$open_source"
            ;;
        *)
            printf 'ERROR: unknown patch target at line %d: %s\n' \
                "$line_number" "$target" >&2
            exit 1
            ;;
    esac

    patch_file="$srcdir/$patch_name"

    if [[ ! -f "$patch_file" ]]; then
        printf 'ERROR: patch file not found: %s\n' "$patch_file" >&2
        exit 1
    fi

    if [[ ! -s "$patch_file" ]]; then
        printf 'ERROR: patch file is empty: %s\n' "$patch_file" >&2
        exit 1
    fi

    if [[ ! -d "$target_dir" ]]; then
        printf 'ERROR: patch target directory not found: %s\n' "$target_dir" >&2
        exit 1
    fi

    patch_number=$((patch_number + 1))
    printf '[%3d] %s -> %s\n' "$patch_number" "$patch_name" "$target"

    if ! patch --batch --forward --fuzz="$PATCH_FUZZ" -Np1 -i "$patch_file" -d "$target_dir"; then
        printf 'ERROR: failed to apply patch %s (series.resolved line %d)\n' \
            "$patch_name" "$line_number" >&2
        exit 1
    fi
done < "$series_file"

if (( patch_number == 0 )); then
    printf 'ERROR: no active patches found in %s\n' "$series_file" >&2
    exit 1
fi

printf 'Applied all %d patches from series.resolved.\n' "$patch_number"
