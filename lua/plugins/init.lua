return {

	{
		"stevearc/conform.nvim",
		opts = require("configs.conform"),
	},

	{
		"folke/trouble.nvim",
		opts = { use_diagnostic_signs = true },
	},

	{
		"karb94/neoscroll.nvim",
		event = "VeryLazy",
		config = function()
			require("neoscroll").setup({})
		end,
	},

	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},

	{
		"Pocco81/auto-save.nvim",
		event = "VeryLazy",
		config = function()
			local trigger_events = {
				"InsertLeave",
				"TextChanged",
				"InsertChange",
				"ModeChanged",
			}
			require("auto-save").setup({
				trigger_events = trigger_events,
			})
		end,
	},

	{
		"neovim/nvim-lspconfig",
		config = function()
			require("configs.lspconfig")
		end,
	},
	
  	-- Mason for LSP management
  	{
  	  "williamboman/mason.nvim",
  	  opts = {
  	    ensure_installed = {
  	      "elixir-ls",
  	      "gopls", 
  	      "rust-analyzer",
  	      "typescript-language-server",
  	      "tailwindcss-language-server",
  	      "eslint-lsp",
  	      "prettier",
  	      "terraform-ls",
  	      "tflint",
  	    },
  	  },
  	},

	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = {
				--> Idomatic
				"vim",
				"vimdoc",

				--> System Languages
				"bash",

				--> Interpreted
				"lua",
				"luau",

				--> Compiled
				"rust",
				"go",
				"gomod", --> Go Modularity
				"cpp",
				"c",

				--> Markup Languages
				"html",
				"css",

				--> Data Serialization
				"json",
				"toml",
			},
		},
	},

	{
		"nvim-tree/nvim-tree.lua",
		opts = function(_, opts)
			opts.filters = {
				dotfiles = false, -- show hidden files like .env, .gitignore
				custom = {}, -- don't hide any folder like node_modules
			}

			opts.git = {
				enable = true,
				ignore = false, -- show Git-ignored files too
			}

			return opts
		end,
	},
}
