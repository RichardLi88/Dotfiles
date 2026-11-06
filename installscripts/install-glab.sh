#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

install_packages glab
stow_config glab
