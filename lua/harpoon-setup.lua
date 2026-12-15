local function shorten_path(path)
    -- /home/user/project/src/file.lua -> /h/u/p/s/file.lua
    -- tapi nama file tetep utuh, cuma foldernya yang disingkat
    local parts = vim.split(path, "/", { plain = true })
    -- parts terakhir = nama file, jangan disingkat
    for i = 1, #parts - 1 do
        if #parts[i] > 0 and parts[i] ~= "." then
            parts[i] = parts[i]:sub(1, 1)
        end
    end
    return table.concat(parts, "/")
end

require("harpoon").setup({
    settings = {
        save_on_toggle = true,
        sync_on_ui_close = true,
    },
    default = {
        display = function(list_item)
            local max_len = 35
            local path = list_item.value
            if #path > max_len then
                return "..." .. path:sub(-(max_len - 3))
            end
            return path
        end,
    }
})

require("telescope").load_extension('harpoon')
