#!/bin/bash

# Script de consola - Grupo 02
# Copia de seguridad de /srv/proyecto

origen="/srv/proyecto"

# Validar el argumento
if [ "$#" -ne 1 ]; then
    echo "Uso: $0 carpeta_destino"
    exit 1
fi

destino="$1"

# Verificar la carpeta de origen
if [ ! -d "$origen" ]; then
    echo "Error: la carpeta de origen no existe."
    exit 1
fi

# Verificar la carpeta de destino
if [ ! -d "$destino" ]; then
    echo "Error: la carpeta de destino no existe."
    exit 1
fi

# Realizar la copia de seguridad
if rsync -a "$origen/" "$destino/"; then
    echo "Copia de seguridad realizada correctamente."
    date
    exit 0
else
    echo "Error al realizar la copia de seguridad."
    exit 1
fi
