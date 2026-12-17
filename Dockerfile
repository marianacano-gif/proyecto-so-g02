
# Imagen base asignada al grupo 2
FROM debian:13

# Instalar las herramientas necesarias
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    nano \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Crear un usuario sin permisos de administrador
RUN useradd -m -s /bin/bash estudiante

# Establecer el directorio de trabajo
WORKDIR /home/estudiante

# Ejecutar el contenedor con el usuario creado
USER estudiante

# Iniciar la terminal Bash
CMD ["sleep", "infinity"]

