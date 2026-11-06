#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

install_packages ruff
stow_config ruff
