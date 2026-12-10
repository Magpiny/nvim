-- lua/plugins/colorscheme.lua
return {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("kanagawa").setup({
            compile = true,
            undercurl = true,
            commentStyle = { italic = true },
            functionStyle = {},
            keywordStyle = { italic = true },
            statementStyle = { bold = true },
            typeStyle = {},
            transparent = true, -- preserve terminal background color
            dimInactive = false,
            terminalColors = true,
            theme = "dragon",
            background = {
                dark = "dragon",
                light = "lotus",
            },
            colors = {
                theme = {
                    all = {
                        ui = {
                            bg_gutter = "none",
                        },
                    },
                },
            },
            overrides = function(colors)
                local p = colors.palette
                local pill_active = p.sumiInk4
                local pill_visible = p.sumiInk3
                local pill_inactive = p.sumiInk2
                return {
                    -- Keep terminal background across UI chrome & sidebars
                    Normal = { bg = "NONE" },
                    NormalNC = { bg = "NONE" },
                    NormalFloat = { bg = "NONE" },
                    FloatBorder = { fg = p.sumiInk5, bg = "NONE" },
                    FloatTitle = { fg = p.dragonBlue, bg = "NONE", bold = true },
                    SignColumn = { bg = "NONE" },
                    FoldColumn = { bg = "NONE" },
                    LineNr = { fg = p.sumiInk5, bg = "NONE" },
                    CursorLineNr = { fg = p.surimiOrange, bg = "NONE", bold = true },
                    WinSeparator = { fg = p.sumiInk4, bg = "NONE" },
                    StatusLine = { bg = "NONE" },
                    StatusLineNC = { bg = "NONE" },

                    -- Sidebars & Pickers
                    NeoTreeNormal = { bg = "NONE" },
                    NeoTreeNormalNC = { bg = "NONE" },
                    NeoTreeEndOfBuffer = { bg = "NONE" },
                    NeoTreeWinSeparator = { fg = p.sumiInk4, bg = "NONE" },
                    TelescopeNormal = { bg = "NONE" },
                    TelescopeBorder = { fg = p.sumiInk5, bg = "NONE" },
                    TelescopePromptNormal = { bg = "NONE" },
                    TelescopePromptBorder = { fg = p.dragonBlue, bg = "NONE" },
                    TelescopePromptTitle = { fg = p.sumiInk0, bg = p.dragonBlue, bold = true },
                    TelescopeResultsTitle = { fg = p.sumiInk0, bg = p.waveAqua2, bold = true },
                    TelescopePreviewTitle = { fg = p.sumiInk0, bg = p.autumnGreen, bold = true },

                    -- Completion & floating menus
                    Pmenu = { fg = p.fujiWhite, bg = p.sumiInk2 },
                    PmenuSel = { fg = p.fujiWhite, bg = p.sumiInk4, bold = true },
                    BlinkCmpMenu = { bg = "NONE" },
                    BlinkCmpMenuBorder = { fg = p.sumiInk5, bg = "NONE" },
                    BlinkCmpDoc = { bg = "NONE" },
                    BlinkCmpDocBorder = { fg = p.sumiInk5, bg = "NONE" },

                    -- Hairline indent guides
                    IndentLine = { fg = p.sumiInk4 },
                    IndentLineCurrent = { fg = p.dragonBlue },

                    -- Rounded pill bufferline (barbar.nvim)
                    BufferTabpageFill = { bg = "NONE" },
                    BufferTabpages = { fg = p.dragonBlue, bg = "NONE", bold = true },
                    BufferTabpagesSep = { fg = p.sumiInk5, bg = "NONE" },
                    BufferOffset = { fg = p.dragonBlue, bg = "NONE", bold = true },

                    BufferCurrent = { fg = p.fujiWhite, bg = pill_active, bold = true },
                    BufferCurrentIndex = { fg = p.surimiOrange, bg = pill_active },
                    BufferCurrentNumber = { fg = p.surimiOrange, bg = pill_active },
                    BufferCurrentMod = { fg = p.roninYellow, bg = pill_active, bold = true },
                    BufferCurrentModBtn = { fg = p.roninYellow, bg = pill_active },
                    BufferCurrentIcon = { bg = pill_active },
                    BufferCurrentBtn = { fg = p.sumiInk6, bg = pill_active },
                    BufferCurrentPin = { fg = p.springBlue, bg = pill_active },
                    BufferCurrentPinBtn = { fg = p.springBlue, bg = pill_active },
                    BufferCurrentSign = { fg = pill_active, bg = "NONE" },
                    BufferCurrentSignRight = { fg = pill_active, bg = "NONE" },
                    BufferCurrentERROR = { fg = p.samuraiRed, bg = pill_active },
                    BufferCurrentWARN = { fg = p.surimiOrange, bg = pill_active },
                    BufferCurrentINFO = { fg = p.springBlue, bg = pill_active },
                    BufferCurrentHINT = { fg = p.waveAqua2, bg = pill_active },
                    BufferCurrentADDED = { fg = p.autumnGreen, bg = pill_active },
                    BufferCurrentCHANGED = { fg = p.autumnYellow, bg = pill_active },
                    BufferCurrentDELETED = { fg = p.autumnRed, bg = pill_active },

                    BufferVisible = { fg = p.oldWhite, bg = pill_visible },
                    BufferVisibleIndex = { fg = p.fujiGray, bg = pill_visible },
                    BufferVisibleNumber = { fg = p.fujiGray, bg = pill_visible },
                    BufferVisibleMod = { fg = p.roninYellow, bg = pill_visible },
                    BufferVisibleModBtn = { fg = p.roninYellow, bg = pill_visible },
                    BufferVisibleIcon = { bg = pill_visible },
                    BufferVisibleBtn = { fg = p.fujiGray, bg = pill_visible },
                    BufferVisibleSign = { fg = pill_visible, bg = "NONE" },
                    BufferVisibleSignRight = { fg = pill_visible, bg = "NONE" },
                    BufferVisibleERROR = { fg = p.samuraiRed, bg = pill_visible },
                    BufferVisibleWARN = { fg = p.surimiOrange, bg = pill_visible },
                    BufferVisibleINFO = { fg = p.springBlue, bg = pill_visible },
                    BufferVisibleHINT = { fg = p.waveAqua2, bg = pill_visible },

                    BufferInactive = { fg = p.fujiGray, bg = pill_inactive },
                    BufferInactiveIndex = { fg = p.sumiInk6, bg = pill_inactive },
                    BufferInactiveNumber = { fg = p.sumiInk6, bg = pill_inactive },
                    BufferInactiveMod = { fg = p.autumnYellow, bg = pill_inactive },
                    BufferInactiveModBtn = { fg = p.autumnYellow, bg = pill_inactive },
                    BufferInactiveIcon = { bg = pill_inactive },
                    BufferInactiveBtn = { fg = p.sumiInk6, bg = pill_inactive },
                    BufferInactivePin = { fg = p.dragonBlue, bg = pill_inactive },
                    BufferInactivePinBtn = { fg = p.dragonBlue, bg = pill_inactive },
                    BufferInactiveSign = { fg = pill_inactive, bg = "NONE" },
                    BufferInactiveSignRight = { fg = pill_inactive, bg = "NONE" },
                    BufferInactiveERROR = { fg = p.samuraiRed, bg = pill_inactive },
                    BufferInactiveWARN = { fg = p.surimiOrange, bg = pill_inactive },
                    BufferInactiveINFO = { fg = p.springBlue, bg = pill_inactive },
                    BufferInactiveHINT = { fg = p.waveAqua2, bg = pill_inactive },
                    BufferInactiveADDED = { fg = p.autumnGreen, bg = pill_inactive },
                    BufferInactiveCHANGED = { fg = p.autumnYellow, bg = pill_inactive },
                    BufferInactiveDELETED = { fg = p.autumnRed, bg = pill_inactive },

                    -- Diagnostics (red bug, orange !, bluish i, teal hint)
                    DiagnosticError = { fg = p.samuraiRed },
                    DiagnosticSignError = { fg = p.samuraiRed, bg = "NONE" },
                    DiagnosticWarn = { fg = p.surimiOrange },
                    DiagnosticSignWarn = { fg = p.surimiOrange, bg = "NONE" },
                    DiagnosticInfo = { fg = p.springBlue },
                    DiagnosticSignInfo = { fg = p.springBlue, bg = "NONE" },
                    DiagnosticHint = { fg = p.waveAqua2 },
                    DiagnosticSignHint = { fg = p.waveAqua2, bg = "NONE" },
                }
            end,
        })
        vim.cmd.colorscheme("kanagawa-dragon")
    end,
}
