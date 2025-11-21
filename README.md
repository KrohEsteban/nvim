# Configuración Cursor + Neovim

Este repositorio contiene la configuración para usar Neovim con la extensión de Cursor, organizada de manera modular y fácil de mantener mediante symlinks.

## Estructura del Repositorio

```
├── nvim/
│   ├── init.lua          # Configuración principal de Neovim
│   └── lua/              # Módulos Lua adicionales (plugins, configuraciones)
├── cursor/
│   └── settings.json     # Configuración de la extensión Neovim para Cursor
├── .gitignore
├── install.sh            # Script de instalación automática
├── SHORTCUTS.md          # Referencia rápida de atajos de teclado
└── README.md
```

## Instalación en Fedora

### 1. Instalar Neovim

```bash
# Instalar Neovim desde los repositorios oficiales
sudo dnf install -y neovim

# Instalar dependencias útiles para Neovim
sudo dnf install -y python3-neovim xclip xsel

# Verificar la instalación
nvim --version
```

### 2. Instalar la extensión Neovim en Cursor

1. Abre Cursor
2. Ve a Extensions (Ctrl+Shift+X)
3. Busca "Neovim" (por vscode-neovim)
4. Instala la extensión

### 3. Crear Symlinks

Usa el script de instalación incluido:

```bash
# Desde el directorio del repositorio
./install.sh
```

El script:
- Detecta automáticamente la ubicación de Cursor
- Crea backups de configuraciones existentes
- Crea los symlinks necesarios para Neovim y Cursor


## Conflictos Comunes y Soluciones

### 1. Conflictos de Keybindings

**Problema**: Algunos atajos de teclado de Cursor pueden interferir con los de Neovim.

**Solución**:
- En `cursor/settings.json`, desactiva keybindings conflictivos:
  ```json
  {
    "vscode-neovim.useCtrlKeys": true,
    "vscode-neovim.useCtrlKeysInsertMode": false
  }
  ```
- Revisa los keybindings de Cursor en `File > Preferences > Keyboard Shortcuts`
- Desactiva o modifica los que entren en conflicto con Neovim (como `Ctrl+P`, `Ctrl+F`, etc.)

### 2. Problemas con el Clipboard

**Problema**: No puedes copiar/pegar entre Neovim y otras aplicaciones.

**Solución**:
- Instala `xclip` o `xsel`:
  ```bash
  sudo dnf install -y xclip xsel
  ```
- Verifica que Neovim tenga acceso al clipboard:
  ```bash
  nvim --version | grep clipboard
  ```
- Si no aparece `+clipboard`, necesitas instalar Neovim con soporte de clipboard (generalmente desde los repositorios oficiales de Fedora ya lo incluye)

### 3. Variables de Entorno

**Problema**: Neovim no encuentra variables de entorno configuradas en `.bashrc`.

**Solución**:
- Asegúrate de que las variables estén en `.bashrc` o `.bash_profile`
- Si usas Cursor, puede que necesites reiniciar Cursor después de cambiar variables de entorno
- Considera usar `~/.pam_environment` o `~/.config/environment.d/` para variables de sistema

### 4. Plugins que Causan Problemas

**Problema**: Algunos plugins de Neovim pueden no funcionar bien dentro de Cursor.

**Solución**:
- Plugins de terminal integrado pueden tener problemas
- Plugins que dependen de características específicas del terminal pueden fallar
- Prueba plugins uno por uno para identificar cuáles causan problemas
- Considera usar un plugin manager como `lazy.nvim` o `packer.nvim` para facilitar la gestión

### 5. Configuración del Terminal Integrado

**Problema**: El terminal integrado de Cursor puede tener problemas con Neovim.

**Solución**:
- En `cursor/settings.json`, ajusta:
  ```json
  {
    "vscode-neovim.useWsl": false,
    "terminal.integrated.shellIntegration.enabled": true
  }
  ```
- Si usas WSL, configura `"vscode-neovim.useWsl": true`

### 6. Rendimiento Lento

**Problema**: Neovim se siente lento dentro de Cursor.

**Solución**:
- Habilita el modo fork en `cursor/settings.json`:
  ```json
  {
    "vscode-neovim.neovimUseFork": true
  }
  ```
- Reduce plugins innecesarios
- Ajusta `updatetime` en `nvim/init.lua`:
  ```lua
  vim.opt.updatetime = 50  -- o un valor mayor si es necesario
  ```

### 7. Archivos de Configuración Duplicados

**Problema**: Tienes configuraciones en múltiples lugares.

**Solución**:
- Verifica que los symlinks estén correctos:
  ```bash
  ls -la ~/.config/nvim/init.lua
  ls -la ~/.config/Cursor/User/settings.json
  ```
- Si no son symlinks, elimínalos y vuelve a crearlos
- Asegúrate de no tener `init.vim` y `init.lua` al mismo tiempo (Neovim prioriza `init.lua`)

### 8. La Extensión Neovim No Se Activa

**Problema**: La extensión de Neovim no funciona en Cursor.

**Solución**:
- Verifica que Neovim esté instalado y en el PATH:
  ```bash
  which nvim
  nvim --version
  ```
- Verifica la ruta en `cursor/settings.json`:
  ```json
  {
    "vscode-neovim.neovimExecutablePaths.linux": "nvim"
  }
  ```
- Si Neovim está en una ubicación no estándar, usa la ruta completa
- Reinicia Cursor después de cambiar la configuración

## Verificación de la Configuración

### Verificar Symlinks

```bash
# Verificar symlink de Neovim
ls -la ~/.config/nvim/init.lua

# Verificar symlink de Cursor
ls -la ~/.config/Cursor/User/settings.json
# o
ls -la ~/.config/cursor/User/settings.json
```

### Probar Neovim

```bash
# Abrir Neovim y verificar que carga la configuración
nvim

# Dentro de Neovim, ejecuta:
# :checkhealth
```

### Probar en Cursor

1. Abre Cursor
2. Abre cualquier archivo
3. Presiona `Esc` para entrar en modo normal de Neovim
4. Prueba comandos básicos como `:w`, `:q`, movimientos con `hjkl`

## Mantenimiento

### Actualizar Configuración

1. Edita los archivos en este repositorio
2. Los cambios se reflejarán automáticamente gracias a los symlinks
3. Puede que necesites recargar Neovim (`:source ~/.config/nvim/init.lua`) o reiniciar Cursor

### Agregar Plugins

Los plugins de Neovim se pueden configurar en `nvim/lua/`. Por ejemplo:

- `nvim/lua/plugins.lua` - Definición de plugins
- `nvim/lua/config.lua` - Configuraciones adicionales
- `nvim/lua/keymaps.lua` - Keybindings personalizados

### Versionado

Este repositorio está diseñado para ser versionado con Git. Los archivos temporales y de runtime están en `.gitignore`.

## Referencia de Atajos

Para una referencia rápida de todos los atajos de teclado configurados, consulta [SHORTCUTS.md](SHORTCUTS.md). Este archivo incluye:

- Atajos de navegación básicos
- Atajos de edición
- Atajos personalizados configurados en `init.lua`
- Comandos útiles
- Consejos para usar Neovim en Cursor

## Recursos Adicionales

- [Documentación de Neovim](https://neovim.io/doc/)
- [Extensión vscode-neovim](https://github.com/vscode-neovim/vscode-neovim)
- [Documentación de Cursor](https://cursor.sh/docs)

## Licencia

Este repositorio contiene configuraciones personales. Siéntete libre de usarlo como base para tu propia configuración.
