#!/usr/bin/env bash
set -uo pipefail # no -e: a failing extension must not stop the loop

if [ -z "${CODE_CLI:-}" ]; then
	if command -v code >/dev/null 2>&1; then
		CODE_CLI='code'
	elif command -v codium >/dev/null 2>&1; then
		CODE_CLI='codium'
	else
		printf 'error: No vscode cli found, please define CODE_CLI\n' >&2
		exit 1
	fi
fi

EXT_FILES="${1:-}"

if [ -z "$EXT_FILES" ] || [ ! -f "$EXT_FILES" ]; then
	printf "You must provide a dependencies file for extensions\n" >&2
	exit 1
fi

echo "You may delete 'extensions.json' file to avoid some conflicts"

failed=()

while IFS= read -r ext; do
	[ -z "$ext" ] && continue
	if ! "$CODE_CLI" --force --install-extension "$ext"; then
		failed+=("$ext")
	fi
done < "$EXT_FILES"

if [ "${#failed[@]}" -gt 0 ]; then
	printf '\nFailed to install: %s\n' "${failed[*]}" >&2
	exit 1
fi
