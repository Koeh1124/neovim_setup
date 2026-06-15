return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({
            "c",
            "lua",
            "vim",
            "vimdoc",
            "query",
            "java",
            "javascript",
            "markdown",
            "markdown_inline",
        })

        -- Enable highlighting + treesitter-based indent for any filetype
        -- that has an installed parser.
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match) or args.match

                local ok = pcall(vim.treesitter.start, args.buf, lang)
                if not ok then
                    return
                end

                vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
