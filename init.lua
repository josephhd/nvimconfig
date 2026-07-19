-- os.execute("chcp 65001") -- for windows to force terminal to use utf-8

vim.opt.termguicolors = true
vim.cmd.colorscheme("catppuccin")

vim.opt.number = true -- line numbers
vim.opt.relativenumber = true -- relative line numbers
vim.opt.cursorline = true -- highlight line numbers
vim.opt.wrap = false -- no line wrapping
vim.opt.scrolloff = 10 -- keep x lines above/below cursor
vim.opt.sidescrolloff = 10 -- keep x lines right/left cursor

vim.opt.tabstop = 4 -- tab width 
vim.opt.shiftwidth = 4 -- indent width
vim.opt.softtabstop = 4 -- soft tab stop not tabs on tab/backspace
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.smartindent = true -- auto smart indenting
vim.opt.autoindent = true -- copy indentation from current line

vim.opt.ignorecase = true -- case insensitive search
vim.opt.smartcase = true -- case sensitive if uppercase in string
vim.opt.hlsearch = true -- highlight search matches
vim.opt.incsearch = true -- show matches as you type

vim.opt.signcolumn = "yes" -- always show a sign column
vim.opt.colorcolumn = "120" -- show a column at 100 characters
vim.opt.showmatch = true -- highlights matching brackets
vim.opt.cmdheight = 1 -- comamnd line height
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion options
vim.opt.showmode = false -- no modeline (custom implemented)
vim.opt.pumheight = 10 -- popup menu height
vim.opt.pumblend = 10 -- popup menu transparency
vim.opt.winblend = 0  -- floating window transparency
vim.opt.conceallevel = 0 -- do not high markup
vim.opt.concealcursor = "" -- do not hide cursorline in markup
vim.opt.lazyredraw = false -- do not redraw during macros
vim.opt.synmaxcol = 1000 -- syntax highlight limit
vim.opt.fillchars = { eob = " " } -- hide "~" on empty lines

local undodir = vim.fn.expand("~/.vim/undodir")
if
    vim.fn.isdirectory(undodir) == 0 -- create undodir if nonexistent
then
    vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false -- do not create backup file
vim.opt.writebackup = false -- do not write to a backup file
vim.opt.swapfile = false -- do not create a swapfile
vim.opt.undofile = true -- do create an undo file
vim.opt.undodir = undodir -- set the undo directory
vim.opt.updatetime = 300 -- faster copmletion
vim.opt.timeoutlen = 500 -- timeout duration
vim.opt.autoread = true -- auto reload file changes if file changes outside vim
vim.opt.autowrite = false -- no auto save

vim.opt.hidden = true -- allow hidden buffers
vim.opt.errorbells = false -- no
vim.opt.backspace = "indent,eol,start" -- better backspace behavior
vim.opt.autochdir = false -- do not autochange directories
vim.opt.iskeyword:append("-") -- include - in words
vim.opt.path:append("**") -- include subdirs in search
vim.opt.selection = "inclusive" -- include last char in selection
vim.opt.mouse = "a" -- enable mouse support
vim.opt.clipboard:append("unnamedplus") -- used system clipboard
vim.opt.modifiable = true -- allow buffer modications
vim.opt.encoding = "utf-8" -- set encoding to be standard

-- TODO: 
-- vim.opt.guicursor = "" -- cursor blinking and settings

-- Folding: requires treesitter available at runtime; safe fallback if not available
vim.opt.foldmethod = "expr" -- use expression for folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- use treesitter for folding
vim.opt.foldlevel = 99 -- start with all folds open

-- splitting behavior
vim.opt.splitbelow = true -- horizontal splits go below
vim.opt.splitright = true -- vertical splits go right

vim.opt.wildmenu = true -- tab completion
vim.opt.wildmode = "longest:full,full" -- complete longest common match, full completion list, cycle through with Tab
vim.opt.diffopt:append("linematch:60") -- improve diff display
vim.opt.redrawtime = 10000 -- increase neovim redraw tolerance
vim.opt.maxmempattern = 20000 -- increase max memory

