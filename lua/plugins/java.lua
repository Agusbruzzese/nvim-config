-- ============================================================
--  plugins/java.lua  ~  Java via nvim-jdtls
--  nvim-jdtls wraps Eclipse JDT LS with extra Java features:
--    refactoring, test runner, DAP debugger, etc.
-- ============================================================

return {
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",    -- load only for Java files
    config = function()
      -- ── Paths ──────────────────────────────────────────
      local home      = vim.fn.expand("$HOME")
      local mason_dir = home .. "/.local/share/nvim/mason"

      -- jdtls installed by Mason
      local jdtls_dir  = mason_dir .. "/packages/jdtls"
      local launcher   = vim.fn.glob(jdtls_dir .. "/plugins/org.eclipse.equinox.launcher_*.jar")
      local config_dir = jdtls_dir .. "/config_linux"   -- config_mac / config_win on other OSes

      -- Workspace: one folder per project, keyed by project root name
      local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
      local workspace    = home .. "/.local/share/nvim/jdtls-workspaces/" .. project_name

      -- ── Capabilities (from cmp-nvim-lsp) ───────────────
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      -- Enable extra JDTLS client capabilities
      capabilities = vim.tbl_deep_extend("force", capabilities, {
        workspace = { configuration = true },
        textDocument = { completion = { completionItem = { snippetSupport = true } } },
      })

      -- ── on_attach ──────────────────────────────────────
      local on_attach = function(_, bufnr)
        -- Inherit the shared LSP keymaps already defined in lsp.lua
        -- by triggering the standard on_attach via a User event
        local jdtls = require("jdtls")

        -- jdtls-specific keymaps
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "Java: " .. desc })
        end
        map("<leader>jo", jdtls.organize_imports,                    "Organize imports")
        map("<leader>jv", jdtls.extract_variable,                    "Extract variable")
        map("<leader>jc", jdtls.extract_constant,                    "Extract constant")
        map("<leader>jt", jdtls.test_nearest_method,                 "Test method")
        map("<leader>jT", jdtls.test_class,                          "Test class")
        vim.keymap.set("v", "<leader>jm", [[<ESC><CMD>lua require('jdtls').extract_method(true)<CR>]],
          { buffer = bufnr, desc = "Java: Extract method" })

        -- Enable jdtls commands
        jdtls.setup_dap({ hotcodereplace = "auto" })
        require("jdtls.dap").setup_dap_main_class_configs()
      end

      -- ── Config table ───────────────────────────────────
      local config = {
        cmd = {
          "java",
          "-Declipse.application=org.eclipse.jdt.ls.core.id1",
          "-Dosgi.bundles.defaultStartLevel=4",
          "-Declipse.product=org.eclipse.jdt.ls.core.product",
          "-Dlog.protocol=true",
          "-Dlog.level=ALL",
          "-Xmx2g",
          "--add-modules=ALL-SYSTEM",
          "--add-opens", "java.base/java.util=ALL-UNNAMED",
          "--add-opens", "java.base/java.lang=ALL-UNNAMED",
          "-jar", launcher,
          "-configuration", config_dir,
          "-data", workspace,
        },
        root_dir = require("jdtls.setup").find_root({
          ".git", "mvnw", "gradlew", "pom.xml", "build.gradle",
        }),
        capabilities = capabilities,
        on_attach    = on_attach,
        settings = {
          java = {
            eclipse   = { downloadSources  = true },
            maven     = { downloadSources  = true },
            implementationsCodeLens = { enabled = true },
            referencesCodeLens      = { enabled = true },
            references              = { includeDecompiledSources = true },
            format = {
              enabled = true,
              settings = {
                -- point to your own Google Style XML if you have one
                -- url = home .. "/.config/nvim/java-google-style.xml",
              },
            },
            signatureHelp   = { enabled = true },
            contentProvider = { preferred = "fernflower" },  -- decompiler
            completion = {
              favoriteStaticMembers = {
                "org.junit.Assert.*",
                "org.junit.jupiter.api.Assertions.*",
                "org.mockito.Mockito.*",
              },
              importOrder = { "java", "javax", "com", "org" },
            },
            sources = {
              organizeImports = {
                starThreshold         = 9999,
                staticStarThreshold   = 9999,
              },
            },
            codeGeneration = {
              toString     = { template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}" },
              useBlocks    = true,
            },
          },
        },
        -- Extra bundles: add DAP / lombok jars here if needed
        -- init_options = { bundles = { ... } },
      }

      -- ── Start (or attach) jdtls ────────────────────────
      require("jdtls").start_or_attach(config)
    end,
  },
}
