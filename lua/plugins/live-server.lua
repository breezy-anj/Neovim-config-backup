return {
  {
    "LazyVim/LazyVim",
    opts = {},
    keys = {
      {
        "<leader>ux",
        function()
          local dir = vim.fn.expand("%:p:h")
          local file = vim.fn.expand("%:t")

          -- Kill existing server if running
          if _G.live_server_job_id then
            vim.fn.jobstop(_G.live_server_job_id)
          end

          -- browser-sync start:
          -- --server: static server
          -- --files: watch for changes to reload
          -- --index: explicitly set the file to open
          local cmd =
            string.format("browser-sync start --server '%s' --files '%s' --index '%s' --no-notify", dir, dir, file)

          _G.live_server_job_id = vim.fn.jobstart(cmd, {
            detach = true,
            on_exit = function()
              _G.live_server_job_id = nil
            end,
          })

          vim.notify("Live Server Started: " .. file, vim.log.levels.INFO)
        end,
        desc = "Start Real Live Server",
      },
      {
        "<leader>us",
        function()
          if _G.live_server_job_id then
            vim.fn.jobstop(_G.live_server_job_id)
            _G.live_server_job_id = nil
            vim.notify("Live Server Stopped", vim.log.levels.INFO)
          end
        end,
        desc = "Stop Live Server",
      },
    },
  },
}