-- Status line

-- git branch function with caching and nerd font icon
-- NOTE: this will not work on windows
--[[
local cached_branch = ""
local last_check = 0
local function git_branch()
    local now = vim.loop.now()
    if now - last_check > 5000 then -- check every 5 seconds
        cached_branch = vim.fn.system("git branch --show-current 2>/dev/null | tr -d '\n'")
        last_check = now
    end
    if cached_branch ~= "" then
        return " \u{e725} " .. cached_branch .. " " -- nf-dev-git_branch
    end
    return ""
end
--]]

-- load icon to indicate file type
local function file_type()
    local ft = vim.bo.filetype
    local icons = {
        lua = "\u{e620} ",    -- nf-seti-lua
        python = "\u{e606} ", -- nf-seti-python
        plaintex = "\u{e69b} ",    -- nf-seti-tex
        tex = "\u{e69b} ",    -- nf-seti-tex
        markdown  = "\u{e609} ",    -- nf-seti-markdown
    }

    local def_icon = "\u{f15b} "

    if ft == "" then
        -- default icon
        return def_icon
    end

    return ((icons[ft] or def_icon) .. ft) 
end


-- format file size
local function file_size()
    local size = vim.fn.getfsize(vim.fn.expand("%"))

    if size < 0 then return "" end

    local size_str

    if size < 1024 then
        size_str = size .. "B"
    elseif size < 1024 * 1024 then 
        size_str = string.format("%.1fK", size/1024)
    else 
        size_str = string.format("%.1fM", size/1024/1024)
    end

    return "\u{f15b} " .. size_str .. " "
end

-- mode icons
local function mode_icon()
    local mode = vim.fn.mode()
    local modes = {
        n = " \u{f121}  NORMAL",
        i = " \u{f11c}  INSERT",
        v = " \u{f0168}  VISUAL",
        V = " \u{f0168}  V-LINE",
        ["\22"] = " \u{f0168}  V-BLOCK",
        c = " \u{f120}  COMMAND",
        s = " \u{f0c5}  SELECT",
        S = " \u{f0c5}  S-LINE",
        ["\19"] = " \u{f0c5}  S-BLOCK",
        r = " \u{f044}  REPLACE",
        R = " \u{f044}  REPLACE",
        ["!"] = " \u{f489}  SHELL",
        t = " \u{f120}  TERMINAL",
    }
    return modes[mode] or (" \u{f059} " .. mode)
end

_G.mode_icon = mode_icon
-- _G.git_branch = git_branch -- have to make a windows version
_G.file_type = file_type
_G.file_size = file_size


vim.cmd([[
    highlight StatusLineBold gui=bold cterm=bold
]])

local function setup_dynamic_statusline()
    vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
        callback = function()
            vim.opt_local.statusline = table.concat({
                " ",
                "%#StatusLine#",
                "%{v:lua.mode_icon()}",
                "%#StatusLine#",
                " \u{e0b1} %f %h%m%r", -- nf-pl-left_soft_divider
                -- "%{v:lua.git_branch()}", -- not working on windows
                " \u{e0b1} ", -- nf-pl-left_soft_divider
                "%{v:lua.file_type()}",
                " \u{e0b1} ", -- nf-pl-left_soft_divider
                "%{v:lua.file_size()}",
                "%=", -- right align everything after this
                " \u{f017} %l:%c  %P ", --nf-fa-clock_o for line/col
            })
        end,
    })
    vim.api.nvim_set_hl(0, "StatusLineBold", { bold = true })

    vim.api.nvim_create_autocmd( {"WinLeave", "BufLeave" }, {
        callback = function()
            vim.opt_local.statusline = "  %f %h%m%r \u{e0b1} %{v:lua.file_type()} %= %l:%c  %P "
        end,
    })
end

setup_dynamic_statusline()

-- Keymaps
vim.g.mapleader = " " -- space for leader
vim.g.maplocalleader = " " -- space for localleader

