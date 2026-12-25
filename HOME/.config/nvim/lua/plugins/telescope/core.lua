local telescope = require("telescope")
telescope.load_extension("fzy_native")
telescope.load_extension("file_browser")

local fb_actions = telescope.extensions.file_browser.actions

telescope.setup({
  defaults = {
    mappings = {
      i = {
        ["<C-h>"] = "which_key",
      },
    },
  },
  pickers = {},
  extensions = {
    fzy_native = {
      override_generic_sorter = false,
      override_file_sorter = true,
    },
    file_browser = {
      cwd_to_path = false,
      grouped = false,
      files = true,
      add_dirs = true,
      depth = 1,
      auto_depth = false,
      select_buffer = false,
      hidden = { file_browser = false, folder_browser = false },
      respect_gitignore = vim.fn.executable("fd") == 1,
      no_ignore = false,
      follow_symlinks = false,
      hide_parent_dir = false,
      collapse_dirs = false,
      prompt_path = false,
      quiet = false,
      dir_icon = "",
      dir_icon_hl = "Default",
      display_stat = { date = true, size = true, mode = true },
      hijack_netrw = false,
      use_fd = true,
      git_status = true,
      mappings = {
        ["i"] = {
          ["<A-c>"] = fb_actions.create,
          ["<S-CR>"] = fb_actions.create_from_prompt,
          ["<A-r>"] = fb_actions.rename,
          ["<A-m>"] = fb_actions.move,
          ["<A-y>"] = fb_actions.copy,
          ["<A-d>"] = fb_actions.remove,
          ["<C-o>"] = fb_actions.open,
          ["<C-g>"] = fb_actions.goto_parent_dir,
          ["<C-e>"] = fb_actions.goto_home_dir,
          ["<C-w>"] = fb_actions.goto_cwd,
          ["<C-t>"] = fb_actions.change_cwd,
          ["<C-f>"] = fb_actions.toggle_browser,
          ["<C-h>"] = fb_actions.toggle_hidden,
          ["<C-s>"] = fb_actions.toggle_all,
          ["<bs>"] = fb_actions.backspace,
        },
        ["n"] = {
          ["c"] = fb_actions.create,
          ["r"] = fb_actions.rename,
          ["m"] = fb_actions.move,
          ["y"] = fb_actions.copy,
          ["d"] = fb_actions.remove,
          ["o"] = fb_actions.open,
          ["g"] = fb_actions.goto_parent_dir,
          ["e"] = fb_actions.goto_home_dir,
          ["w"] = fb_actions.goto_cwd,
          ["t"] = fb_actions.change_cwd,
          ["f"] = fb_actions.toggle_browser,
          ["h"] = fb_actions.toggle_hidden,
          ["s"] = fb_actions.toggle_all,
        },
      },
    },
  },
})

-- require("telescope").setup({
--     defaults = {
--         -- Default configuration for telescope goes here:
--         -- config_key = value,
--         mappings = {
--             i = {
--                 -- map actions.which_key to <C-h> (default: <C-/>)
--                 -- actions.which_key shows the mappings for your picker,
--                 -- e.g. git_{create, delete, ...}_branch for the git_branches picker
--                 ["<C-h>"] = "which_key",
--             },
--         },
--     },
--     pickers = {
--         -- Default configuration for builtin pickers goes here:
--         -- picker_name = {
--             --   picker_config_key = value,
--             --   ...
--             -- }
--             -- Now the picker_config_key will be applied every time you call this
--             -- builtin picker
--         },
--         extensions = {
--             fzy_native = {
--                 override_generic_sorter = false,
--                 override_file_sorter = true,
--             },
--
--             -- Your extension configuration goes here:
--             -- extension_name = {
--                 --   extension_config_key = value,
--                 -- }
--                 -- please take a look at the readme of the extension you want to configure
--                 file_browser = {
--                     path = vim.loop.cwd(),
--                     cwd = vim.loop.cwd(),
--                     cwd_to_path = false,
--                     grouped = false,
--                     files = true,
--                     add_dirs = true,
--                     depth = 1,
--                     auto_depth = false,
--                     select_buffer = false,
--                     hidden = { file_browser = false, folder_browser = false },
--                     respect_gitignore = vim.fn.executable "fd" == 1,
--                     no_ignore = false,
--                     follow_symlinks = false,
--                     browse_files = require("telescope._extensions.file_browser.finders").browse_files,
--                     browse_folders = require("telescope._extensions.file_browser.finders").browse_folders,
--                     hide_parent_dir = false,
--                     collapse_dirs = false,
--                     prompt_path = false,
--                     quiet = false,
--                     dir_icon = "",
--                     dir_icon_hl = "Default",
--                     display_stat = { date = true, size = true, mode = true },
--                     hijack_netrw = false,
--                     use_fd = true,
--                     git_status = true,
--                     mappings = {
--                         ["i"] = {
--                             ["<A-c>"] = fb_actions.create,
--                             ["<S-CR>"] = fb_actions.create_from_prompt,
--                             ["<A-r>"] = fb_actions.rename,
--                             ["<A-m>"] = fb_actions.move,
--                             ["<A-y>"] = fb_actions.copy,
--                             ["<A-d>"] = fb_actions.remove,
--                             ["<C-o>"] = fb_actions.open,
--                             ["<C-g>"] = fb_actions.goto_parent_dir,
--                             ["<C-e>"] = fb_actions.goto_home_dir,
--                             ["<C-w>"] = fb_actions.goto_cwd,
--                             ["<C-t>"] = fb_actions.change_cwd,
--                             ["<C-f>"] = fb_actions.toggle_browser,
--                             ["<C-h>"] = fb_actions.toggle_hidden,
--                             ["<C-s>"] = fb_actions.toggle_all,
--                             ["<bs>"] = fb_actions.backspace,
--                         },
--                         ["n"] = {
--                             ["c"] = fb_actions.create,
--                             ["r"] = fb_actions.rename,
--                             ["m"] = fb_actions.move,
--                             ["y"] = fb_actions.copy,
--                             ["d"] = fb_actions.remove,
--                             ["o"] = fb_actions.open,
--                             ["g"] = fb_actions.goto_parent_dir,
--                             ["e"] = fb_actions.goto_home_dir,
--                             ["w"] = fb_actions.goto_cwd,
--                             ["t"] = fb_actions.change_cwd,
--                             ["f"] = fb_actions.toggle_browser,
--                             ["h"] = fb_actions.toggle_hidden,
--                             ["s"] = fb_actions.toggle_all,
--                         },
--                     },
--                 },
--             },
--         },
--     })
--     require("telescope").load_extension("fzy_native")
--     require("telescope").load_extension("file_browser")
--
