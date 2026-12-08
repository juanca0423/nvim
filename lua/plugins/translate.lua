return {
  "uga-rosa/translate.nvim",
  -- CORRECCIÓN: Decirle a Lazy que cargue el plugin al presionar estos atajos
  keys = {
    { "<leader>te", mode = "n" },
    { "<leader>tv", mode = "v" },
    { "<leader>ti", mode = "v" },
    { "<leader>tn", mode = "v" },
  },
  config = function()
    require("translate").setup({
      default = {
        command = "google",
        output = "floating",
      },
    })

    -- 1. Modo Normal: Ventana flotante
    vim.keymap.set("n", "<leader>te", "<cmd>Translate es<CR>", { silent = true, desc = "Traducir palabra (Flotante)" })

    -- 2. Modo Visual: Ventana flotante
    vim.keymap.set(
      "v",
      "<leader>tv",
      "<cmd>Translate es<CR>",
      { silent = true, desc = "Traducir selección (Flotante)" }
    )

    -- 3. Modo Visual: Reemplazar el texto original
    vim.keymap.set(
      "v",
      "<leader>ti",
      "<cmd>Translate es -output=replace<CR>",
      { silent = true, desc = "Reemplazar selección" }
    )

    -- 4. NUEVO - Modo Visual: Insertar la traducción en la línea de abajo
    vim.keymap.set(
      "v",
      "<leader>tn",
      "<cmd>Translate es -output=insert<CR>",
      { silent = true, desc = "Insertar traducción abajo" }
    )
  end,
}