-- configure changing between windows
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })

-- window splitting with leader and resizing
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>" , { desc = "Split window horizontally" })

vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })
vim.keymap.set("n", "<C-Left>",  ":vertical resize -2<CR>", { desc = "Decrease window width" })

-- window switching when in terminal mode
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Move to left window (terminal mode)" })
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Move to bottom window (terminal mode)" })
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Move to right window (terminal mode)" })
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Move to top window (terminal mode)" })

-- alt line shifting like in VSCode
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- continous indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "indent right and reselect" })

-- better movement in wrapped text
-- if count != 0, then gj is returned, otherwise j
vim.keymap.set("n", "j", function()
    return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap aware)" })

vim.keymap.set("n", "k", function()
    return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap aware)" })

-- escaping search with esc
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights." })

-- auto functions

local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- yank visual feedback
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    callback = function()
        vim.hl.on_yank()
    end,
})

-- disable some things when the file type is not code
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    pattern = { "markdown", "text", "gitcommit", "plaintex", "tex" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.spell = true
        vim.opt.colorcolumn = "0"
    end,
})
-- ================================================================================================
-- LaTex Auto Compiling
-- ================================================================================================

local tex_stop_on_warning = false
local tex_stop_on_error   = true
local tex_stop_on_undefined = true

local on_exit = function(obj)
    -- open the log file and check for errors

    search = "undefined fatal stop error"
    text = string.lower(obj.stdout)

    error = false

    errorlist = '' 

    for line in string.gmatch(text, '([^\r\n]*)\r?\n?') do
        for w in string.gmatch(search, '%S+') do 
            if string.find(line, '[%s+]'..w..'[%s+%p]') then 
                errorlist = errorlist .. '\n' .. line
                break
            end
        end
    end

    if #errorlist > 0 then 
        print(errorlist)
    end
end


vim.api.nvim_create_autocmd("BufWritePost", {
    group = augroup,
    pattern = { "*.tex" },
    callback = function()
        -- local bdir = vim.fn.expand("./build")
        local bdir  = "./build"
        local fpath = vim.api.nvim_buf_get_name(0)
        -- local name  = vim.fn.fnamemodify(fpath, ":t:r")

        -- when saved, compile the file with name 'main', not the current buffer
        local name = 'main'

        if vim.fn.isdirectory(bdir) == 0 then 
            -- build directory if it doesn't exist
            vim.fn.mkdir(bdir, "p")
        end

        local pdflatexcmd = "pdflatex --output-directory=" .. bdir .. " " .. name 
        local bibtexcmd   = "bibtex " .. bdir .. "/" .. name


        vim.system(
            {
                'powershell', '-c', 'pdflatex', '--output-directory='..bdir, name, '>$null', ';',
                'powershell', '-c', 'bibtex', bdir..'/'..name, '>$null', ';',
                'powershell', '-c', 'pdflatex', '--output-directory='..bdir, name, '>$null', ';',
                'powershell', '-c', 'pdflatex', '--output-directory='..bdir, name,
            }, {text=true}, on_exit)
    end,
})

-- ================================================================================================
-- Floating Terminal Implementation 
-- ================================================================================================

vim.api.nvim_create_autocmd("TermClose", {
    group = augroup,
    callback = function()
        if vim.v.event.status == 0 then 
            vim.api.nvim_buf_delete(0, {})
        end
    end,
})

--[[
vim.api.nvim_create_autocmd("TermOpen", {
    group = augroup,
    callback = function()
        -- vim.opt_local.number = false
        -- vim.opt_local.relativenumber = false
        -- vim.opt_local.signcolumn = "no"
    end,
})
--]]

local terminal_state = { buf = nil, win = nil, is_open = false }

