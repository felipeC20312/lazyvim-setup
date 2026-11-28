return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    opts.dashboard = { enabled = false }

    opts.image = vim.tbl_deep_extend("force", opts.image or {}, {
      enabled = true,
      doc = {
        enabled = false,
      },
    })

    opts.explorer = vim.tbl_deep_extend("force", opts.explorer or {}, {
      enabled = true,
    })

    opts.picker = vim.tbl_deep_extend("force", opts.picker or {}, {
      enabled = true,
    })
  end,
}
