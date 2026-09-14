return {
  {
    'williamboman/mason.nvim',
    config = function()
      require('mason').setup()
    end,
  },
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim', 'neovim/nvim-lspconfig', 'hrsh7th/cmp-nvim-lsp' },
    config = function()
      vim.lsp.config('*', {
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
      })

      vim.lsp.config('pyright', {
        -- uv/venv projects: point pyright at the project's own interpreter,
        -- otherwise it resolves imports against whatever python is on PATH
        before_init = function(_, config)
          local venv_python = (config.root_dir or vim.fn.getcwd()) .. '/.venv/bin/python'
          if vim.fn.executable(venv_python) == 1 then
            -- mutate settings in place: the client already holds a reference to
            -- this table, so replacing it here would be dropped on the floor
            config.settings = config.settings or {}
            config.settings.python =
              vim.tbl_deep_extend('force', config.settings.python or {}, { pythonPath = venv_python })
          end
        end,
      })

      vim.lsp.config('ruff', {
        -- pyright already covers hover; avoid duplicate/conflicting popups
        on_attach = function(client)
          client.server_capabilities.hoverProvider = false
        end,
      })

      -- mason-lspconfig v2 enables every installed server itself; per-server
      -- tweaks go through vim.lsp.config above, not a `handlers` table
      require('mason-lspconfig').setup({
        ensure_installed = { 'ts_ls', 'eslint', 'pyright', 'ruff', 'lua_ls' },
      })

      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(event)
          local map = function(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = event.buf, desc = desc })
          end
          map('gd', vim.lsp.buf.definition, 'Go to definition')
          map('gr', vim.lsp.buf.references, 'Go to references')
          map('K', function() vim.lsp.buf.hover({ border = 'rounded' }) end, 'Hover docs')
          map('<leader>rn', vim.lsp.buf.rename, 'Rename')
          map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
        end,
      })
    end,
  },
}
