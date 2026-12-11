#!/bin/bash

# Script grafico - Grupo 02
# Organizacion de archivos por extension

carpeta="$HOME/archivos_proyecto"

# Funcion para organizar los archivos
organizar_archivos() {
    for archivo in "$carpeta"/*; do
        if [ -f "$archivo" ]; then
            nombre=$(basename "$archivo")

            if [[ "$nombre" == *.* ]]; then
                extension="${nombre##*.}"
            else
                extension="sin_extension"
            fi

            mkdir -p "$carpeta/$extension"
            mv -n -- "$archivo" "$carpeta/$extension/"
        fi
    done
}

# Verificar si existe la carpeta
if [ ! -d "$carpeta" ]; then
    mkdir -p "$carpeta"
    echo "Se creo la carpeta de archivos."
fi

organizar_archivos

echo "Proceso de organizacion terminado."
date

read -r -p "Presione Enter para salir..."
