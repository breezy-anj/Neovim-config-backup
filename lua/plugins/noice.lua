return {
  "folke/noice.nvim",
  opts = {
    -- You might already have some opts here. Add/modify the 'routes' table.
    routes = {
      {
        filter = {
          event = "lsp",
          kind = "progress",
          -- Optionally, filter by client (e.g., "jdtls") if you only want to hide JDTLS messages
          -- cond = function(message)
          --   local client = vim.tbl_get(message.opts, "progress", "client")
          --   return client == "jdtls"
          -- end,
          -- You can also filter by message content if needed
          -- cond = function(message)
          --   local content = vim.tbl_get(message.opts, "progress", "message")
          --   return string.find(content or "", "Validate") or string.find(content or "", "Publish")
          -- end,
        },
        opts = {
          skip = true, -- This tells Noice to skip displaying these messages
        },
      },
    },
    -- Other noice options...
  },
}
