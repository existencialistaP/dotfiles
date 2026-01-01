return {
  { "rose-pine/neovim", name = "rose-pine" },


  {
    "zaldih/themery.nvim",
    lazy = false,
    config = function()
      require("themery").setup({
        themes = { "rose-pine" }, -- Your list of installed colorschemes.
        livePreview = true,       -- Apply theme while picking. Default to true.
      })
    end
  }
}
