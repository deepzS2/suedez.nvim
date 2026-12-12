local M = {}

local defaults = {
	transparent = false,
	italic_comments = true,
	plugins = { default = true },
	colors = {},
	highlights = {},
}

M.config = vim.deepcopy(defaults)
M.palette = {
	bg_edge2 = "#0c0806",
	bg_edge = "#0c0806",
	bg = "#16120e",
	bg_mid = "#26201c",
	bg_mid2 = "#3a332e",
	fg_edge2 = "#faf6f5",
	fg_edge = "#e0dad7",
	fg = "#cac3c0",
	fg_mid = "#b0a9a4",
	fg_mid2 = "#958d87",
	red = "#c8a2a1",
	red_bg = "#391718",
	orange = "#c6a48c",
	orange_bg = "#2f1e0c",
	yellow = "#afab92",
	yellow_bg = "#262209",
	green = "#9fafa2",
	green_bg = "#14251c",
	cyan = "#9fadb0",
	cyan_bg = "#162428",
	azure = "#9fadb0",
	azure_bg = "#162428",
	blue = "#809196",
	blue_bg = "#27373c",
	purple = "#c6a48c",
	purple_bg = "#2f1e0c",
	accent = "#c6a48c",
	accent_bg = "#2f1e0c",
	accent_bright = "#e0bea8",
	accent_dim = "#aa876e",
	muted = "#766d66",
	border = "#514943",
	red_bg_strong = "#512928",
	green_bg_strong = "#25392e",
	yellow_bg_strong = "#393518",
	cyan_bg_strong = "#27373c",
	bright_red = "#ddbdbd",
	bright_green = "#bcc8bd",
	bright_yellow = "#c8c5b0",
	bright_blue = "#bbc7c8",
	bright_cyan = "#d4ddde",
}

function M.setup(opts)
	M.config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

function M.get_palette()
	return vim.tbl_extend("force", M.palette, M.config.colors)
end

