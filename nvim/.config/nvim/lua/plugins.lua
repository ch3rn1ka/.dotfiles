vim.pack.add({
    { src = 'https://github.com/ellisonleao/gruvbox.nvim.git' },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons.git' },
    { src = 'https://github.com/stevearc/oil.nvim.git' },
    { src = 'https://github.com/ibhagwan/fzf-lua.git' },
    { src = 'https://github.com/folke/which-key.nvim.git' },
    { src = 'https://github.com/NMAC427/guess-indent.nvim.git' }
})

require("oil").setup({
    columns = {
        { "permissions", highlight = "Comment" },
        { "owner", highlight = "Special" },
        { "group", highlight = "Special" },
        { "size", highlight = "Number" },
        { "mtime", format = "%b %d %H:%M", highlight = "Comment" },
        "icon",
    },

    view_options = {
        show_hidden = false,
        is_hidden_file = function(name, bufnr)
            return name == ".." or vim.endswith(name, "~")
        end,
    }
})

require('fzf-lua').setup({
    files = {
        fd_opts = [[--hidden --type f --exclude '.git']],
        follow = true
    },
    fzf_colors = {
        ['pointer'] = '#b16286'
    }
})

require('which-key').setup({
    delay = 1000 
})

require('guess-indent').setup()

vim.cmd('colorscheme gruvbox')
