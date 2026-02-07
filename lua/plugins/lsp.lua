return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers.gopls = vim.tbl_deep_extend("force", opts.servers.gopls or {}, {
        settings = {
          gopls = {
            staticcheck = false,
            analyses = {
              ST1000 = false,
            },
          },
        },
      })
    end,
  },
}
