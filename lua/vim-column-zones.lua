-- TODO: Unreviewed AI code, do not load
-- TODO: package for github
-- TODO: package and import to firmament/modules/apps/vim.nix
-- TODO: documentation; syntax comments and README.md

-- Column zone toggle state
if _G.column_zones_enabled == nil then
  _G.column_zones_enabled = false
  _G.column_zones_ids = {}
end

function ToggleColumnZones()
  if _G.column_zones_enabled then
    -- Turn OFF
    for _, id in ipairs(_G.column_zones_ids) do
      vim.fn.matchdelete(id)
    end
    _G.column_zones_ids = {}
    _G.column_zones_enabled = false
    print("Column zones disabled")
  else
    -- Turn ON
    -- TODO: refactor the variables to Lua, check color values and Xterm/Hex concordance:
    -- https://www.ditig.com/256-colors-cheat-sheet
    vim.cmd("highlight ZoneGrey guibg=#3a3b35 ctermbg=237")
    vim.cmd("highlight ZoneRed  guibg=#503030 ctermbg=52")

    -- TODO: migrate regex to Lua?
    -- >> use regex pattern for a range
    -- but build with values from a Lua expression
    -- so we can modularize at the plugin level
    -- and we stay portable to different vim versions
    local grey_id = vim.fn.matchadd("ZoneGrey", "\\%81v.\\{,40}")
    local red_id  = vim.fn.matchadd("ZoneRed",  "\\%121v.*")

    _G.column_zones_ids = { grey_id, red_id }
    _G.column_zones_enabled = true
    print("Column zones enabled")
  end
end

