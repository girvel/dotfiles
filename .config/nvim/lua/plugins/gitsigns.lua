return {
  "lewis6991/gitsigns.nvim",
  opts = {
    on_attach = function(buf)
      local gitsigns = require("gitsigns")

      Api.rumap("n", "]g", function()
        gitsigns.nav_hunk("next")
      end, {buffer = buf, desc = "Gitsigns: go to next hunk"})

      Api.rumap("n", "[g", function()
        gitsigns.nav_hunk("prev")
      end, {buffer = buf, desc = "Gitsigns: go to prev hunk"})

      Api.rumap("n", "<leader>gd", function()
        gitsigns.diffthis()
      end, {buffer = buf, desc = "Gitsigns: diff this"})
    end,
  },
  config = function(_, opts)
    local gitsigns = require("gitsigns")
    gitsigns.setup(opts)

    -- gitsigns' refresh does not work by default
    vim.api.nvim_create_autocmd({"FocusGained", "BufEnter"}, {
      pattern = "*",
      callback = function(args)
        vim.schedule(function()
          gitsigns.detach(args.buf)
          gitsigns.attach(args.buf)
        end)
      end,
    })
  end,
}
