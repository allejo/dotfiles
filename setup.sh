#!/bin/bash

tmp="$(mktemp -d)"
git clone --depth 1 https://github.com/yadm-dev/yadm.git "$tmp/yadm"
"$tmp/yadm/yadm" clone --bootstrap https://github.com/allejo/dotfiles.git
rm -rf "$tmp"
