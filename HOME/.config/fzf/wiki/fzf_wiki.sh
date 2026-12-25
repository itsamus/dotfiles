#!/usr/bin/env -S bash

nvim -c 'lua require("plugins.vimwiki")' -c 'packadd vimwiki' -c 'VimwikiIndex'
