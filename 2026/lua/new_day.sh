#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^[1-9][0-9]?$ ]]; then
    echo "Usage: $0 <day (1-25)>" >&2
    exit 1
fi

day=$1
if (( day > 25 )); then
    echo "Day must be between 1 and 25." >&2
    exit 1
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
template="$script_dir/template.lua"
destination="$script_dir/days/day${day}.lua"

if [[ ! -f "$template" ]]; then
    echo "Template not found: $template" >&2
    exit 1
fi

mkdir -p -- "$script_dir/days"

# Noclobber prevents accidentally replacing an existing solution.
if ! (set -o noclobber; sed "s/Day X/Day $day/g" "$template" > "$destination"); then
    echo "Could not create $destination (it may already exist)." >&2
    exit 1
fi

echo "Created $destination"
