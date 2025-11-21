#!/bin/bash
# install.sh - Script para crear symlinks de configuración
# Este script crea symlinks desde este repositorio hacia las ubicaciones
# esperadas por Neovim y Cursor.

set -e  # Salir si hay algún error

# Obtener el directorio del repositorio (donde está este script)
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "Instalación de Configuración Cursor+Neovim"
echo "=========================================="
echo ""
echo "Directorio del repositorio: $REPO_DIR"
echo ""

# Función para crear backup
backup_file() {
    local file="$1"
    if [ -f "$file" ] || [ -L "$file" ]; then
        local backup="${file}.backup.$(date +%Y%m%d_%H%M%S)"
        echo "  → Respaldando: $file → $backup"
        mv "$file" "$backup"
    fi
}

# Función para crear symlink
create_symlink() {
    local source="$1"
    local target="$2"
    local description="$3"
    
    echo ""
    echo "Configurando: $description"
    
    if [ ! -f "$source" ]; then
        echo "  ⚠️  Advertencia: El archivo fuente no existe: $source"
        return 1
    fi
    
    # Crear directorio padre si no existe
    mkdir -p "$(dirname "$target")"
    
    # Hacer backup si existe
    backup_file "$target"
    
    # Crear symlink
    echo "  → Creando symlink: $target → $source"
    ln -sf "$source" "$target"
    
    # Verificar que se creó correctamente
    if [ -L "$target" ]; then
        echo "  ✅ Symlink creado correctamente"
    else
        echo "  ❌ Error al crear el symlink"
        return 1
    fi
}

# 1. Configurar Neovim
echo "=========================================="
echo "1. Configurando Neovim"
echo "=========================================="

NVIM_CONFIG_DIR="$HOME/.config/nvim"
NVIM_INIT="$NVIM_CONFIG_DIR/init.lua"
REPO_NVIM_INIT="$REPO_DIR/nvim/init.lua"

create_symlink "$REPO_NVIM_INIT" "$NVIM_INIT" "Neovim init.lua"

# 2. Configurar Cursor
echo ""
echo "=========================================="
echo "2. Configurando Cursor"
echo "=========================================="

# Intentar encontrar la ubicación de Cursor
CURSOR_CONFIG_DIR=""
CURSOR_SETTINGS=""

if [ -d "$HOME/.config/Cursor" ]; then
    CURSOR_CONFIG_DIR="$HOME/.config/Cursor/User"
    CURSOR_SETTINGS="$CURSOR_CONFIG_DIR/settings.json"
    echo "  → Usando: ~/.config/Cursor/User/settings.json"
elif [ -d "$HOME/.config/cursor" ]; then
    CURSOR_CONFIG_DIR="$HOME/.config/cursor/User"
    CURSOR_SETTINGS="$CURSOR_CONFIG_DIR/settings.json"
    echo "  → Usando: ~/.config/cursor/User/settings.json"
else
    # Intentar crear en la ubicación más común (mayúscula)
    CURSOR_CONFIG_DIR="$HOME/.config/Cursor/User"
    CURSOR_SETTINGS="$CURSOR_CONFIG_DIR/settings.json"
    echo "  → Creando: ~/.config/Cursor/User/settings.json"
fi

REPO_CURSOR_SETTINGS="$REPO_DIR/cursor/settings.json"

create_symlink "$REPO_CURSOR_SETTINGS" "$CURSOR_SETTINGS" "Cursor settings.json"

# Resumen
echo ""
echo "=========================================="
echo "✅ Instalación completada"
echo "=========================================="
echo ""
echo "Symlinks creados:"
echo "  • Neovim:    $NVIM_INIT"
echo "  • Cursor:    $CURSOR_SETTINGS"
echo ""
echo "Próximos pasos:"
echo "  1. Verifica que Neovim esté instalado: nvim --version"
echo "  2. Instala la extensión Neovim en Cursor"
echo "  3. Reinicia Cursor para aplicar los cambios"
echo ""
echo "Para verificar los symlinks:"
echo "  ls -la $NVIM_INIT"
echo "  ls -la $CURSOR_SETTINGS"
echo ""

