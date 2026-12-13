require 'nvim-treesitter'.install {
  "bash",
  "bibtex",
  "c",
  "cmake",
  "cpp",
  "dockerfile",
  "doxygen",
  "git_config",
  "git_rebase",
  "gitcommit",
  "gitattributes",
  "gitignore",
  "haskell",
  "json",
  "latex",
  "lua",
  "html",
  "lua",
  "make",
  "markdown",
  "nasm",
  "python",
  "regex",
  "sql",
  "ssh_config",
  "toml",
  "vim",
  "xml",
  "yaml",
  "zsh"
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'c', 'python', 'asm', 'nasm', 'sh', 'zsh', 'cpp', 'yaml', 'xml', 'vim', 'toml', 'make', 'cmake', 'json', 'haskell' },
  callback = function() vim.treesitter.start() end,
})

--   highlight = {
--     enable = true,              -- false will disable the whole extension
--     -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
--     -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
--     -- Using this option may slow down your editor, and you may see some duplicate highlights.
--     -- Instead of true it can also be a list of languages
--     additional_vim_regex_highlighting = false,
--   },
-- }
