--[[require("rose-pine").setup({
    variant = "main", -- auto, main, moon, or dawn
    dark_variant = "main", -- main, moon, or dawn
    dim_inactive_windows = false,
    extend_background_behind_borders = true,

    enable = {
        terminal = true,
        legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
        migrations = true, -- Handle deprecated options automatically
    },

    styles = {
        bold = true,
        italic = false,
        transparency = true,
    },

    groups = {
        border = "muted",
        link = "iris",
        panel = "surface",

        error = "love",
        hint = "iris",
        info = "foam",
        note = "pine",
        todo = "rose",
        warn = "gold",

        git_add = "foam",
        git_change = "rose",
        git_delete = "love",
        git_dirty = "rose",
        git_ignore = "muted",
        git_merge = "iris",
        git_rename = "pine",
        git_stage = "iris",
        git_text = "rose",
        git_untracked = "subtle",

        h1 = "iris",
        h2 = "foam",
        h3 = "rose",
        h4 = "gold",
        h5 = "pine",
        h6 = "foam",
    },



    highlight_groups = {
        -- Comment = { fg = "foam" },
        -- VertSplit = { fg = "muted", bg = "muted" },
    },
    before_highlight = function(group, highlight, palette)
        -- Disable all undercurls
        -- if highlight.undercurl then
        --     highlight.undercurl = false
        -- end
        --
        -- Change palette colour
        -- if highlight.fg == palette.pine then
        --     highlight.fg = palette.foam
        -- end

    end,
})

require("rose-pine").setup({
	highlight_groups = {
		TelescopeBorder = { fg = "highlight_high", bg = "none" },
		TelescopeNormal = { bg = "none" },
		TelescopePromptNormal = { bg = "base" },
		TelescopeResultsNormal = { fg = "subtle", bg = "none" },
		TelescopeSelection = { fg = "text", bg = "base" },
		TelescopeSelectionCaret = { fg = "rose", bg = "rose" },
	},
})]]
-- rose-pine
-- desert
--
--vim.opt.background = "light"
--vim.cmd("colorscheme PaperColor")

--[[require("cyberdream").setup({
    variant="dark",
})
vim.cmd("colorscheme cyberdream")
]]

require("kanagawa").setup({})
vim.cmd("colorscheme kanagawa-wave")

-- Make the theme background transparent so the terminal shows through.
-- Only override bg; keep the theme's fg so dimmed colors aren't lost.
local transparent = { "Normal", "NormalFloat", "SignColumn", "CursorLine", "LineNr", "CursorLineNr" }
for _, name in ipairs(transparent) do
  local hl = vim.api.nvim_get_hl(0, { name = name })
  hl.bg = "none"
  vim.api.nvim_set_hl(0, name, hl)
end
--
--vim.cmd("colorscheme pustota")


--vim.api.nvim_set_hl(0, 'NormalFloat', {
 --   link = 'Pmenu',
--})
