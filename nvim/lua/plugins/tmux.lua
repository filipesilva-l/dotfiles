return {
     {
        "srithon/nvim-tmux-navigation",
        enabled = vim.env.TMUX ~= nil and vim.env.TMUX ~= '',
        config = function()
            local nvim_tmux_nav = require("nvim-tmux-navigation")

            nvim_tmux_nav.setup({})

            vim.keymap.set("n", "<C-h>", nvim_tmux_nav.NvimTmuxNavigateLeft)
            vim.keymap.set("n", "<C-j>", nvim_tmux_nav.NvimTmuxNavigateDown)
            vim.keymap.set("n", "<C-k>", nvim_tmux_nav.NvimTmuxNavigateUp)
            vim.keymap.set("n", "<C-l>", nvim_tmux_nav.NvimTmuxNavigateRight)
        end,
    },
    {
      'baggiponte/rex-navigator.nvim',
      main = 'rex-navigator',
      lazy = false,
      opts = {
          mappings = true,
          terminal = true,
          wrap = false,
      },
    }
}
