-- File: ~/.config/nvim/lua/plugins/autosave.lua

return {
  -- === Auto-Save Plugin Configuration (Silent with Harpoon Fix & Invalid Buffer ID Fix) ===
  {
    "Pocco81/auto-save.nvim",
    lazy = false,
    opts = {
      debounce_delay = 500,
      execution_message = {
        enabled = true,
        message = function()
          return ""
        end,
      },
      trigger_events = { "InsertLeave", "TextChanged" },

      -- === ENHANCED FIX for HARPOON and "Invalid Buffer ID" errors ===
      -- This 'condition' function is crucial. It ensures auto-save only acts
      -- on valid, relevant, and modifiable buffers.
      condition = function(bufnr) -- Renamed 'buf' to 'bufnr' for clarity (it's a buffer number)
        -- *** FIRST AND FOREMOST: Check if the buffer is still valid ***
        -- This directly addresses the "Invalid buffer id" error.
        if not vim.api.nvim_buf_is_valid(bufnr) then
          return false -- If the buffer is no longer valid, do not try to process it.
        end

        -- Now, proceed with checking other buffer properties for valid buffers.
        local filetype = vim.fn.getbufvar(bufnr, "&filetype")
        local buftype = vim.fn.getbufvar(bufnr, "&buftype")

        -- Exclude Harpoon's quick menu buffer.
        if filetype == "harpoon" then
          return false
        end

        -- Exclude other common special buffers that shouldn't be saved.
        -- 'terminal': For terminal buffers
        -- 'nofile': Buffers not associated with a file (e.g., `:help` or plugin UIs)
        -- 'help': Help documentation buffers
        -- 'quickfix': Quickfix/location list windows
        -- 'prompt': Prompt buffers (e.g., from `input()`)
        -- 'lazy': LazyVim's own UI buffers
        if vim.list_contains({ "terminal", "nofile", "help", "quickfix", "prompt", "lazy", "harpoon" }, buftype) then
          return false
        end

        -- Ensure the buffer is modifiable (not read-only).
        -- If it's read-only, we shouldn't attempt to save it.
        -- 'modifiable' is a buffer option, use vim.api.nvim_buf_get_option.
        if not vim.api.nvim_buf_get_option(bufnr, "modifiable") then
          return false
        end

        -- If none of the above conditions returned 'false', then it's okay to auto-save.
        return true
      end,
      -- === END ENHANCED FIX ===

      -- Optional: Set to `true` to write all modified buffers.
      -- write_all_buffers = false,
    },
    keys = {
      { "<leader>uv", "<cmd>ASToggle<CR>", desc = "Toggle AutoSave" },
    },
  },
}

-- haah this is a comment
