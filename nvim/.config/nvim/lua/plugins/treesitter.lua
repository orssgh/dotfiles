-- nvim-treesitter `main` is a rewrite: no `configs` module, no `opts`
-- (ensure_installed/highlight/indent are ignored). Parsers are installed via
-- the Lua API (needs the `tree-sitter` CLI) and highlighting is started by Neovim.
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local ts = require('nvim-treesitter')
    ts.setup()

    ts.install({ 'lua', 'typescript', 'tsx', 'javascript', 'python', 'markdown', 'bash', 'yaml', 'json' })

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(event)
        local lang = vim.treesitter.language.get_lang(event.match)
        if not lang then return end
        -- install on demand (replaces auto_install), then start highlighting
        if not pcall(vim.treesitter.start, event.buf, lang) then
          if vim.list_contains(ts.get_available(), lang) then
            ts.install(lang):await(function()
              if vim.api.nvim_buf_is_valid(event.buf) then
                pcall(vim.treesitter.start, event.buf, lang)
              end
            end)
          end
          return
        end
        vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
