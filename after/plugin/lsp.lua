-- Reserve a space in the gutter
vim.opt.signcolumn = 'yes'

-- 1. Setup LSP Capabilities
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- 2. Configure and Enable Language Servers (Neovim 0.11+ style)
vim.lsp.config('clangd', {
  capabilities = capabilities,
})

vim.lsp.enable('clangd')

vim.lsp.config('ast-grep', {
  capabilities = capabilities,
})

vim.lsp.enable('ast-grep')

vim.lsp.config('jdtls', {
  capabilities = capabilities,
})

vim.lsp.enable('jdtls')

-- 3. LSP Actions (Keybindings)
vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    local opts = {buffer = event.buf}
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'go', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', 'gs', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<F2>', vim.lsp.buf.rename, opts)
    vim.keymap.set({'n', 'x'}, '<F3>', function() vim.lsp.buf.format({async = true}) end, opts)
    vim.keymap.set('n', '<F4>', vim.lsp.buf.code_action, opts)
  end,
})

-- 4. Setup External Tools
require('mason').setup()

-- 5. Configure Autopairs & Completion
local cmp = require('cmp')
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
local cmp_select = {behavior = cmp.SelectBehavior.Replace}

require('nvim-autopairs').setup({
  check_ts = true,
  map_cr = true,
})

cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
  }),
  mapping = cmp.mapping.preset.insert({
    -- Accept suggestion
    ['<C-j>'] = cmp.mapping.confirm({ select = true }),
    
    -- Navigate Down (Next)
    ['<C-h>'] = cmp.mapping.select_next_item(cmp_select),
    
    -- Navigate Up (Previous)
    ['<C-l>'] = cmp.mapping.select_prev_item(cmp_select),

    -- Keeping your Tab logic if you still want it as a fallback
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item(cmp_select)
      else
        fallback()
      end
    end, {'i', 's'}),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item(cmp_select)
      else
        fallback()
      end
    end, {'i', 's'}),
  }),
})

-- Integration with autopairs
cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
