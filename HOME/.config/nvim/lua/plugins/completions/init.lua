local luasnip_ok, luasnip = pcall(require, "luasnip")
if not luasnip_ok then
  vim.notify("Failed to load luasnip: " .. tostring(luasnip), vim.log.levels.ERROR)
  return
end

luasnip.config.set_config({
  history = true,
  updateevents = "TextChanged,TextChangedI",
  enable_autosnippets = true,
})

local vscode_ok, vscode_loader = pcall(require, "luasnip.loaders.from_vscode")
if vscode_ok then
  vscode_loader.lazy_load()
else
  vim.notify("Failed to load luasnip vscode loader: " .. tostring(vscode_loader), vim.log.levels.WARN)
end

local blink_ok, blink = pcall(require, "blink.cmp")
if not blink_ok then
  vim.notify("Failed to load blink.cmp: " .. tostring(blink), vim.log.levels.ERROR)
  return
end

blink.setup({
  keymap = { preset = "default" },
  appearance = {
    nerd_font_variant = "mono",
  },
  snippets = {
    preset = "luasnip",
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  completion = {
    menu = {
      auto_show = true,
      border = "rounded",
      draw = {
        treesitter = { "lsp" },
      },
    },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
      window = {
        border = "rounded",
      },
    },
    ghost_text = {
      enabled = true,
    },
  },
  signature = {
    enabled = true,
    window = {
      border = "rounded",
    },
  },
  fuzzy = {
    implementation = "prefer_rust_with_warning",
  },
})

-- Native LSP integration with blink.cmp capabilities and bash-language-server
vim.lsp.config("*", {
  capabilities = blink.get_lsp_capabilities(),
  root_markers = { ".git" },
})

if vim.fn.executable("bash-language-server") == 1 then
  vim.lsp.config("bashls", {
    cmd = { "bash-language-server", "start" },
    filetypes = { "bash", "sh" },
    settings = {
      bashIde = {
        globPattern = "*@(.sh|.inc|.bash|.command)",
      },
    },
  })
  vim.lsp.enable("bashls")
  -- Attach to any bash/sh buffers opened before lazy-loaded completion.lua ran
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
      local ft = vim.bo[buf].filetype
      if ft == "bash" or ft == "sh" then
        vim.api.nvim_exec_autocmds("FileType", { buffer = buf, modeline = false })
      end
    end
  end
else
  vim.notify("bash-language-server not found in PATH", vim.log.levels.WARN)
end


local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node


local function load_completion_module(module_name)
  local ok, mod = pcall(require, module_name)
  if not ok then
    vim.notify("Failed to load " .. module_name .. ": " .. tostring(mod), vim.log.levels.ERROR)
    return nil
  end
  return mod
end

local gnu_mod = load_completion_module("plugins.completions.gnu_commands")
if not gnu_mod then
  return
end
local gnu_coreutils = gnu_mod.commands
local coreutil_flags = gnu_mod.flags

local extra_mod = load_completion_module("plugins.completions.extra_commands")
if not extra_mod then
  return
end
local extra_commands = extra_mod.commands
local extra_command_flags = extra_mod.flags

local shell_mod = load_completion_module("plugins.completions.shell_commands")
if not shell_mod then
  return
end
local shell_commands = shell_mod.commands
local shell_command_flags = shell_mod.flags

local function strip_command_prefix(trimmed)
  local s_line = trimmed
  s_line = s_line:gsub("^!%s*", "")
  s_line = s_line:gsub("^sudo%s+", ""):gsub("^env%s+", "")
  while s_line:match("^[%w_]+=%S+%s+") do
    s_line = s_line:gsub("^[%w_]+=%S+%s+", "")
  end
  return s_line
end

