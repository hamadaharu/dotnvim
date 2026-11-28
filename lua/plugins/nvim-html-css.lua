return {
  "Jezda1337/nvim-html-css",
  ft = { 
    "html", "css",
    "htmldjango", "typescriptreact", "javascriptreact",
    "erb", "svelte", "vue", "blade", "php", "templ", "astro",
  },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    enable_on = {
      "html",
      "htmldjango",
      "tsx",
      "jsx",
      "erb",
      "svelte",
      "vue",
      "blade",
      "php",
      "templ",
      "astro",
    },
    handlers = {
      definition = {
        bind = "gd"
      },
      hover = {
        bind = "K",
        wrap = true,
        border = "none",
        position = "cursor",
      },
    },
    documentation = {
      auto_show = true,
    },
  },
}
