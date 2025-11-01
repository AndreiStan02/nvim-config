return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons", -- optional, but recommended
  },
  lazy = false, -- neo-tree will lazily load itself
  config = function()
    vim.keymap.set('n', '<leader>n', ':Neotree filesystem reveal left<CR>', {})
    require("neo-tree").setup({
      filesystem = {
        filtered_items = {
          visible = true,        -- Asegúrate de que esto esté en true
          hide_dotfiles = false, -- << ESTA ES LA LÍNEA CLAVE
          hide_hidden = false,   -- << ESTA TAMBIÉN ES IMPORTANTE
        }
      }
      -- Aquí puedes añadir más configuraciones de neotree si quieres
    })
  end
}
