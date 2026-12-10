return {
    "rcarriga/nvim-notify",
    config = function()
        local notify = require("notify")
        notify.setup({
            background_colour = "#000000", -- required for transparent colorschemes
            render = "wrapped-compact",
            stages = "fade_in_slide_out",
            timeout = 3000,
            max_width = 60,
        })
        vim.notify = notify
    end,
}
