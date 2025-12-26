return {
  {
    "nvim-mini/mini.surround",
    version = false,
    config = function()
      require("mini.surround").setup()
    end,
  },
  {
    "nvim-mini/mini.comment",
    version = false,
    config = function()
      require("mini.comment").setup()
    end,
  },
  {
    "nvim-mini/mini.files",
    version = false,
    opts = {
      windows = {
        preview = true,
        width_preview = 60,
      },
    },
    keys = {
      {
        "-",
        function()
          require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
        end,
        desc = "Mini Files",
      },
    },
  },
  {
    "nvim-mini/mini.pick",
    version = false,
    config = function()
      require("mini.pick").setup()
    end,
    keys = {
      {
        "<leader>pf",
        function()
          require("mini.pick").builtin.files()
        end,
        desc = "Pick Files (mini)",
      },
      {
        "<leader>pg",
        function()
          require("mini.pick").builtin.grep_live()
        end,
        desc = "Grep Live (mini)",
      },
    },
  },
  {
    "nvim-mini/mini.bufremove",
    version = false,
    config = function()
      require("mini.bufremove").setup()
    end,
    keys = {
      {
        "<leader>bd",
        function()
          require("mini.bufremove").delete(0, false)
        end,
        desc = "Delete Buffer",
      },
      {
        "<leader>bD",
        function()
          require("mini.bufremove").delete(0, true)
        end,
        desc = "Delete Buffer (force)",
      },
    },
  },
}
