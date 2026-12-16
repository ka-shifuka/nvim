local map = vim.keymap.set

map("n", "<S-o>", ":Oil<cr>")
map("n", "<S-i>", ":CocList extensions<cr>")
map("n", "th", ":Telescope harpoon marks<cr>")
map("n", "r", ":redraw<cr> :noh<cr>")
map("n", "<C-c>", "<ESC>")
map("x", "<C-c>", "<ESC>")

map("n", "<leader>v", ":Format<cr>")
map("n", "<leader>j", ":Telescope find_files<cr>")
map("v", "p", "P")

-- Harpoon
-- map("n", "<leader>m", ":lua require(\"harpoon.mark\").add_file()<cr>")
-- map("n", "<leader>h", ":lua require(\"harpoon.ui\").toggle_quick_menu()<cr>")
-- map("n", "<leader>o", ":lua require(\"harpoon.ui\").select_menu_item()<cr>")
-- map("n", "<leader>n", ":lua require(\"harpoon.ui\").nav_next()<cr>")
-- map("n", "<leader>b", ":lua require(\"harpoon.ui\").nav_prev()<cr>")

local harpoon = require("harpoon")

harpoon:extend({
    UI_CREATE = function(cx)
        local list = harpoon:list()
        local current_file = vim.api.nvim_buf_get_name(0)

        for i, item in ipairs(list.items) do
            if item.value == current_file then
                vim.api.nvim_win_set_cursor(cx.win_id, { i, 0 })
                break
            end
        end
    end,
})

local extensions = require("harpoon.extensions");
harpoon:extend(extensions.builtins.navigate_with_number());
harpoon:extend(extensions.builtins.highlight_current_file())

map("n", "<leader>m", function() harpoon:list():add() end)
map("n", "<leader>h", function()
    harpoon.ui:toggle_quick_menu(harpoon:list(), {
        ui_width_ratio = 0.7,
    })
end, {})
map("n", "<leader>o", function() harpoon.ui:select_menu_item() end)
map("n", "<leader>n", function() harpoon:list():prev() end)
map("n", "<leader>b", function() harpoon:list():next() end)
map("n", "<leader>u", function()
    vim.cmd.UndotreeToggle()
    vim.cmd.UndotreeFocus()
end)

map("i", "<C-k>", "/***/ <Left><Left><Left>")
map("n", "<leader>d", "\"_d")
map("x", "<leader>d", "\"_d")
map("n", "<leader>y", "\"y")
map("x", "<leader>y", "\"y")
map("n", "<leader>p", "\"p")
map("x", "<leader>p", "\"p")
map("n", "x", "\"_x")
map("n", "j", "gj")
map("n", "k", "gk")

map("n", "<C-j>", "10gj")
map("n", "<C-k>", "10gk")
map("v", "<C-j>", "10gj")
map("v", "<C-k>", "10gk")

local is_number_mode = true
local function change_number_mode()
    if is_number_mode then
        vim.opt.number = false
        vim.opt.relativenumber = false
        is_number_mode = false
        return
    end
    is_number_mode = true
    vim.opt.number = true
    vim.opt.relativenumber = true
end
map("n", "<C-n>", change_number_mode)

vim.api.nvim_create_user_command("Fig", function(args)
    vim.cmd(":r!figlet -f slant " .. "\"" .. args.args .. "\"")
end, { nargs = 1 })
vim.api.nvim_create_user_command("Figsm", function(args)
    vim.cmd(":r!figlet -f smslant " .. "\"" .. args.args .. "\"")
end, { nargs = 1 })

vim.api.nvim_create_user_command("Wrap", function(_)
    vim.cmd(":set wrap")
end, { nargs = 0 })
vim.api.nvim_create_user_command("NoWrap", function(_)
    vim.cmd(":set nowrap")
end, { nargs = 0 })

vim.api.nvim_create_user_command("SOFF", function(_)
    vim.cmd(":set scrolloff=" .. SCROLL_OFF)
end, { nargs = 0 })

map("n", "<leader>kk", function()
    vim.cmd(":r!printf \"--- \"")
    vim.api.nvim_input("$")
end)

map("n", "<leader>kg", function()
    vim.cmd(":r!echo -e \"local graphics = love.graphics\"")
end)
map("n", "<leader>kp", function()
    vim.cmd(":r!echo -e \"graphics.push()\"")
    vim.cmd(":r!echo -e \"graphics.pop()\"")
end)
map("n", "<leader>kt", function()
    vim.cmd(":r!echo -e \"local m = {}\"")
    vim.cmd(":r!echo -e \"m.update = function(self,dt) end\"")
    vim.cmd(":r!echo -e \"m.draw = function(self) end\"")
end)

local function git_alias(name, git_cmd)
  vim.api.nvim_create_user_command(name, function(opts)
    local bang = opts.bang and "!" or ""
    vim.cmd("Git " .. git_cmd .. bang .. " " .. opts.args)
  end, {
    nargs = "*",
    bang = true,
    desc = "Alias for :Git " .. git_cmd,
    complete = function(arg_lead, cmd_line, cursor_pos)
      local args_part = cmd_line:sub(#name + 2) -- +2 buat spasi
      local fake_cmd_line = "Git " .. git_cmd .. " " .. args_part

      local ok, result = pcall(vim.fn["fugitive#Complete"], arg_lead, fake_cmd_line, #fake_cmd_line + 1)
      if ok then
        return result
      end
      return {}
    end,
  })
end

git_alias("Push", "push")
git_alias("Pull", "pull")
git_alias("Checkout", "checkout")
git_alias("Add", "add")
