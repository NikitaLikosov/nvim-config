return {
	"coffebar/neovim-project",
	opts = {
		projects = { -- define project roots
			"~/projects/*",
			"~/vk/*",
			"~/.config/*",
		},
		picker = {
			type = "telescope", -- one of "telescope", "fzf-lua", or "snacks"
		},
		last_session_on_startup = true,
		dashboard_mode = false,
	},
	init = function()
		-- enable saving the state of plugins in the session
		vim.opt.sessionoptions:append("globals") -- save global variables that start with an uppercase letter and contain at least one lowercase letter.
	end,
	dependencies = {
		{ "nvim-lua/plenary.nvim" },
		-- optional picker
		{ "nvim-telescope/telescope.nvim", tag = "v0.2.2" },
		-- optional picker
		{ "ibhagwan/fzf-lua" },
		-- optional picker
		{ "folke/snacks.nvim" },
		{ "Shatur/neovim-session-manager" },
	},
	lazy = false,
	priority = 100,
}