local function FloatingTerminal()
    if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
        vim.api.nvim_win_close(terminal_state.win, false)
        terminal_state.is_open = false
        return
    end

    if not terminal_state.buf or not vim.api.nvim_buf_is_valid(terminal_state.buf) then 
        terminal_state.buf = vim.api.nvim_create_buf(false, true)
        vim.bo[terminal_state.buf].bufhidden = "hide"
    end

    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.8)
    local row = math.floor((vim.o.lines - height)/2)
    local col = math.floor((vim.o.columns - width)/2)

    terminal_state.win = vim.api.nvim_open_win(terminal_state.buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
    })

    vim.wo[terminal_state.win].winblend = 0
    vim.wo[terminal_state.win].winhighlight = "Normal:FloatingTermNormal,FlatBoard:FloatingTermBorder"
    vim.api.nvim_set_hl(0, "FloatingTermNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "FloatingTermBoarder", { bg = "none"})
    
    local has_terminal = false
    local lines = vim.api.nvim_buf_get_lines(terminal_state.buf, 0, -1, false)

    for _, line in ipairs(lines) do
        if line ~= "" then 
            has_terminal = true
            break
        end
    end

    if not has_terminal then 
        -- vim.fn.termopen(os.getenv("SHELL"))

        -- on windows, the COMSPEC environment variable points to command prompt
        vim.fn.termopen(os.getenv("COMSPEC"))
        -- vim.fn.termopen(os.getenv("PSMODULEPATH"))
    end

    terminal_state.is_open = true
    vim.cmd("startinsert")

    vim.api.nvim_create_autocmd("BufLeave", {
        buffer = terminal_state.buf,
        callback = function()
            if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then 
                vim.api.nvim_win_close(terminal_state.win, false)
                terminal_state.is_open = false
            end
        end,
        once = true,
    })
end

vim.keymap.set("n", "<leader>t", FloatingTerminal, { noremap = true, silent = true, desc = "toggle floating terminal" })
vim.keymap.set("t", "<Esc>", function()
    if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then 
        vim.api.nvim_win_close(terminal_state.win, faflse)
        terminal_state.is_open = ffalse
    end
end, {noremap = true, silent = true, desc = "Close floating terminal" })

-- plugins
vim.pack.add({
    "https://github.com/nvim-tree/nvim-tree.lua",


    -- LSP
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim", 

    -- Autocomplete and Suggestions
    {
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
    },
})

-- want to try oil.nvim instead of nvim-tree: https://github.com/stevearc/oil.nvim
-- better file management support, can rename, move delete files like it's a buffer

-- need LSP support
-- mason is basically a graphical package manager, it's a convienence for installing things like LSPs

local function packadd(name)
    vim.cmd("packadd " .. name)
end

-- Navigation
packadd("nvim-tree.lua")

-- LSP
packadd("nvim-lspconfig")
-- some default lsps that are useful
--
vim.lsp.config("ty", {}) -- fast python LSP
vim.lsp.config("texlab", {}) -- LaTex 
vim.lsp.config("luau-lsp", {}) -- Lua 

packadd("mason.nvim")
require("mason").setup()

-- Autocomplete and Suggestions
packadd("blink.cmp")
require("blink.cmp").setup(
    {
        keymap = {
            preset = "none",
            ["<CR>"] = { "accept", "fallback"},
            ["<Tab>"] = { "select_next", "fallback"},
            ["<S-Tab>"] = { "select_prev", "fallback"},
        },
        completion = {
            documentation = { auto_show = true },
            menu = { auto_show = true },
            trigger = { 
                show_on_keyword = true,
                show_on_trigger_character = true,
                show_on_blocked_trigger_characters = { ' ', '\n', '\t' },
            },
        },
        fuzzy = {
            implementation = "prefer_rust",
            prebuilt_binaries = { download = true },
        },
    }
)

vim.lsp.config["*"] = {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
}

-- plugin configs
require("nvim-tree").setup({
    sort = {
        sorter = "case_sensitive",
    },
    view = {
        width = 30,
    },
    renderer = {
        group_empty = true,
    },
    filters = {
        dotfiles = false,
    },
})


vim.keymap.set("n", "<leader>e", function()
    require("nvim-tree.api").tree.toggle()
end, { desc = "toggle NvimTree" })