local function apply_highlights(p, config)
	local bg = config.transparent and "NONE" or p.bg
	local groups = {
		-- editor and windows
		Normal = { fg = p.fg, bg = bg },
		NormalNC = { link = "Normal" },
		NormalFloat = { fg = p.fg, bg = p.bg_mid },
		Cursor = { fg = p.bg, bg = p.accent },
		CursorLine = { bg = p.bg_mid },
		CursorColumn = { bg = p.bg_mid },
		ColorColumn = { bg = p.bg_mid },
		LineNr = { fg = p.fg_mid2, bg = bg },
		CursorLineNr = { fg = p.accent, bold = true },
		SignColumn = { fg = p.muted, bg = bg },
		FoldColumn = { fg = p.muted, bg = bg },
		Folded = { fg = p.fg_mid2, bg = p.bg_mid },
		EndOfBuffer = { fg = p.bg_mid2, bg = bg },
		NonText = { fg = p.border },
		Whitespace = { fg = p.border },
		WinSeparator = { fg = p.border, bg = bg },
		VertSplit = { link = "WinSeparator" },
		FloatBorder = { fg = p.muted, bg = p.bg_mid },
		FloatTitle = { fg = p.accent, bg = p.bg_mid, bold = true },
		Directory = { fg = p.accent },
		Title = { fg = p.accent, bold = true },

		-- selection and search
		Visual = { fg = p.fg_edge, bg = p.bg_mid2 },
		VisualNOS = { link = "Visual" },
		Search = { fg = p.bg, bg = p.accent },
		IncSearch = { fg = p.bg, bg = p.accent_bright },
		CurSearch = { link = "IncSearch" },
		Substitute = { link = "IncSearch" },
		MatchParen = { fg = p.accent, bg = p.accent_bg, bold = true, underline = true },

		-- statusline, completion, messages
		StatusLine = { fg = p.fg, bg = p.bg_mid2 },
		StatusLineNC = { fg = p.fg_mid2, bg = p.bg_mid },
		TabLine = { fg = p.fg_mid2, bg = p.bg_edge },
		TabLineFill = { bg = p.bg_edge },
		TabLineSel = { fg = p.accent, bg = p.bg_mid, bold = true },
		Pmenu = { fg = p.fg, bg = p.bg_mid },
		PmenuSel = { fg = p.fg_edge, bg = p.bg_mid2, blend = 0 },
		PmenuSbar = { bg = p.bg_mid },
		PmenuThumb = { bg = p.border },
		PmenuMatch = { fg = p.accent, bold = true },
		PmenuMatchSel = { fg = p.accent_bright, bold = true },
		ErrorMsg = { fg = p.red },
		WarningMsg = { fg = p.yellow },
		ModeMsg = { fg = p.accent },
		MoreMsg = { fg = p.fg_mid },
		Question = { fg = p.accent },

		-- syntax
		Comment = { fg = p.fg_mid2, italic = config.italic_comments },
		Identifier = { fg = p.fg },
		SuedezParameter = { fg = p.fg_mid },
		Function = { fg = p.accent_bright },
		Type = { fg = p.fg_edge, italic = true },
		String = { fg = p.fg_mid },
		Constant = { fg = p.accent_dim },
		Statement = { fg = p.accent },
		Keyword = { link = "Statement" },
		Operator = { fg = p.fg_mid },
		PreProc = { fg = p.accent },
		Special = { fg = p.fg },
		SpecialChar = { fg = p.accent },
		Delimiter = { fg = p.fg_mid2 },
		Tag = { fg = p.accent },
		Error = { fg = p.red },
		Todo = { fg = p.accent, bold = true },

		-- lsp
		LspReferenceText = { bg = p.bg_mid2 },
		LspReferenceRead = { link = "LspReferenceText" },
		LspReferenceWrite = { link = "LspReferenceText" },
		LspInlayHint = { fg = p.fg_mid2, italic = true },
		["@lsp.mod.defaultLibrary"] = {},
		["@lsp.mod.deprecated"] = { strikethrough = true },

		-- git and diff
		DiffAdd = { bg = p.green_bg },
		DiffDelete = { bg = p.red_bg },
		DiffChange = { bg = p.yellow_bg },
		DiffText = { bg = p.yellow_bg_strong },
		DiffTextAdd = { bg = p.green_bg_strong },
		Added = { fg = p.green },
		Removed = { fg = p.red },
		Changed = { fg = p.yellow },
		diffAdded = { link = "Added" },
		diffRemoved = { link = "Removed" },
		diffChanged = { link = "Changed" },

		-- markdown
		["@markup.heading.1"] = { fg = p.accent, bold = true },
		["@markup.heading.2"] = { fg = p.accent_bright, bold = true },
		["@markup.heading.3"] = { fg = p.fg, bold = true },
		["@markup.heading.4"] = { fg = p.fg },
		["@markup.heading.5"] = { fg = p.fg_mid },
		["@markup.heading.6"] = { fg = p.fg_mid2 },
		["@markup.raw"] = { fg = p.fg_mid },
		["@markup.link"] = { fg = p.accent },
		["@markup.link.url"] = { fg = p.fg_mid, underline = true },

		-- mini
		MiniPickMatchCurrent = { bg = p.bg_mid2 },
		MiniStatuslineFilename = { bg = p.bg_mid2, fg = p.fg_mid },
	}

	-- link tree-sitter and lsp tokens to their traditional groups
	local links = {
		Identifier = {
			"@variable",
			"@variable.builtin",
			"@variable.member",
			"@property",
			"@module",
			"@module.builtin",
			"@lsp.type.variable",
			"@lsp.type.property",
			"@lsp.type.namespace",
			"@lsp.type.event",
			"@tag.attribute",
		},
		SuedezParameter = {
			"@variable.parameter",
			"@variable.parameter.builtin",
			"@lsp.type.parameter",
		},
		Function = {
			"@function",
			"@function.call",
			"@function.builtin",
			"@function.method",
			"@function.method.call",
			"@method",
			"@method.call",
			"@lsp.type.function",
			"@lsp.type.method",
		},
		Type = {
			"Structure",
			"Typedef",
			"@type",
			"@type.builtin",
			"@type.definition",
			"@constructor",
			"@lsp.type.type",
			"@lsp.type.class",
			"@lsp.type.struct",
			"@lsp.type.interface",
			"@lsp.type.enum",
			"@lsp.type.typeParameter",
		},
		Constant = {
			"Number",
			"Boolean",
			"Float",
			"@constant",
			"@constant.builtin",
			"@number",
			"@number.float",
			"@float",
			"@boolean",
			"@lsp.type.enumMember",
			"@lsp.type.number",
		},
		String = {
			"Character",
			"@string",
			"@character",
			"@string.special",
			"@string.special.symbol",
			"@string.special.path",
			"@string.special.url",
			"@lsp.type.string",
		},
		Keyword = {
			"Conditional",
			"Repeat",
			"Exception",
			"Label",
			"StorageClass",
			"@keyword",
			"@keyword.function",
			"@keyword.conditional",
			"@keyword.conditional.ternary",
			"@keyword.repeat",
			"@keyword.return",
			"@keyword.import",
			"@keyword.operator",
			"@keyword.modifier",
			"@keyword.type",
			"@keyword.coroutine",
			"@keyword.exception",
			"@keyword.debug",
			"@keyword.storage",
			"@keyword.export",
			"@lsp.type.keyword",
			"@lsp.type.modifier",
		},
		Operator = { "@operator", "@lsp.type.operator" },
		PreProc = {
			"Include",
			"Define",
			"Macro",
			"PreCondit",
			"@attribute",
			"@attribute.builtin",
			"@constant.macro",
			"@function.macro",
			"@keyword.directive",
			"@keyword.directive.define",
			"@lsp.type.macro",
			"@lsp.type.decorator",
		},
		Comment = {
			"SpecialComment",
			"@comment",
			"@comment.documentation",
			"@string.documentation",
			"@lsp.type.comment",
		},
		Delimiter = { "@punctuation.bracket", "@punctuation.delimiter", "@tag.delimiter" },
		SpecialChar = {
			"@string.escape",
			"@string.regexp",
			"@character.special",
			"@punctuation.special",
			"@lsp.type.regexp",
		},
		Tag = { "@tag", "@tag.builtin" },
	}

	for target, sources in pairs(links) do
		for _, source in ipairs(sources) do
			groups[source] = { link = target }
		end
	end

	-- diagnostics
	local diagnostics = {
		Error = p.red,
		Warn = p.yellow,
		Info = p.cyan,
		Hint = p.fg_mid2,
		Ok = p.green,
	}
	for severity, color in pairs(diagnostics) do
		local group = "Diagnostic" .. severity
		groups[group] = { fg = color }
		groups["DiagnosticUnderline" .. severity] = { sp = color, undercurl = true }
		groups["DiagnosticFloating" .. severity] = { fg = color, bg = p.bg_mid }
		groups["DiagnosticVirtualText" .. severity] = { link = group }
		groups["DiagnosticSign" .. severity] = { link = group }
	end

	local function enabled(plugin)
		local value = config.plugins[plugin]
		if value ~= nil then
			return value
		end
		return config.plugins.default
	end

	if enabled("MeanderingProgrammer/render-markdown.nvim") then
		for i = 1, 6 do
			groups["RenderMarkdownH" .. i] = { link = "@markup.heading." .. i }
			groups["RenderMarkdownH" .. i .. "Bg"] = { bg = p.bg_mid }
		end
	end

	if enabled("HiPhish/rainbow-delimiters.nvim") then
		local delimiters = {
			Red = p.accent,
			Orange = p.fg_mid,
			Yellow = p.accent_dim,
			Green = p.fg_mid2,
			Cyan = p.fg,
			Blue = p.fg_mid,
			Violet = p.fg_mid2,
		}
		for name, color in pairs(delimiters) do
			groups["RainbowDelimiter" .. name] = { fg = color }
		end
	end

	-- user overrides applied last
	for group, spec in pairs(config.highlights) do
		groups[group] = spec
	end
	for group, spec in pairs(groups) do
		vim.api.nvim_set_hl(0, group, spec)
	end
end

local function apply_terminal_colors(p)
	local colors = {
		p.bg_edge2,
		p.red,
		p.green,
		p.yellow,
		p.blue,
		p.purple,
		p.cyan,
		p.fg,
		p.fg_mid2,
		p.bright_red,
		p.bright_green,
		p.bright_yellow,
		p.bright_blue,
		p.accent_bright,
		p.bright_cyan,
		p.fg_edge2,
	}
	for i, color in ipairs(colors) do
		vim.g["terminal_color_" .. (i - 1)] = color
	end
end

function M.load()
	local hues = require("mini.hues")
	local p = M.get_palette()
	vim.o.background = "dark"
	hues.apply_palette(p, M.config.plugins, { autoadjust = false })
	apply_highlights(p, M.config)
	apply_terminal_colors(p)
	vim.g.colors_name = "suedez"
end

function M.toggle_transparency()
	M.config.transparent = not M.config.transparent
	vim.cmd.colorscheme("suedez")
end

return M
