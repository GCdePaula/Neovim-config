return {
  'hrsh7th/nvim-cmp',

  event = 'InsertEnter',

  dependencies = {
    'hrsh7th/cmp-nvim-lsp',    -- LSP completion source
    'hrsh7th/cmp-buffer',      -- buffer words source
    'hrsh7th/cmp-path',        -- filesystem paths source
    {
      'uga-rosa/cmp-dictionary', -- dictionary source for prose
      -- It registers its source on load, before setup() can choose a backend.
      -- Skip that and register it below instead.
      init = function() vim.g.loaded_cmp_dictionary = true end,
    },
  },

  config = function()
    local cmp = require('cmp')

    -- Basic mappings
    cmp.setup {
      mapping = cmp.mapping.preset.insert({
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<CR>']      = cmp.mapping.confirm { select = false },
      }),
      sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'path' },
        -- { name = 'buffer' },
      }),
    }

    -- Prose: add dictionary and buffer word completions
    require('cmp_dictionary').setup {
      paths = { '/usr/share/dict/words' },
      exact_length = 3,
      -- `look` ships with macOS and searches the file directly; the plugin's own
      -- loader is far too slow for a list this size
      external = { enable = true, command = { 'look', '-df', '${prefix}', '${path}' } },
    }
    cmp.register_source('dictionary', require('cmp_dictionary.source').new())

    cmp.setup.filetype({ 'markdown', 'text', 'tex', 'typst' }, {
      sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'path' },
        { name = 'buffer' },
        { name = 'dictionary', keyword_length = 3, max_item_count = 10 },
      }),
    })
  end,
}