local function detect_bash_syntax_hints(line)
  local hints = {}

  -- Parameter expansion
  if line:match("%${[%w_]+:-") then table.insert(hints, "param:default-if-unset") end
  if line:match("%${[%w_]+:=") then table.insert(hints, "param:assign-if-unset") end
  if line:match("%${[%w_]+:%?") then table.insert(hints, "param:error-if-unset") end
  if line:match("%${[%w_]+:%+") then table.insert(hints, "param:alt-if-set") end
  if line:match("%${#[%w_]+}") then table.insert(hints, "param:length") end
  if line:match("%${[%w_]+:[^}]-:[^}]-}") or line:match("%${[%w_]+:%-?%d+}") then
    table.insert(hints, "param:substring")
  end
  if line:match("%${[%w_]+##") then table.insert(hints, "param:trim-prefix-long")
  elseif line:match("%${[%w_]+#") then table.insert(hints, "param:trim-prefix") end
  if line:match("%${[%w_]+%%%%") then table.insert(hints, "param:trim-suffix-long")
  elseif line:match("%${[%w_]+%%") then table.insert(hints, "param:trim-suffix") end
  if line:match("%${[%w_]+//") then table.insert(hints, "param:replace-all")
  elseif line:match("%${[%w_]+/") then table.insert(hints, "param:replace") end
  if line:match("%${[%w_]+%^") then table.insert(hints, "param:upper") end
  if line:match("%${[%w_]+,") then table.insert(hints, "param:lower") end
  if line:match("%${![%w_]+[@*]}") then table.insert(hints, "param:prefix-names")
  elseif line:match("%${![%w_]+}") then table.insert(hints, "param:indirect") end
  if line:match("%${[%w_]+@[QEPaAuU]}") then table.insert(hints, "param:transform") end

  -- Command, process & arithmetic substitution
  if line:match("%$%(%(") then table.insert(hints, "arith-expand")
  elseif line:match("%$%(") then table.insert(hints, "cmd-sub") end
  if line:match("`[^`]+`") then table.insert(hints, "backtick-sub") end
  if line:match("<%(") then table.insert(hints, "proc-sub-in") end
  if line:match(">%(") then table.insert(hints, "proc-sub-out") end

  -- Arrays & special params
  if line:match("declare%s+%-A%s+") then table.insert(hints, "assoc-array")
  elseif line:match("[%w_]+=%(") then table.insert(hints, "indexed-array") end
  if line:match("%$[@*#?$!_-]") or line:match("%${?%d+}?") then
    table.insert(hints, "special-param")
  end

  -- Quoting
  if line:match("%$'[^']*'") then table.insert(hints, "ansi-c-quote") end
  if line:match('%"[^"]*"') then table.insert(hints, "locale-quote") end
  if line:match("\\%s*$") then table.insert(hints, "line-continuation") end

  -- Globbing / brace expansion
  if line:match("%*%*") then table.insert(hints, "globstar") end
  if line:match("[?*%+@!]%([^)]+%)") then table.insert(hints, "extglob") end
  if line:match("{[%w_-]+,[%w_-]+") or line:match("{%-?%w+%.%.%-?%w+") then
    table.insert(hints, "brace-expand")
  end

  -- Redirections & pipelines
  if line:match("<<%-") then table.insert(hints, "heredoc-strip-tabs")
  elseif line:match("<<") then table.insert(hints, "heredoc")
  elseif line:match("<<<") then table.insert(hints, "herestring") end
  if line:match("&>>") or line:match("&>") then table.insert(hints, "redir-both")
  elseif line:match("%d*>>") then table.insert(hints, "redir-append")
  elseif line:match("%d*>|") then table.insert(hints, "redir-noclobber")
  elseif line:match("%d*>&%d+") or line:match("%d*<&%d+") then table.insert(hints, "fd-dup")
  elseif line:match("%d*>&%-") or line:match("%d*<&%-") then table.insert(hints, "fd-close") end
  if line:match("|&") then table.insert(hints, "pipe-both")
  elseif line:match("[^|]|[^|]") then table.insert(hints, "pipe") end
  if line:match("&&") then table.insert(hints, "and-list") end
  if line:match("||") then table.insert(hints, "or-list") end

  return hints
end

local test_flags = {
  -- Bestanden
  ["-e"]  = "exists",
  ["-f"]  = "regular file",
  ["-d"]  = "directory",
  ["-L"]  = "symlink",
  ["-h"]  = "symlink",
  ["-r"]  = "readable",
  ["-w"]  = "writable",
  ["-x"]  = "executable",
  ["-s"]  = "non-empty",
  -- Strings
  ["-z"]  = "empty string",
  ["-n"]  = "non-empty string",
  -- Numeriek
  ["-eq"] = "equal (=)",
  ["-ne"] = "not equal (!=)",
  ["-lt"] = "less than (<)",
  ["-le"] = "less or equal (<=)",
  ["-gt"] = "greater than (>)",
  ["-ge"] = "greater or equal (>=)",
  -- Logische combinaties (vooral in [ ... ] / test)
  ["-a"]  = "logical AND",
  ["-o"]  = "logical OR",
}

local test_operators = {
  ["=="] = "string/glob match",
  ["="]  = "string equal",
  ["!="] = "not equal",
  ["=~"] = "regex match",
  ["<"]  = "lexicographical less than",
  [">"]  = "lexicographical greater than",
}

