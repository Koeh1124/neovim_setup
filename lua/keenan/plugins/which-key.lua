return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {},
    config = function(_, opts)
        local wk = require("which-key")
        wk.setup(opts)
        wk.add({
            { "<leader>c", group = "CodeCompanion" },
            { "<leader>h", group = "Git Hunk" },
            { "<leader>m", group = "Minuet" },
            { "<leader>t", group = "Telescope" },
        })
    end,
}
