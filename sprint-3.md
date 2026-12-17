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

**Imagen construida:** `mari1031/proyecto-so-g02:1.0`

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
| `docker inspect` | Consultar la configuración y el estado del contenedor. | Completado |

También se verificó que el contenedor se ejecutara con el usuario `estudiante` y que este no tuviera permisos de administrador.

Se comprobaron las versiones de las herramientas instaladas:

- Git 2.47.3.
- curl 8.14.1.
- Nano 8.4.
- GCC 14.2.0.

**Estado: Completado y verificado.**

## 4. Publicación de la imagen en Docker Hub

Se publicó correctamente la imagen personalizada en Docker Hub, utilizando el repositorio del proyecto.

**Repositorio:** `mari1031/proyecto-so-g02`

**Etiqueta:** `1.0`

Comando utilizado para publicar la imagen:

```bash
docker push mari1031/proyecto-so-g02:1.0
```

Posteriormente, se eliminó la imagen local para comprobar que podía recuperarse desde Docker Hub.

```bash
docker rmi mari1031/proyecto-so-g02:1.0
```

Se descargó nuevamente la imagen con el siguiente comando:

```bash
docker pull mari1031/proyecto-so-g02:1.0
```

La descarga se realizó correctamente y se verificó nuevamente la presencia de la imagen mediante `docker images`.

**Estado: Completado y verificado.**

## 5. Despliegue en Kubernetes

Esta sección contempla la configuración del entorno Minikube y el despl
