
---
layout: default
---

[Volver al inicio](index.html)

# Sprint 2 - Servicios

**Grupo 02 - Sistemas Operativos**

**Fecha de entrega:** 11 de diciembre de 2026.

## Estado del sprint

En desarrollo.

## 1. Usuarios y grupo

### Procedimiento

Pendiente.

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

Pendiente.

---

## 2. Sudo y permisos

### Procedimiento

Pendiente.

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

Pendiente.

---

## 3. Firewall

### Procedimiento

Pendiente.

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

Pendiente.

---

## 4. Llave SSH y actualización

### Procedimiento

Pendiente.

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

Pendiente.

---

## 5. Script gráfico
**Archivo del script:** [script-grafico.sh](scripts/script-grafico.sh)

### Descripción del script

El script organiza automáticamente los archivos de la carpeta archivos_proyecto según su extensión. Para esto, crea diferentes carpetas y mueve los archivos según su tipo. Los archivos que no tienen extensión se guardan en una carpeta llamada sin_extension. Al finalizar, muestra un mensaje indicando que el proceso ha terminado.

### Código del script
```bash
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
```


### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

El script revisa los archivos que se encuentran en la carpeta archivos_proyecto y los organiza automáticamente en subcarpetas según su extensión. Si un archivo no tiene extensión, lo guarda en la carpeta sin_extension. El comando mkdir -p permite crear las carpetas necesarias y mv -n mueve los archivos sin sobrescribir los que ya existen. Al finalizar, muestra un mensaje de confirmación y la fecha de ejecución.
---

## 6. Script de consola

**Archivo del script:** [script-consola.sh](scripts/script-consola.sh)

### Descripción del script
El script permite realizar una copia de seguridad de los archivos del directorio /srv/proyecto en una carpeta de destino indicada por el usuario. Antes de realizar la copia, verifica que ambas carpetas existan y utiliza el comando  rsync para copiar los archivos. Finalmente, muestra un mensaje indicando si el proceso fue exitoso  o si ocurrió algún error.

### Código del script

```bash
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
```

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

El script permite realizar copias de seguridad de los archivos ubicados en /srv/proyecto hacia una carpeta de destino indicada por el usuario. Primero verifica que se haya proporcionado un argumento y que las carpetas de origen y destino existan. Después utiliza rsync -a para copiar los archivos conservando sus atributos. Si la copia se realiza correctamente, muestra un mensaje de confirmación y la fecha. En caso de error, informa la situación y termina con un código de salida diferente de cero.

---

## 7. Procesos

### Procedimiento

Pendiente.

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

Pendiente.

---

## 8. Docker Engine

### Procedimiento

Pendiente.

### Comandos utilizados

Pendiente.

### Evidencias

Pendiente.

### Explicación de los resultados

Pendiente.

---

## Código del Sprint 2

Pendiente de registrar el código publicado por el docente en el archivo `codigo_sprint2.txt` de ambas máquinas virtuales.

## Video del Sprint 2

Pendiente de grabar y publicar en YouTube.

Duración máxima: 4 minutos.

## Participación de los integrantes

| Integrante | Actividades realizadas | Commits |
|---|---|---|
| Mariana Buitrago Cano | Organización de la página del Sprint 2, creación de los dos scripts y documentación en el sitio web. | Realizados |
| Jean Carlos Quintero Urriago | Pendiente | Pendiente |
| Thevinsson Velasquez | Documentación de las explicaciones de los scripts gráfico y de consola, actualización del archivo sprint-2.md y edición del contenido en GitHub. | En desarrollo |
## Errores y soluciones

Pendiente.

## Fuentes consultadas

Pendiente.

---

[Volver al inicio](index.html)
