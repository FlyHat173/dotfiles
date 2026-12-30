return {
	{
		"williamboman/mason.nvim",
		-- version = "v1.11.0",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		opts = {
			auto_install = true,
			-- manually install packages that do not exist in this list please
			ensure_installed = { "zls", "gopls", "ts_ls"},
		},
	},

{
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
        -- Lua
        vim.lsp.config("lua_ls", {
            cmd = { "lua-language-server" },
            capabilities = capabilities,
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false,
                    },
                    telemetry = {
                        enable = false,
                    },
                },
            },
        })

        -- TypeScript
        vim.lsp.config("ts_ls", {
            capabilities = capabilities,
        })

        -- JavaScript / ESLint
        vim.lsp.config("eslint", {
            capabilities = capabilities,
        })

        -- Zig
        vim.lsp.config("zls", {
            capabilities = capabilities,
        })

        -- YAML
        vim.lsp.config("yamlls", {
            capabilities = capabilities,
        })

        -- Tailwind CSS
        vim.lsp.config("tailwindcss", {
            capabilities = capabilities,
        })

        -- Golang
        vim.lsp.config("gopls", {
            capabilities = capabilities,
        })

        -- Nix
        vim.lsp.config("rnix", {
            capabilities = capabilities,
        })

        -- Protocol Buffer
        vim.lsp.config("buf_ls", {
            capabilities = capabilities,
        })

        -- Docker Compose
        vim.lsp.config("docker_compose_language_service", {
            capabilities = capabilities,
        })

        -- Svelte
        vim.lsp.config("svelte", {
            capabilities = capabilities,
        })

        -- Python
        vim.lsp.config("pylsp", {
            capabilities = capabilities,
        })

        -- Bash
        vim.lsp.config("bashls", {
            capabilities = capabilities,
        })

        -- Enable LSP servers
        vim.lsp.enable({
            "lua_ls",
            "ts_ls",
            "eslint",
            "zls",
            "yamlls",
            "tailwindcss",
            "gopls",
            "rnix",
            "buf_ls",
            "docker_compose_language_service",
            "svelte",
            "pylsp",
            "bashls",
        })

        -- LSP keymaps
        vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, {})
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {})
        vim.keymap.set("n", "gr", vim.lsp.buf.references, {})
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {})
        vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})

        -- Document symbols
        vim.keymap.set("n", "<leader>fm", function()
            local filetype = vim.bo.filetype

            local symbols_map = {
                python = "function",
                javascript = "function",
                typescript = "function",
                java = "class",
                lua = "function",
                go = { "method", "struct", "interface" },
            }

            local symbols = symbols_map[filetype] or "function"

            require("fzf-lua").lsp_document_symbols({
                symbols = symbols,
            })
        end, {})
    end,
},
}
