-- ~/.config/nvim/lua/plugins/mini-files.lua
return {
  {
    "nvim-mini/mini.files",
    opts = {
      -- Options for mini.files
      options = {
        -- Set to true to make mini.files the default explorer if you want
        use_as_default_explorer = true,
      },
      windows = {
        preview = true, -- Enable preview of files/directories
        width_focus = 30, -- Width of focused window
        width_preview = 50, -- Width of preview window
      },
    },
    keys = {
      -- Override default keymaps and set new ones
      {
        "-",
        function()
          require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
        end,
        desc = "Open mini.files",
      },
      {
        "_",
        function()
          require("mini.files").open(vim.uv.cwd(), true)
        end,
        desc = "Open mini.files (cwd)",
      },
    },
    config = function(_, opts)
      require("mini.files").setup(opts)

      -- Function to toggle hidden files
      local show_dotfiles = true
      local filter_show = function(fs_entry)
        return true
      end
      local filter_hide = function(fs_entry)
        return not vim.startswith(fs_entry.name, ".")
      end

      local toggle_dotfiles = function()
        show_dotfiles = not show_dotfiles
        local new_filter = show_dotfiles and filter_show or filter_hide
        require("mini.files").refresh({ content = { filter = new_filter } })
      end

      -- Autocmd to set the '.' keymap in mini.files buffer
      vim.api.nvim_create_autocmd("User", {
        pattern = "MiniFilesBufferCreate",
        callback = function(args)
          local buf_id = args.data.buf_id
          vim.keymap.set("n", ".", toggle_dotfiles, {
            buffer = buf_id,
            desc = "Toggle hidden files",
          })
        end,
      })
    end,
  },
}
