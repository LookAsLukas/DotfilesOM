require("catppuccin").setup {
    color_overrides = {
        all = {},
        latte = {},
        frappe = {},
        macchiato = {},
        mocha = {
            surface1 = "#5c5e70",
        },
    }
}

vim.cmd.colorscheme("catppuccin-mocha")
