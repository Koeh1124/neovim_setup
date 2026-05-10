require('java').setup({
  -- Startup checks
  checks = {
    nvim_version = true,        -- Check Neovim version
    nvim_jdtls_conflict = true, -- Check for nvim-jdtls conflict
  },

  -- JDTLS configuration
  jdtls = {
    version = '1.43.0',
  },

  -- Extensions
  lombok = {
    enable = true,
    version = '1.18.40',
  },

  java_test = {
    enable = true,
    version = '0.40.1',
  },

  java_debug_adapter = {
    enable = true,
    version = '0.58.2',
  },

  spring_boot_tools = {
    enable = true,
    version = '1.55.1',
  },

  -- JDK installation
  jdk = {
    auto_install = true,
    version = '17',
  },

  -- Logging
  log = {
    use_console = true,
    use_file = true,
    level = 'info',
    log_file = vim.fn.stdpath('state') .. '/nvim-java.log',
    max_lines = 1000,
    show_location = false,
},
})
--[[
local mason_registry = require('mason-registry')
local jdtls_path = mason_registry.get_package('jdtls'):get_install_path()

local config = {
  cmd = {
    -- This points to the specific wrapper script Mason creates
    jdtls_path .. '/bin/jdtls', 
    
    '-data', workspace_dir,
    '--jvm-arg=-Xms1g',
  },
  -- ... rest of your config
}

local jdtls = require('jdtls')

-- 1. Find the root of the project
local root_markers = {'gradlew', 'mvnw', '.git'}
local root_dir = require('jdtls.setup').find_root(root_markers)

-- 2. Define a unique workspace directory for this project
-- This creates a folder in ~/.cache/jdtls-workspace/ based on your project name
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls-workspace/" .. project_name

local config = {
  -- The command that starts the language server
  cmd = {
    'jdtls',
    '-data', workspace_dir, -- Critical for persistence and isolation
    '--jvm-arg=-Xms1g',      -- Minimum 1GB RAM
  },
  root_dir = root_dir,
  
  -- Extra capabilities (important if you use nvim-cmp)
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
  
  -- Project-specific settings
  settings = {
    java = {
      signatureHelp = { enabled = true },
      contentProvider = { preferred = 'fernflower' }, -- Better decompilation
    },
  },
}

-- Attach to the current buffer
jdtls.start_or_attach(config)
]]