local function detect_test_flags(trimmed)
  if not (trimmed:match("^%[%[") or trimmed:match("^%[") or trimmed:match("^test%s+")) then
    return {}
  end

  local found = {}
  local seen = {}

  local function add(key, label)
    if not seen[key] then
      seen[key] = true
      table.insert(found, key .. ": " .. label)
    end
  end

  -- Optionele negatie vóór de expressie
  if trimmed:match("^%[%[%s*!") or trimmed:match("^%[%s*!") or trimmed:match("^test%s+!") then
    add("!", "negated")
  end

  -- Vlaggen (-f, -z, -n, -eq, -a, -o, ...)
  for flag in trimmed:gmatch("%s(%-[%w]+)") do
    if test_flags[flag] then
      add(flag, test_flags[flag])
    end
  end

  -- Vergelijkingsoperators (volgorde: langere eerst zodat == en != niet als = of ! worden gelezen)
  local op_order = { "==", "!=", "=~", "<", ">", "=" }
  for _, op in ipairs(op_order) do
    local escaped = op:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%1")
    if trimmed:match("%s" .. escaped .. "%s") then
      add(op, test_operators[op])
    end
  end

  return found
end

local list_connectors = {
  ["&&"] = "en bij succes",
  ["||"] = "of bij fout",
  ["|&"] = "met stdout+stderr gepijpt naar",
  ["|"]  = "gepijpt naar",
  [";"]  = "gevolgd door",
}

