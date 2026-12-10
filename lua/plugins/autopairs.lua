-- lua/plugins/autopairs.lua
-- Note: blink.cmp handles auto-brackets on completion natively, so no nvim-cmp hook is needed.
return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
}
