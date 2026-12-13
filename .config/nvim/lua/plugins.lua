return {
  -- LSP
  { "mason-org/mason.nvim",            opts = {} },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
  },
  "onsails/lspkind-nvim",
  -- Linters
  "dense-analysis/ale",
  -- File explorer
  "nvim-tree/nvim-tree.lua",
  -- Treesitter
  { "nvim-treesitter/nvim-treesitter", lazy = false,                                    build = ":TSUpdate" },
  -- Bufferline
  { "akinsho/bufferline.nvim",         version = "*",                                   dependencies = "nvim-tree/nvim-web-devicons" },
  -- Statusline
  { "nvim-lualine/lualine.nvim",       dependencies = { "nvim-tree/nvim-web-devicons" } },
  -- Colorscheme
  "luisiacc/gruvbox-baby",
  { "ibhagwan/fzf-lua",             dependencies = { "nvim-tree/nvim-web-devicons" }, opts = {} },
  -- Highlighting
  "luochen1990/rainbow",
  "mtdl9/vim-log-highlighting",
  "m-demare/hlargs.nvim",
  -- Markdown
  "gabrielelana/vim-markdown",
  "rhysd/vim-gfm-syntax",
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
  },
  { "iamcco/markdown-preview.nvim", build = "cd app && yarn install" },
  -- Misc
  "lambdalisue/suda.vim",
  { "preservim/nerdcommenter", init = function() vim.g.NERDCreateDefaultMappings = 0 end },
  --"ervandew/supertab",
  -- Style
  "NvChad/nvim-colorizer.lua",
  -- Snippets
  "SirVer/ultisnips",
  -- Completion
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
  "hrsh7th/cmp-calc",
  "hrsh7th/cmp-cmdline",
  "hrsh7th/nvim-cmp",
  "quangnguyen30192/cmp-nvim-ultisnips",
  "uga-rosa/cmp-dictionary",
  -- Git
  "lewis6991/gitsigns.nvim",
  -- Latex
  {
    "lervag/vimtex",
    lazy = false, -- we don"t want to lazy load VimTeX
    -- tag = "v2.15", -- uncomment to pin to a specific release
    init = function()
      -- VimTeX configuration goes here, e.g.
      vim.g.vimtex_view_method = "zathura"
    end
  },
  "tpope/vim-repeat",
  -- opencode
  {
    "NickvanDyke/opencode.nvim",
    dependencies = {
      -- Recommended for `ask()` and `select()`.
      -- Required for `snacks` provider.
      ---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
      { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
    },
    config = function()
      ---@type opencode.Opts
      vim.g.opencode_opts = {
        -- Your configuration, if any — see `lua/opencode/config.lua`, or "goto definition".
      }

      -- Required for `opts.events.reload`.
      vim.o.autoread = true

      -- Recommended/example keymaps.
      vim.keymap.set({ "n", "x" }, "<C-a>", function() require("opencode").ask("@this: ", { submit = true }) end,
        { desc = "Ask opencode" })
      vim.keymap.set({ "n", "x" }, "<C-x>", function() require("opencode").select() end,
        { desc = "Execute opencode action…" })
      vim.keymap.set({ "n", "t" }, "<C-.>", function() require("opencode").toggle() end, { desc = "Toggle opencode" })

      vim.keymap.set({ "n", "x" }, "go", function() return require("opencode").operator("@this ") end,
        { expr = true, desc = "Add range to opencode" })
      vim.keymap.set("n", "goo", function() return require("opencode").operator("@this ") .. "_" end,
        { expr = true, desc = "Add line to opencode" })

      vim.keymap.set("n", "<S-C-u>", function() require("opencode").command("session.half.page.up") end,
        { desc = "opencode half page up" })
      vim.keymap.set("n", "<S-C-d>", function() require("opencode").command("session.half.page.down") end,
        { desc = "opencode half page down" })

      -- You may want these if you stick with the opinionated "<C-a>" and "<C-x>" above — otherwise consider "<leader>o".
      vim.keymap.set("n", "+", "<C-a>", { desc = "Increment", noremap = true })
      vim.keymap.set("n", "-", "<C-x>", { desc = "Decrement", noremap = true })
    end,
  }
}
