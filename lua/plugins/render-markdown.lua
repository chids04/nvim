-- Render Markdown directly in the buffer. The toggle key also lazy-loads the
-- plugin when first pressed in a Markdown buffer.
return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {},
  keys = {
    {
      "<leader>um",
      function()
        require("render-markdown").toggle()
      end,
      ft = "markdown",
      desc = "Toggle markdown render",
    },
  },
}
