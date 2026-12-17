# Sprint 3 - Docker y Kubernetes

**Grupo 02 - Sistemas Operativos**  
**Universidad del Valle - Semestre 2026-2**  
**Fecha de entrega:** 18 de diciembre de 2026

## 1. Objetivo del Sprint

El objetivo de este sprint es trabajar con Docker y Kubernetes mediante la creación de una imagen personalizada, la ejecución y administración de contenedores y el despliegue de la imagen en un entorno de Kubernetes.

Para el desarrollo del sprint se utilizó Debian 13 como imagen base, de acuerdo con la distribución asignada al grupo.

## 2. Construcción de la imagen Docker

Se creó un archivo llamado `Dockerfile`, utilizando Debian 13 como imagen base.

Dentro de la imagen se instalaron las siguientes herramientas:

- Git.
- curl.
- nano como editor de texto.
- build-essential, que incluye herramientas de compilación.

También se creó un usuario llamado `estudiante`, sin permisos de administrador, para ejecutar el contenedor.

**Estado: Completado y verificado.**

Imagen construida: `mari1031/proyecto-so-g02:1.0`

Comando utilizado:

```bash
docker build -t mari1031/proyecto-so-g02:1.0 .
```

## 3. Pruebas y administración del contenedor

Se realizaron pruebas para comprobar el funcionamiento del contenedor y practicar los comandos solicitados.

| Comando | Función | Estado |
|---|---|---|
| `docker run` | Crear y ejecutar un contenedor. | Completado |
| `docker ps` | Consultar los contenedores en ejecución. | Completado |
| `docker exec` | Ejecutar comandos dentro de un contenedor. | Completado |
| `docker logs` | Consultar los registros del contenedor. | Completado |
| `docker stop` | Detener un contenedor. | Completado |
| `docker rm` | Eliminar un contenedor. | Completado |
| `docker inspect` | Consultar

[Volver al inicio](index.html)
