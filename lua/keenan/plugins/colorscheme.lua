return {
    "EdenEast/nightfox.nvim",
    name = "night-fox",
    priority = 1000,
    config = function()
        require("nightfox").setup({
            options = {
                transparent = true,
            },
        })
        vim.cmd("colorscheme nightfox")
    end,
}
