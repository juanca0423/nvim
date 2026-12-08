# 🛠️ Mi Configuración Neovim

Una configuración personalizada de [LazyVim](https://github.com/LazyVim/LazyVim) con mis plugins y ajustes favoritos

**Lenguaje:** Español • **Sistema:** Windows/macOS/Linux

## 📋 Descripción

Esta es mi configuración personal de Neovim, basada en [LazyVim](https://github.com/LazyVim/LazyVim). Incluye

- **Tema Catppuccin** (mocha) 🍫
- **Dashboard inteligente** con Snacks.nvim 📊
- **Plugins** esenciales para desarrollo
- **Atajos de teclado** optimizados
- **Configuración** específica para Windows

## 🚀 Instalación Rápida

La forma más fácil de recrear este reposo:

```powershell
# 1. Clona el repositorio
git clone https://github.com/tu-usuario/tu-repo.git ~/.config/nvim

# 2. Inicia Neovim (automatizará la instalación)
nvim
```

### Instalación manual paso a paso

```powershell
# Clonar repositorio
git clone https://github.com/tu-usuario/tu-repo.git ~/.config/nvim

# Entrar y iniciar
cd ~/.config/nvim
nvim
```

Al primer inicio, se instalarán automáticamente:

- Lazy.nvim (gestor de plugins)
- Todos los plugins especificados
- Tema Catppuccin
- Configuración del dashboard

## ⚙️ Estructura

`lazyvim/
├── lua/config/    # Configuración personal
│   ├── autocmds.lua
│   ├── keymaps.lua
│   ├── lazy.lua
│   ├── options.lua
│   └── missnippets.lua
├── lua/plugins/   # Plugins configurados
│   ├── bufferline.lua
│   ├── catpuccin.lua
│   ├── cmp.lua
│   ├── colors.lua
│   ├── conform.lua
│   ├── dadbod.lua
│   ├── dap.lua
│   └── 20 más...
├── init.lua       # Punto de entrada
└── README.md      # Este archivo`

## 🛠️ Plugins Destacados

| Plugin                          | Descripción                     |
| ------------------------------- | ------------------------------- |
| `catppuccin/nvim`               | Tema visual mocha 🍫            |
| `folke/snacks.nvim`             | Dashboard, terminal, utilidades |
| `nvim-lualine/lualine.nvim`     | Línea de estado                 |
| `nvim-telescope/telescope.nvim` | Buscador de archivos            |
| `windwp/nvim-autopairs`         | Auto-cierre de paréntesis       |
| `VonHeikemen/lsp.nvim`          | Configuración LSP               |
| `folke/which-key.nvim`          | Atajos interactivos             |

## ⌨️ Atajos Principales

| Atajo       | Acción           |
| ----------- | ---------------- |
| `<líder>f`  | Buscar archivo   |
| `<líder>g`  | LazyGit          |
| `<líder>l`  | Menú Lazy        |
| `<líder>bd` | Eliminar buffer  |
| `<líder>cf` | Formatear código |
| `<líder>ur` | Limpiar búsqueda |
| `<líder>gg` | Lazygit          |

## 🐛 Solución de Problemas en Windows

Si estás en Windows y tienes problemas:

1. **Shell no encontrado**: Asegúrate de tener PowerShell o Git Bash instalado
1. **Codificación UTF-8**: El `init.lua` configura automáticamente la codificación UTF-8
1. **Lazygit**: Instala [Lazygit](https://github.com/jesseduffield/lazygit) y asegúrate de que esté en tu PATH

## 📦 Script de Instalación Automatizada

```powershell
# Ejecutar como Admin para configurar todo automáticamente
function Install-MiNeovim {
    git clone https://github.com/tu-usuario/tu-repo.git $env:USERPROFILE\AppData\Local\nvim
    nvim --headless +Lazy! +qa
    Write-Host "¡Instalación completada! 🎉"
}
Install-MiNeovim
```

---

**Hecho con ❤️ y ☕ usando LazyVim**

_Abre `nvim` y ejecuta `:Lazy` para gestionar plugins, o `:LazyExtras` para extras de LazyVim
