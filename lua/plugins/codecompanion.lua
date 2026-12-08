return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    adapters = {
      ollama_local = function()
        return require("codecompanion.adapters").extend("ollama", {
          name = "ollama_local",
          url = "http://localhost:11434",
          model = "qwen2.5-coder:1.5b", -- O "qwen2.5-coder:1.5b"
        })
      end,
    },
    strategies = {
      -- Configurar para sugerencias en línea (ghost text)
      inline = {
        adapter = "ollama_local",
      },
    },
  },
  keys = {
    -- Atajos para aceptar/rechazar sugerencias
    { "<Tab>", desc = "Aceptar sugerencia" },
    { "<Esc>", desc = "Rechazar sugerencia" },
  },
}
