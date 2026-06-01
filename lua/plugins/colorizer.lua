return {
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPre", -- Se dispara solo al abrir archivos para no ralentizar el arranque
    opts = {
      user_default_options = {
        mode = "virtualtext", -- Alternativas: "foreground", "virtualtext"
        names = false, -- Evita colorear palabras en inglés (ej. "red", "blue")
        tailwind = true,
      },
    },
  },
}
