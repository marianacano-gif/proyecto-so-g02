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

Se configuró e inició Minikube con driver Docker, con 2 CPUs y 2048 MB de memoria.

Se creó el despliegue utilizando la imagen publicada en Docker Hub `mari1031/proyecto-so-g02:1.0`, con 2 réplicas.

Se verificó con `kubectl get pods` que ambos pods quedaron en estado Running.

Se ejecutaron comandos dentro de los pods mediante `kubectl exec`, verificando que el usuario es `estudiante` y que las herramientas Git, curl, nano y GCC funcionan correctamente.

Se realizó el escalamiento del despliegue a 3 réplicas con `kubectl scale` y luego se regresó a 2 réplicas, verificando los cambios con `kubectl get pods`.

Se eliminó un pod con `kubectl delete pod` y se verificó que Kubernetes creó automáticamente un nuevo pod, manteniendo las 2 réplicas activas.

**Estado: Completado y verificado.**

## 6. Evidencias del Sprint

Las evidencias correspondientes a la construcción, ejecución, administración y publicación de la imagen Docker se encuentran organizadas en la siguiente carpeta:

[Ver evidencias del Sprint 3 - Docker](https://github.com/marianacano-gif/proyecto-so-g02/tree/main/evidencias/sprint-3/docker)

La carpeta contiene las siguientes capturas de las pruebas realizadas:
1. Construcción y consulta de la imagen Docker.
2. Repositorio de Docker Hub.
3. Ejecución del contenedor y herramientas instaladas.
4. Verificación de permisos del usuario estudiante.
5. Prueba de `docker exec`.
6. Consulta de contenedores con `docker ps`.
7. Consulta de registros con `docker logs`.
8. Inspección del contenedor con `docker inspect`.
9. Detención del contenedor con `docker stop`.
10. Eliminación del contenedor con `docker rm`.
11. Publicación de la imagen con `docker push`.
12. Eliminación de la imagen local con `docker rmi`.
13. Descarga de la imagen con `docker pull`.
14. Construcción de la imagen con `docker build`.
15. Inicio de Minikube y verificación con kubectl get nodes.
16. Creación del despliegue con 2 réplicas.
17. Verificación de pods con kubectl get pods.
18. Ejecución de comandos dentro de los pods con kubectl exec.
19. Escalamiento del despliegue a 3 réplicas y regreso a 2.
20. Eliminación de un pod y verificación de su recreación automática.

Las evidencias de Kubernetes ya fueron agregadas con el despliegue, escalamiento y recreación del pod.
Muchas gracias por la atencion





---

[Volver al inicio](index.html)

