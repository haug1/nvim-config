require("haug1.core.options")
require("haug1.core.keymaps")
require("haug1.core.autocmds")
require("haug1.core.lazy")
require("lazy").setup({
  spec = {
    { import = "haug1.plugins" },
    { import = "haug1.plugins.lspconfig" },
  },
  git = {
    -- Bursts of GitHub SSH fetches time out on caldera.
    throttle = {
      enabled = vim.uv.os_gethostname() == "caldera",
      rate = 1,
      duration = 1000,
    },
  },
  change_detection = {
    enabled = true,
    notify = false,
  },
})
