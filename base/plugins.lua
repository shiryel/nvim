local fn = vim.fn

local function nnoremap(bind, command, desc)
  return vim.keymap.set("n", bind, command, { noremap = true, silent = true, desc = desc })
end

-- Fzf-lua --
local fzf = require('fzf-lua')
fzf.setup({
  color_icons = true,
  file_icons = true,
})
nnoremap("<leader>ob", fzf.buffers, "open buffers")
nnoremap("<leader>f", fzf.files, "find or fd on a path")
nnoremap("<leader>of", fzf.oldfiles, "opened files history")
nnoremap("<leader>ot", fzf.tabs, "open tabs")
--nnoremap("<leader>st", fzf.tags, "search project tags")
nnoremap("<leader>a", fzf.grep_project, "search all project lines with Rg")
nnoremap("<leader>A", fzf.search_history, "search history")
nnoremap("<leader>s", fzf.live_grep, "live grep current project")
nnoremap("<leader>S", fzf.live_grep_resume, "live grep continue last search")
nnoremap("<leader>q", fzf.quickfix, "quickfix list")
nnoremap("<leader>Q", fzf.quickfix_stack, "quickfix stack")
nnoremap("<leader>l", fzf.loclist, "location list")
nnoremap("<leader>L", fzf.loclist_stack, "location stack")
nnoremap("<leader>oo", fzf.jumps, "jumps")
nnoremap("<leader>\"", fzf.registers, "registers")
nnoremap("<leader>k", fzf.keymaps, "keymaps")
nnoremap("<leader>gc", fzf.changes, "changes")
nnoremap("<leader>:", fzf.command_history, "commands history")
nnoremap("<leader>/", fzf.search_history, "search history")
nnoremap("<leader>'", fzf.marks, "marks")
-- git
-- commits: checkout <cr> | reset mixed <C-r>m | reset soft <C-r>s | reset hard <C-r>h
nnoremap("<leader>ga", fzf.git_commits, "git commit log (project)")
-- buffer commits: checkout <cr>
nnoremap("<leader>gb", fzf.git_bcommits, "git commit log (buffer)")
-- branches: checkout <cr> | track <C-t> | rebase <C-r> | create <C-a> | switch <C-s> | delete <C-d> | merge <C-y>
nnoremap("<leader>gt", fzf.git_branches, "git branches")
nnoremap("<leader>gs", fzf.git_status, "git status")
nnoremap("<leader>gS", fzf.git_stash, "git stash")

-- nvim-treesitter
-- match every filetype and let vim.treesitter resolve the parser
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(ev)
    -- some files are too big for treesitter to work...
    -- (the "bigfile" filetype misses files detected by exact name, like Cargo.lock)
    if vim.fn.getfsize(vim.api.nvim_buf_get_name(ev.buf)) > 3 * 1024 * 1024 then
      return
    end

    if not pcall(vim.treesitter.start, ev.buf) then
      return
    end

    local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
    -- without an indents query nvim-treesitter only keeps the previous indent,
    -- so leave the filetype's own indent script in place
    if lang and vim.treesitter.query.get(lang, "indents") then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end

    for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
      vim.wo[win][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      vim.wo[win][0].foldmethod = 'expr'
    end
  end
})

--require("shade").setup()

require("lightbulb").setup()

-- ranger
local ranger = require("ranger")
ranger.setup({
  enable_cmds = false,
  replace_netrw = true,
  keybinds = {
    ["ov"] = ranger.OPEN_MODE.vsplit,
    ["oh"] = ranger.OPEN_MODE.split,
    ["ot"] = ranger.OPEN_MODE.tabedit,
    ["or"] = ranger.OPEN_MODE.rifle,
  },
  ui = {
    border = "rounded",
    height = 0.9,
    width = 0.9,
  }
})
nnoremap("<leader>e", function() ranger.open(true) end, "ranger: open")
