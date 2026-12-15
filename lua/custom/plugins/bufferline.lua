return {
  "akinsho/bufferline.nvim",
  version = "*",
  config = function()
    require("bufferline").setup({
      options = {
        show_buffer_icons = false,
        show_buffer_close_icons = false,
        show_close_icon = false,
        show_tab_indicators = true,

        -- tab_size = 20,
        max_name_length = 15,
        max_prefix_length = 15,

        tab_position = "top",

        mappings = true,
        mode = "buffers",

        separator_style = { "", "" },
        indicator = { style = "none" },
        -- enforce_regular_tabs = false,
        always_show_bufferline = false,
        auto_toggle_bufferline = false,
        custom_filter = function(buf_number)
          local is_empty_unnamed = vim.api.nvim_buf_get_name(buf_number) == ""
            and vim.api.nvim_buf_line_count(buf_number) == 1
            and vim.api.nvim_buf_get_lines(buf_number, 0, 1, false)[1] == ""
            and not vim.bo[buf_number].modified
            and vim.bo[buf_number].buftype == ""

          return not is_empty_unnamed
        end,
      },
    })

    -- Bufferline's own auto-toggle counts only buffers, so with scope.nvim the bar
    -- disappears in a tab with a single buffer and takes the tab indicators with it
    local update_scheduled = false

    local function update_tabline_visibility()
      update_scheduled = false

      local buffer_count = #vim.fn.getbufinfo({ buflisted = 1 })
      local tab_count = vim.fn.tabpagenr("$")
      local status = (buffer_count > 1 or tab_count > 1) and 2 or 0

      if vim.o.showtabline ~= status then
        vim.o.showtabline = status
      end
    end

    vim.api.nvim_create_autocmd({ "VimEnter", "BufAdd", "BufDelete", "TabEnter", "TabClosed" }, {
      group = vim.api.nvim_create_augroup("BufferlineVisibility", { clear = true }),
      -- Deferred so scope.nvim and buffer deletion update buflisted first.
      -- scope.nvim fires BufAdd/BufDelete for every buffer on tab switch, so one update is enough.
      callback = function()
        if update_scheduled then
          return
        end

        update_scheduled = true
        vim.schedule(update_tabline_visibility)
      end,
    })

    vim.keymap.set("n", "H", "<cmd>BufferLineCyclePrev<cr>")
    vim.keymap.set("n", "L", "<cmd>BufferLineCycleNext<cr>")
    vim.keymap.set("n", "<A-h>", "<cmd>BufferLineMovePrev<cr>")
    vim.keymap.set("n", "<A-l>", "<cmd>BufferLineMoveNext<cr>")
  end,
}
