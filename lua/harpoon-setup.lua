require("harpoon").setup({
    menu = {
        width = math.floor(vim.api.nvim_win_get_width(0) * 0.9),
    },
    settings = {
        save_on_toggle = false,
        sync_on_ui_close = false,
        key = function()
            return vim.loop.cwd()
        end,
    },
})

require("telescope").load_extension('harpoon')
