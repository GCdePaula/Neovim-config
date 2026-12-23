return {
  'nvim-treesitter/nvim-treesitter',
  dir = vim.fn.stdpath('data') .. '/site/pack/hm/start/nvim-treesitter',

  -- lazy-load when opening a file
  event = { 'BufReadPost', 'BufNewFile' },

  config = function()
    -- Parsers and queries are provided by nix (home/neovim.nix) and put on the
    -- runtime path in lua/plugins.lua. Highlighting has to be started per
    -- buffer; pcall because not every filetype has a parser.
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
