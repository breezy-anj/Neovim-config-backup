return {
  "neovim/nvim-lspconfig",
  -- ... other configuration ...
  opts = {
    inlay_hints = {
      enabled = false, -- Set this to false to disable inlay hints
    },
    diagnostics = {
      virtual_text = {
        severity = {
          min = vim.diagnostic.severity.WARN, -- Change this from INFO or HINT
        },
      },
      signs = {
        severity = {
          min = vim.diagnostic.severity.WARN, -- Change this
        },
      },
      -- ...
    },
    -- ...
  },
}
