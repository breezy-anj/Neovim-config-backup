-- This file defines the configuration for the 'CRAG666/code_runner.nvim' plugin.
-- It ensures all specified languages are supported and executes them
-- from the file's directory ($dir) for reliable path resolution.

return {
  {
    "CRAG666/code_runner.nvim",
    dependencies = { "akinsho/toggleterm.nvim" },
    ft = { "c", "cpp", "java", "python", "lua", "javascript", "go", "typescript" },

    config = function()
      require("code_runner").setup({
        filetype = {
          java = {
            "cd $dir &&",
            "javac $fileName &&",
            "java $fileNameWithoutExt",
          },
          c = {
            "cd $dir &&",
            "gcc $fileName -o a.out &&",
            "./a.out",
          },
          cpp = {
            "cd $dir &&",
            "g++ $fileName -o a.out &&",
            "./a.out",
          },
          python = {
            "cd $dir &&",
            "python3 $fileName",
          },
          lua = {
            "cd $dir &&",
            "lua $fileName",
          },
          javascript = {
            "cd $dir &&",
            "node $fileName",
          },
          go = {
            "cd $dir &&",
            "go run $fileName",
          },
          typescript = {
            "cd $dir &&",
            "npx tsx $fileName",
          },
        },

        -- Configure the terminal split to open horizontally at the bottom
        term = {
          position = "botright",
          size = 10,
        },
      })

      -- Keybinding to run the code (using <leader>r)
      vim.keymap.set("n", "<leader>r", "<cmd>RunCode<CR>", { desc = "Run Current File" })
    end,
  },
}
