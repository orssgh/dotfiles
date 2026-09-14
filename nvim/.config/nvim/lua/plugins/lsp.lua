return {
  {
    'williamboman/mason.nvim',
    config = function()
      require('mason').setup()
    end,
  },
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim', 'neovim/nvim-lspconfig' },
    config = function()
      local lspconfig = require('lspconfig')
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      require('mason-lspconfig').setup({
        ensure_installed = { 'ts_ls', 'eslint', 'pyright', 'ruff', 'lua_ls' },
        handlers = {
          function(server)
            lspconfig[server].setup({ capabilities = capabilities })
          end,
          pyright = function()
            lspconfig.pyright.setup({
              capabilities = capabilities,
              on_new_config = function(config, root_dir)
                local venv_python = root_dir .. '/.venv/bin/python'
                if vim.fn.executable(venv_python) == 1 then
                  config.settings = vim.tbl_deep_extend('force', config.settings or {}, {
                    python = { pythonPath = venv_python },
                  })
                end
              end,
            })
          end,
          ruff = function()
            lspconfig.ruff.setup({
              capabilities = capabilities,
              -- pyright already covers hover; avoid duplicate/conflicting popups
              on_attach = function(client)
                client.server_capabilities.hoverProvider = false
              end,
            })
          end,
        },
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
