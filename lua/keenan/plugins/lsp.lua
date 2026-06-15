return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "nvim-java/nvim-java",
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "VonHeikemen/lsp-zero.nvim",
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-nvim-lua",
            "saadparwaiz1/cmp_luasnip",
            "L3MON4D3/LuaSnip",
            "rafamadriz/friendly-snippets",
            "windwp/nvim-autopairs",
        },
        config = function()
            -- Reserve a space in the gutter
            vim.opt.signcolumn = "yes"

            -- 1. Setup LSP Capabilities
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- 2. Configure and Enable Language Servers (Neovim 0.11+ style)
            vim.lsp.config("clangd", {
                capabilities = capabilities,
            })
            vim.lsp.enable("clangd")

            vim.lsp.config("ast-grep", {
                capabilities = capabilities,
            })
            vim.lsp.enable("ast-grep")

            vim.lsp.config("jdtls", {
                capabilities = capabilities,
            })
            vim.lsp.enable("jdtls")

            -- 3. LSP Actions (Keybindings)
            vim.api.nvim_create_autocmd("LspAttach", {
                desc = "LSP actions",
                callback = function(event)
                    local opts = { buffer = event.buf }
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
                    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
                    vim.keymap.set("n", "go", vim.lsp.buf.type_definition, opts)
                    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
                    vim.keymap.set("n", "gs", vim.lsp.buf.signature_help, opts)
                    vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, opts)
                    vim.keymap.set({ "n", "x" }, "<F3>", function() vim.lsp.buf.format({ async = true }) end, opts)
                    vim.keymap.set("n", "<F4>", vim.lsp.buf.code_action, opts)
                    vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
                end,
            })

            -- 4. Setup External Tools
            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = { "clangd" },
            })

            -- jdtls/jdk are managed by nvim-java (see java.lua); only
            -- bootstrap the extra tools/formatters mason should own.
            local mason_registry = require("mason-registry")
            for _, tool in ipairs({ "ast-grep", "stylua", "clang-format", "prettier" }) do
                local ok, pkg = pcall(mason_registry.get_package, tool)
                if ok and not pkg:is_installed() then
                    pkg:install()
                end
            end

            -- 5. Configure Completion
            local cmp = require("cmp")
            local cmp_autopairs = require("nvim-autopairs.completion.cmp")
            local cmp_select = { behavior = cmp.SelectBehavior.Replace }

            cmp.setup({
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end,
                },
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                }),
                mapping = cmp.mapping.preset.insert({
                    -- Accept suggestion
                    ["<C-j>"] = cmp.mapping.confirm({ select = true }),

                    -- Navigate Down (Next)
                    ["<C-h>"] = cmp.mapping.select_next_item(cmp_select),

                    -- Navigate Up (Previous)
                    ["<C-l>"] = cmp.mapping.select_prev_item(cmp_select),

                    -- Keeping your Tab logic if you still want it as a fallback
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item(cmp_select)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item(cmp_select)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
            })

            -- Integration with autopairs
            cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
        end,
    },
    {
        "windwp/nvim-autopairs",
        config = function()
            require("nvim-autopairs").setup({
                check_ts = true,
                map_cr = true,
            })
        end,
    },
}
