# Atajos de Teclado - Referencia Rápida

Esta es una guía rápida de los atajos de teclado configurados en Neovim y cómo usarlos con la extensión en Cursor.

## Leader Key

El leader key está configurado como **Espacio** (` `). Muchos atajos comienzan con `<leader>`.

## Modos de Neovim

- **Normal (n)**: Modo por defecto, para navegación y comandos
- **Insert (i)**: Modo de inserción de texto
- **Visual (v)**: Modo de selección de texto
- **Command (:)**: Modo de comandos

## Atajos de Navegación

| Atajo | Modo | Descripción |
|-------|------|-------------|
| `h` `j` `k` `l` | Normal | Movimiento básico (izquierda, abajo, arriba, derecha) |
| `w` | Normal | Palabra siguiente |
| `b` | Normal | Palabra anterior |
| `e` | Normal | Fin de palabra |
| `0` | Normal | Inicio de línea |
| `$` | Normal | Fin de línea |
| `gg` | Normal | Inicio del archivo |
| `G` | Normal | Fin del archivo |
| `Ctrl+d` | Normal | Bajar media pantalla (centra el cursor) |
| `Ctrl+u` | Normal | Subir media pantalla (centra el cursor) |
| `n` | Normal | Siguiente resultado de búsqueda (centra el cursor) |
| `N` | Normal | Resultado anterior de búsqueda (centra el cursor) |

## Atajos de Edición

| Atajo | Modo | Descripción |
|-------|------|-------------|
| `i` | Normal | Insertar antes del cursor |
| `a` | Normal | Insertar después del cursor |
| `I` | Normal | Insertar al inicio de la línea |
| `A` | Normal | Insertar al final de la línea |
| `o` | Normal | Nueva línea abajo |
| `O` | Normal | Nueva línea arriba |
| `x` | Normal | Eliminar carácter bajo el cursor |
| `dd` | Normal | Eliminar línea completa |
| `dw` | Normal | Eliminar palabra |
| `d$` | Normal | Eliminar hasta el final de la línea |
| `u` | Normal | Deshacer (undo) |
| `Ctrl+r` | Normal | Rehacer (redo) |
| `yy` | Normal | Copiar línea (yank) |
| `yw` | Normal | Copiar palabra |
| `p` | Normal | Pegar después del cursor |
| `P` | Normal | Pegar antes del cursor |

## Atajos Personalizados (Configurados)

| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>pv` | Normal | Abrir explorador de archivos (Netrw) |
| `<leader>y` | Normal | Copiar al portapapeles del sistema (`+y`) |
| `<leader>y` | Visual | Copiar selección al portapapeles del sistema |
| `<leader>Y` | Normal | Copiar línea al portapapeles del sistema |
| `<leader>d` | Normal | Eliminar sin copiar (black hole register) |
| `<leader>d` | Visual | Eliminar selección sin copiar |
| `<leader>p` | Visual | Pegar sobre selección (reemplaza sin copiar) |
| `<leader>f` | Normal | Formatear código (LSP format) |
| `J` | Normal | Unir línea actual con la siguiente (mantiene cursor) |
| `J` | Visual | Mover selección hacia abajo |
| `K` | Visual | Mover selección hacia arriba |
| `Q` | Normal | Deshabilitado (no hace nada) |

## Atajos de Búsqueda

| Atajo | Modo | Descripción |
|-------|------|-------------|
| `/` | Normal | Búsqueda hacia adelante |
| `?` | Normal | Búsqueda hacia atrás |
| `*` | Normal | Buscar palabra bajo el cursor hacia adelante |
| `#` | Normal | Buscar palabra bajo el cursor hacia atrás |
| `n` | Normal | Siguiente resultado |
| `N` | Normal | Resultado anterior |
| `<Esc>` | Normal | Limpiar resaltado de búsqueda |

## Atajos de Ventanas y Pestañas

| Atajo | Modo | Descripción |
|-------|------|-------------|
| `Ctrl+w h` | Normal | Mover a ventana izquierda |
| `Ctrl+w j` | Normal | Mover a ventana abajo |
| `Ctrl+w k` | Normal | Mover a ventana arriba |
| `Ctrl+w l` | Normal | Mover a ventana derecha |
| `Ctrl+w v` | Normal | Dividir ventana verticalmente |
| `Ctrl+w s` | Normal | Dividir ventana horizontalmente |
| `Ctrl+w q` | Normal | Cerrar ventana |
| `Ctrl+w =` | Normal | Igualar tamaño de ventanas |
| `:tabnew` | Command | Nueva pestaña |
| `gt` | Normal | Siguiente pestaña |
| `gT` | Normal | Pestaña anterior |

## Comandos Útiles

| Comando | Descripción |
|---------|-------------|
| `:w` | Guardar archivo |
| `:q` | Salir |
| `:wq` o `:x` | Guardar y salir |
| `:q!` | Salir sin guardar |
| `:e <archivo>` | Editar archivo |
| `:help <tema>` | Ayuda sobre un tema |
| `:set number` | Mostrar números de línea |
| `:set relativenumber` | Mostrar números relativos |
| `:noh` | Limpiar resaltado de búsqueda |

## Atajos en Cursor con Extensión Neovim

Cuando usas la extensión Neovim en Cursor, estos atajos funcionan dentro del editor:

- **Entrar en modo Neovim**: Presiona `Esc` para entrar en modo Normal
- **Salir de modo Neovim**: Presiona `i` o `a` para entrar en modo Insert
- **Comandos de Cursor**: Algunos atajos de Cursor pueden estar deshabilitados cuando estás en modo Normal de Neovim

### Conflictos Comunes

Si un atajo no funciona:
1. Verifica que estés en el modo correcto (Normal vs Insert)
2. Algunos atajos de Cursor (como `Ctrl+P` para búsqueda) pueden estar deshabilitados
3. Revisa la configuración en `cursor/settings.json` para ajustar keybindings

## Consejos Rápidos

- **Moverse rápido**: Usa `w`, `b`, `e` para moverse por palabras
- **Eliminar sin copiar**: Usa `<leader>d` en lugar de `d` si no quieres copiar
- **Copiar al portapapeles**: Usa `<leader>y` para copiar al portapapeles del sistema
- **Formatear código**: Usa `<leader>f` después de instalar un LSP
- **Búsqueda**: Usa `/` y luego `n`/`N` para navegar resultados
- **Centrar vista**: `Ctrl+d` y `Ctrl+u` automáticamente centran el cursor

## Personalización

Para agregar más atajos, edita `nvim/init.lua` y agrega líneas como:

```lua
vim.keymap.set("n", "<leader>tu_atajo", "tu_comando", { desc = "Descripción" })
```

Después de editar, recarga la configuración con `:source ~/.config/nvim/init.lua` o reinicia Neovim.

