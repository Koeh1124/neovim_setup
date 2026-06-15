return {
    "olimorris/codecompanion.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
    },
    config = function()
        require("codecompanion").setup({
            adapters = {
                acp = {
                    claude_code = function()
                        return require("codecompanion.adapters").extend("claude_code", {
                            env = {
                                CLAUDE_CODE_OAUTH_TOKEN = os.getenv("CLAUDE_CODE_OAUTH_TOKEN"),
                            },
                        })
                    end,
                },
                http = {
                    ollama = function()
                        return require("codecompanion.adapters").extend("ollama", {
                            schema = {
                                model = {
                                    default = "qwen2.5-coder:7b",
                                },
                            },
                        })
                    end,
                },
            },
            interactions = {
                background = {
                    adapter = "ollama",
                },
                chat = {
                    adapter = "claude_code",
                },
                inline = {
                    adapter = "ollama",
                },
            },
            display = {
                chat = {
                    window = {
                        layout = "vertical",
                        width = 0.3,
                    },
                },
            },
        })

        vim.keymap.set({ "n", "v" }, "<leader>ca", "<cmd>CodeCompanionActions<cr>", { desc = "[C]odeCompanion [A]ctions" })
        vim.keymap.set({ "n", "v" }, "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "[C]odeCompanion [C]hat" })
        vim.keymap.set({ "n", "v" }, "<leader>cn", "<cmd>CodeCompanionChat<cr>", { desc = "[C]odeCompanion [N]ew chat" })
        vim.keymap.set("v", "<leader>cx", "<cmd>CodeCompanionChat Add<cr>", { desc = "[C]odeCompanion add selection to chat conte[x]t" })
        vim.keymap.set({ "n", "v" }, "<leader>ci", ":CodeCompanion ", { desc = "[C]odeCompanion [I]nline prompt" })
    end,
}
