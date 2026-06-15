return {
    "nvim-java/nvim-java",
    dependencies = {
        "JavaHello/spring-boot.nvim",
        "MunifTanjim/nui.nvim",
        "mfussenegger/nvim-dap",
    },
    config = function()
        require("java").setup({
            -- Startup checks
            checks = {
                nvim_version = true,
                nvim_jdtls_conflict = true,
            },

            -- JDTLS configuration
            jdtls = {
                version = "1.43.0",
            },

            -- Extensions
            lombok = {
                enable = true,
                version = "1.18.40",
            },

            java_test = {
                enable = true,
                version = "0.40.1",
            },

            java_debug_adapter = {
                enable = true,
                version = "0.58.2",
            },

            spring_boot_tools = {
                enable = true,
                version = "1.55.1",
            },

            -- JDK installation
            jdk = {
                auto_install = true,
                version = "17",
            },

            -- Logging
            log = {
                use_console = true,
                use_file = true,
                level = "info",
                log_file = vim.fn.stdpath("state") .. "/nvim-java.log",
                max_lines = 1000,
                show_location = false,
            },
        })
    end,
}