local function split_chain(trimmed)
  local parts = {}
  local pos = 1
  local len = #trimmed

  while pos <= len do
    -- Zoek de eerstvolgende operator buiten quotes (eenvoudige scan)
    local best_idx, best_op
    local ops = { "&&", "||", "|&", "|", ";" }

    for _, op in ipairs(ops) do
      local escaped = op:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%1")
      local s_idx = trimmed:find(escaped, pos, false)
      if s_idx and (not best_idx or s_idx < best_idx) then
        -- Voorkom dat | wordt gematcht op het eerste teken van || of |&
        local next_char = trimmed:sub(s_idx + #op, s_idx + #op)
        local valid = true
        if op == "|" and (next_char == "|" or next_char == "&") then
          valid = false
        end
        if valid then
          best_idx = s_idx
          best_op = op
        end
      end
    end

    if not best_idx then
      table.insert(parts, { cmd = vim.trim(trimmed:sub(pos)) })
      break
    end

    table.insert(parts, {
      cmd = vim.trim(trimmed:sub(pos, best_idx - 1)),
      op = best_op,
    })
    pos = best_idx + #best_op
  end

  return parts
end

local function detect_flags(flag_map, cmd_part)
  if not flag_map or not cmd_part then
    return {}
  end

  local args = cmd_part:gsub("^[%w_%-%.:]+%s*", "", 1)
  local found = {}
  local seen = {}

  local function add(key, label)
    if not seen[key] then
      seen[key] = true
      table.insert(found, key .. ": " .. label)
    end
  end

  for tok in args:gmatch("%S+") do
    if tok == "--" then
      break
    elseif tok:sub(1, 2) == "--" then
      local name = tok:match("^%-%-([^=]+)")
      if name and flag_map[name] then
        add("--" .. name, flag_map[name])
      end
    elseif tok:sub(1, 1) == "-" and #tok > 1 then
      local body = tok:sub(2)
      local opt_name = body:match("^([^=]+)=")
      if opt_name and flag_map[opt_name] then
        add("-" .. opt_name, flag_map[opt_name])
      elseif #body > 1 and flag_map[body] then
        add("-" .. body, flag_map[body])
      else
        for idx = 1, #body do
          local ch = body:sub(idx, idx)
          if flag_map[ch] then
            add("-" .. ch, flag_map[ch])
          end
        end
      end
    elseif tok:sub(1, 1) == "+" and #tok > 1 then
      local body = tok:sub(2)
      if flag_map["+" .. body] then
        add("+" .. body, flag_map["+" .. body])
      else
        for idx = 1, #body do
          local ch = body:sub(idx, idx)
          if flag_map["+" .. ch] then
            add("+" .. ch, flag_map["+" .. ch])
          end
        end
      end
    end
  end

  return found
end

local function describe_command_with_flags(base_map, flags_map, cmd, cmd_part)
  local base = base_map[cmd]
  if not base then
    return nil
  end
  local flags = detect_flags(flags_map[cmd], cmd_part)
  if #flags > 0 then
    return base .. " (" .. table.concat(flags, ", ") .. ")"
  end
  return base
end

local function describe_coreutil(cmd, cmd_part)
  return describe_command_with_flags(gnu_coreutils, coreutil_flags, cmd, cmd_part)
end

local function describe_extra_command(cmd, cmd_part)
  return describe_command_with_flags(extra_commands, extra_command_flags, cmd, cmd_part)
end

local function describe_shell_command(cmd, cmd_part)
  return describe_command_with_flags(shell_commands, shell_command_flags, cmd, cmd_part)
end

local function describe_single_command(segment)
  local cmd_part = strip_command_prefix(segment)
  local cmd = cmd_part:match("^([%w_%-%.:]+)")

  if segment:match("^%[%[") or segment:match("^%[") or segment:match("^test%s+") then
    local flags = detect_test_flags(segment)
    if #flags > 0 then
      return "Test (" .. table.concat(flags, ", ") .. ")"
    end
    return "Test expression"
  elseif segment:match("^[%w_]+=") then
    return "Variable assignment"
  elseif cmd and gnu_coreutils[cmd] then
    return describe_coreutil(cmd, cmd_part)
  elseif cmd and extra_commands[cmd] then
    return describe_extra_command(cmd, cmd_part)
  elseif cmd and shell_commands[cmd] then
    return describe_shell_command(cmd, cmd_part)
  end

  return cmd or "command"
end

local function build_chain_description(trimmed)
  local chain = split_chain(trimmed)
  if #chain <= 1 then
    return nil
  end

  local out = {}
  for idx, entry in ipairs(chain) do
    local label = describe_single_command(entry.cmd)
    if idx == 1 then
      table.insert(out, label)
    end
    if entry.op and chain[idx + 1] then
      local next_label = describe_single_command(chain[idx + 1].cmd)
      local conn = list_connectors[entry.op] or entry.op
      table.insert(out, conn .. ": " .. next_label)
    end
  end

  return table.concat(out, " — ")
end

local function build_bash_comment_snippet()
  local line = vim.api.nvim_get_current_line()
  local indent = line:match("^%s*") or ""
  local trimmed = line:gsub("^%s*", "")
  local cmd_part = strip_command_prefix(trimmed)
  local cmd = cmd_part:match("^([%w_%-%.:]+)")

  local hints = detect_bash_syntax_hints(line)
  local suffix = #hints > 0 and (" [" .. table.concat(hints, ", ") .. "]") or ""

  local desc
  local chain_desc
  if trimmed:match("^function%s+") or trimmed:match("^[%w_]+%s*%(%)") then
    desc = "Function: describe parameters, behavior, and return status"
  elseif trimmed:match("^if%s+") or trimmed:match("^elif%s+") then
    desc = "Conditional branch: describe exit-status condition"
  elseif trimmed:match("^case%s+") then
    desc = "Case branch: describe matched patterns and fallthrough"
  elseif trimmed:match("^for%s+%(%(") then
    desc = "Arithmetic for-loop: describe init, condition, and step"
  elseif trimmed:match("^for%s+[%w_]+") then
    desc = "For-loop: describe iterated items"
  elseif trimmed:match("^while%s+") then
    desc = "While-loop: describe repeat condition"
  elseif trimmed:match("^until%s+") then
  desc = "Until-loop: describe stop condition"
elseif trimmed:match("^select%s+[%w_]+") then
  desc = "Select menu: describe interactive choices"
elseif trimmed:match("^%(%(") then
  desc = "Arithmetic command: describe evaluated expression"
elseif trimmed:match("^%(") then
  desc = "Subshell group: isolated execution context"
elseif trimmed:match("^{%s+") then
  desc = "Brace group: current-shell execution block"
else
  chain_desc = build_chain_description(trimmed)
  if chain_desc then
    desc = chain_desc
  elseif trimmed:match("^%[%[") or trimmed:match("^%[") or trimmed:match("^test%s+") then
    local flags = detect_test_flags(trimmed)
    if #flags > 0 then
      desc = "Test expression (" .. table.concat(flags, ", ") .. ")"
    else
      desc = "Test expression: describe file/string/integer check"
    end
  elseif trimmed:match("^[%w_]+=") then
    desc = "Variable assignment"
  elseif cmd and gnu_coreutils[cmd] then
    desc = describe_coreutil(cmd, cmd_part)
  elseif cmd and extra_commands[cmd] then
    desc = describe_extra_command(cmd, cmd_part)
  elseif cmd and shell_commands[cmd] then
    desc = describe_shell_command(cmd, cmd_part)
  else
    desc = "TODO"
  end
end

local nodes = {
  t(indent .. "# " .. desc .. suffix .. " "),
  i(1, ""),
}

return s({ trig = "smart_bash_comment", dscr = "Contextueel Bash-commentaar" }, nodes)
                end

                local function smart_bash_comment()
                  local row = vim.api.nvim_win_get_cursor(0)[1]
                  local snip = build_bash_comment_snippet()

                  vim.api.nvim_buf_set_lines(0, row - 1, row - 1, false, { "" })
                  vim.api.nvim_win_set_cursor(0, { row, 0 })
                  ls.snip_expand(snip)
                end

                vim.keymap.set("n", "<leader>ZZ", smart_bash_comment, { desc = "Genereer Bash commentaar (LuaSnip)" })
