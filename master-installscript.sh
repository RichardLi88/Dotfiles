#!/bin/bash

set -euo pipefail

SCRIPTS_DIR="$HOME/extra/installscripts"
DRY_RUN=false

# -----------------------
# Check for --dry-run argument
# -----------------------
if [[ "${1:-}" == "--dry-run" ]]; then
	DRY_RUN=true
	echo "Running in dry-run mode. No scripts will be executed."
fi

# -----------------------
# Check if directory exists
# -----------------------
if [ ! -d "$SCRIPTS_DIR" ]; then
	echo "Directory $SCRIPTS_DIR does not exist!"
	exit 1
fi

# -----------------------
# Find all .sh scripts
# -----------------------
scripts=$(find "$SCRIPTS_DIR" -maxdepth 1 -type f -name "*.sh" | sort)

if [ -z "$scripts" ]; then
	echo "No .sh scripts found in $SCRIPTS_DIR"
	exit 0
fi

# -----------------------
# Execute or dry-run
# -----------------------
for script in $scripts; do
	echo "Found script: $script"

	if [ "$DRY_RUN" = true ]; then
		echo "[Dry-run] Would execute: bash \"$script\""
	else
		# Ensure script is executable
		if [ ! -x "$script" ]; then
			chmod +x "$script"
		fi

		echo "Executing $script ..."
		bash "$script"
		echo "$script finished successfully!"
	fi
done

echo "----------------------------"
echo "All scripts processed!"
if [ "$DRY_RUN" = true ]; then
	echo "(Dry-run: no scripts were actually executed)"
fi
echo "----------------------------"
