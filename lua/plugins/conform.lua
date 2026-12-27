return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		require("conform").setup({
			formatters_by_ft = {
				lua = { "stylua" },
				go = { "gofumpt", "goimports" },
				nix = { "alejandra" },
				json = { "prettier", "jq" },
				html = { "prettier" },
				css = { "prettier" },
				sql = { "pg_format" },
				sh = { "shfmt" },
				templ = { "templ" },
				python = { "ruff_imports", "ruff_format" },
				java = {}, -- lsp fallback
				javascript = { "prettier" },
				typescript = { "prettier" },
				rust = { "rustfmt" },
				toml = { "taplo" },
				c = { "clang_format" },
				odin = { "odinfmt" },
				just = { "just" },
				elixir = { "mix" },
			},
			format_on_save = function(bufnr)
				local ft = vim.bo[bufnr].filetype
				-- Mix starts the Erlang VM on each invocation.
				return {
					lsp_fallback = true,
					timeout_ms = ft == "elixir" and 3000 or 500,
				}
			end,
			formatters = {
				pg_format = {
					command = "pg_format",
					args = { "-B" },
					stdin = true,
				},
				ruff_imports = {
					command = "ruff",
					args = { "check", "--select", "I", "--fix", "--stdin-filename", "$FILENAME", "-" },
					stdin = true,
				},
			},
		})

		-- CTRL + ALT + l to format
		vim.keymap.set("n", "<C-M-l>", function()
			require("conform").format({ async = false, lsp_fallback = true })
		end, { desc = "format file" })
	end,
}
