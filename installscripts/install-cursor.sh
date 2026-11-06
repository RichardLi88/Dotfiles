#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

run paru -S --needed --noconfirm cursor-ide-bin
stow_config cursor
