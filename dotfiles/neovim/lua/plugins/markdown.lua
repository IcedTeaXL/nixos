return {
  -- Draws headings, lists, tables, and code blocks in the Markdown buffer.
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  ft = "markdown",
  keys = {
    { "<leader>m", "<cmd>RenderMarkdown buf_toggle<CR>", desc = "Toggle markdown formatting" },
  },
  opts = {},
}
