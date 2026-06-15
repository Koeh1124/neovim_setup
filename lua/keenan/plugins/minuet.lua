return {
    "milanglacier/minuet-ai.nvim",
    config = function()
        require("minuet").setup({
            provider = "openai_fim_compatible",
            -- recommended for local models to save resources
            n_completions = 1,
            -- start small and increase depending on how your GPU keeps up
            context_window = 512,
            -- wait until typing stops before requesting a completion
            -- (free/local model, so we can afford to auto-trigger fairly often)
            debounce = 500,
            throttle = 1000,
            provider_options = {
                openai_fim_compatible = {
                    -- Ollama doesn't require a real API key; minuet just
                    -- needs the name of an env var that exists.
                    api_key = "TERM",
                    name = "Ollama",
                    end_point = "http://localhost:11434/v1/completions",
                    model = "qwen2.5-coder:7b",
                    optional = {
                        max_tokens = 56,
                        top_p = 0.9,
                    },
                },
            },
            virtualtext = {
                -- Auto-show ghost text shortly after you stop typing, in any
                -- filetype (controlled by `debounce`/`throttle` above).
                -- <leader>mt toggles this off/on.
                auto_trigger_ft = { "*" },
                auto_trigger_ignore_ft = { "TelescopePrompt", "codecompanion" },
                -- without this, ghost text is hidden any time nvim-cmp's
                -- popup menu is open, which is most of the time while
                -- typing in a file with an LSP attached
                show_on_completion_menu = true,
                keymap = {
                    -- accept whole completion (Ctrl combos, unlike Alt
                    -- combos, are transmitted reliably by terminals)
                    accept = "<C-k>",
                    -- accept one line
                    accept_line = "<C-g>",
                    -- dismiss the current suggestion
                    dismiss = "<C-]>",
                },
            },
        })

        vim.keymap.set("n", "<leader>mt", "<cmd>Minuet virtualtext toggle<cr>", { desc = "[M]inuet [T]oggle autocomplete" })
    end,
}
