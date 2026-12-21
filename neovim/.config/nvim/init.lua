-- Options

vim.o.number = true
vim.o.swapfile = false
vim.o.wrap = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.signcolumn = "yes"



-- Plugin installation

local gh = function(x) return "https://github.com/" .. x end

vim.pack.add({
	-- Aesthetics
	{src=gh("folke/tokyonight.nvim")},
	{src=gh("nvim-lualine/lualine.nvim")},
	{src=gh("nvim-tree/nvim-web-devicons")},
	-- LSP
	{src=gh("neovim/nvim-lspconfig")},
	{src=gh("mason-org/mason.nvim")},
	{src=gh("mason-org/mason-lspconfig.nvim")},
	-- Tools
	{src=gh("ibhagwan/fzf-lua")},
	-- Completions
	{src=gh("hrsh7th/nvim-cmp")},
	{src=gh("hrsh7th/cmp-nvim-lsp")},
	{src=gh("hrsh7th/cmp-buffer")},
	{src=gh("hrsh7th/cmp-path")},
	{src=gh("hrsh7th/cmp-cmdline")},
})


-- Plugin setup

require("tokyonight").setup({
  style = "night",
	transparent = true,
	styles = {
    sidebars = "transparent",
    floats = "transparent",
	}
})

vim.cmd[[colorscheme tokyonight]]

require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { "lua_ls", "basedpyright" },
}

require("lualine").setup()
require("fzf-lua").setup()

 local cmp = require'cmp'

  cmp.setup({
    snippet = {
      -- REQUIRED - you must specify a snippet engine
      expand = function(args)
        vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)
      end,
    },
    window = {
      completion = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-p>'] = cmp.mapping.scroll_docs(-4),
      ['<C-n>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
    }, {
      { name = 'buffer' },
    })
  })

-- Keybinds
vim.g.mapleader = " "
vim.keymap.set('n','<leader>ff', function() FzfLua.files() end)
vim.keymap.set('n','<leader>fg', function() FzfLua.live_grep_native() end)
