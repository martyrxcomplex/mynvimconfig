-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

local vim = vim
local Plug = vim.fn["plug#"]

vim.call("plug#begin")

-- Shorthand notation for GitHub; translates to https://github.com/junegunn/seoul256.vim.git
Plug("junegunn/seoul256.vim")

-- Any valid git URL is allowed
Plug("https://github.com/junegunn/vim-easy-align.git")

-- Using a tagged release; wildcard allowed (requires git 1.9.2 or above)
Plug("fatih/vim-go", { ["tag"] = "*" })

-- Using a non-default branch
Plug("neoclide/coc.nvim", { ["branch"] = "release" })

-- Use 'dir' option to install plugin in a non-default directory
Plug("junegunn/fzf", { ["dir"] = "~/.fzf" })

-- Post-update hook: run a shell command after installing or updating the plugin
Plug("junegunn/fzf", { ["dir"] = "~/.fzf", ["do"] = "./install --all" })

-- Post-update hook can be a lambda expression
Plug("junegunn/fzf", {
    ["do"] = function()
    vim.fn["fzf#install"]()
    end,
})

-- If the vim plugin is in a subdirectory, use 'rtp' option to specify its path
Plug("nsf/gocode", { ["rtp"] = "vim" })

-- On-demand loading: loaded when the specified command is executed
Plug("preservim/nerdtree", { ["on"] = "NERDTreeToggle" })

-- On-demand loading: loaded when a file with a specific file type is opened
Plug("tpope/vim-fireplace", { ["for"] = "clojure" })

-- Unmanaged plugin (manually installed and updated)
Plug("~/my-prototype-plugin")

Plug("leo-alvarenga/homecoming.nvim")

Plug("nvim-tree/nvim-web-devicons")

Plug("coffebar/transfer.nvim")

Plug("rktjmp/lush.nvim")

Plug("anAcc22/sakura.nvim")

Plug("ryanoasis/vim-devicons")

Plug("alex-popov-tech/store.nvim")

Plug("OXY2DEV/markview.nvim")

Plug("nvim-treesitter/nvim-treesitter")

Plug 'luukvbaal/nnn.nvim'

vim.call("plug#end")

require("nnn").setup()

-- Color schemes should be loaded after plug#end().
-- We prepend it with 'silent!' to ignore errors when it's not yet installed.

vim.opt.background = "light" -- or "light"
vim.cmd("colorscheme sakura")

--vim.cmd.colorscheme("sakura")

require("homecoming-nvim").setup({

    auto_start = true,

    header_centered = true,
    header_hl_group = "Title",
    header_mb = 2,
    header = {
        [[  ▄ ▄▄▄ .  ·      ▌ ▐·▪▀   ▄ ·.]],
        [[ •█▌▐█▀▄▀▀· ▪ •  ▪█·█▌██ ·██ ▐███▪]],
        [[ ▐█▐▐▌▐▀▀▪▄ ▄█▀▄ ▐█▐█•▐█·▐█ ▌▐▌▐█·]],
        [[ ██▐█▌▐█▄▄▌▐█▌.▐▌ ███ ▐█▌██ ██▌▐█▌]],
        [[ ▀▀ █▪ ▀▀▀· ▀█▄▀▪. ▀. ▀▀▀▀▀  █▪▀▀▀]],
    },

    item_gap = 0,
    item_hl_group = "Comment",
    item_selected_hl_group = "Normal",
    item_indent = 2,
    item_prefix_char = "",

    section_anchor = "self",
    section_gap = 1,
    section_hl_group = "Delimiter",
    sections = {
        {
            title = "Actions",
            items = {
                {
                    label = "New file",
                    action = function()
                    vim.cmd("enew")
                    end,
                },
                {
                    label = "Explore",
                    action = function()
                    vim.cmd("NnnExplorer")
                    end,
                },

                {
                    label = "Quit",
                    action = function()
                    vim.cmd("qa")
                    end,
                },
            },
        },
        {
            title = "Resources",
            items = {
                {
                    label = "Open config",
                    action = function()
                    vim.cmd("edit " .. vim.fn.stdpath("config") .. "/init.lua")
                    end,
                },
                {
                    label = "Vim-plug",
                    action = function()
                    vim.cmd("PlugInstall")
                    end,
                },
                {
                    label = "Lazyvim",
                    action = function()
                    vim.cmd("Lazy")
                    end,
                },
            },
        },
    },

    footer_anchor = "self",
    footer_hl_group = "ErrorMsg",
    footer_mt = 2,
    footer_mb = 0,
    footer = function()
    return {
        "Do something before you die",
        "Neovim version: " .. vim.version().major .. "." .. vim.version().minor .. "." .. vim.version().patch,
    }
    end,
})
