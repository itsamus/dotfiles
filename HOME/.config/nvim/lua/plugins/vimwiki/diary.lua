-- ──────────────────────────────╮
-- lua/plugins/vimwiki/diary.lua │
-- ──────────────────────────────┴──────────────────────────────────────────────
-- Table of Contents

if vim.g.vimwiki_list and vim.g.vimwiki_list[1] then
  local list = vim.deepcopy(vim.g.vimwiki_list)
  local wiki = list[1]

  wiki.diary_rel_path = "5_JOURNAL"
  wiki.diary_index = "index"
  wiki.auto_diary_index = 1
  wiki.diary_header = "Daily Log"
  wiki.diary_sort = "desc"
  wiki.diary_caption_level = 6
  wiki.diary_frequency = "daily"
  wiki.diary_start_week_day = "monday"

  list[1] = wiki
  vim.g.vimwiki_list = list
end

return { name = "diary" }





-- -- lua/plugins/vimwiki/diary.lua
-- vim.g.vimwiki_diary_rel_path = "Journal"
-- if vim.g.vimwiki_list and vim.g.vimwiki_list[1] then
--     vim.g.vimwiki_list[1].diary_rel_path = "Journal"
--     vim.g.vimwiki_list[1].diary_index = "index"
--     vim.g.vimwiki_list[1].auto_diary_index = 1
--     vim.g.vimwiki_list[1].diary_header = "Daily Log"
--     vim.g.vimwiki_list[1].diary_sort = "desc"
--     vim.g.vimwiki_list[1].diary_caption_level = 6
--     vim.g.vimwiki_list[1].diary_frequency = "daily"
--     vim.g.vimwiki_list[1].diary_start_week_day = "monday"
-- end
--
-- return { name = "diary" }
