" TODO: unreviewed AI code, do not load

" Expose the Lua toggle function as a Vim command
command! ToggleColumnZones lua ToggleColumnZones()

" Optional keybinding
nnoremap <leader>cc :ToggleColumnZones<CR>

" Reapply after colorscheme changes
autocmd ColorScheme * if luaeval("_G.column_zones_enabled") | ToggleColumnZones | ToggleColumnZones | endif
