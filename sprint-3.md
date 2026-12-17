# Sprint 3 - Docker y Kubernetes

**Grupo 02 - Sistemas Operativos**  
**Universidad del Valle - Semestre 2026-2**  
**Fecha de entrega: 18 de diciembre de 2026**

## 1. Objetivo del Sprint

El objetivo de este sprint es trabajar con Docker y Kubernetes mediante la creación de una imagen personalizada, la ejecución y administración de contenedores y el despliegue de la imagen en un entorno de Kubernetes.

Para el desarrollo del sprint se utilizará Debian 13 como imagen base, de acuerdo con la distribución asignada al grupo.

## 2. Construcción de la imagen Docker

Se creará un archivo llamado `Dockerfile`, utilizando Debian 13 como imagen base.

Dentro de la imagen se instalarán las siguientes herramientas:

- Git.
- curl.
- nano como editor de texto.
- build-essential, que incluye herramientas de compilación.

También se creará un usuario llamado `estudiante`, sin permisos de administrador, para ejecutar el contenedor.

**Estado:** Pendiente de construcción y verificación.

### Comandos previstos

```bash
docker build -t mari1031/proyecto-so-g02:1.0 .
docker images
```

## 3. Pruebas y administración del contenedor

Después de construir la imagen, se realizarán pruebas para comprobar el funcionamiento del contenedor y practicar los comandos solicitados.

Se utilizarán los siguientes comandos:

| Comando | Función |
|---|---|
| `docker run` | Crear y ejecutar un contenedor. |
| `docker ps` | Consultar los contenedores en ejecución. |
| `docker exec` | Ejecutar comandos dentro de un contenedor. |
| `docker logs` | Consultar los registros del contenedor. |
| `docker stop` | Detener un contenedor. |
| `docker rm` | Eliminar un contenedor. |
| `docker inspect` | Consultar información detallada del contenedor. |

**Estado:** Pendiente de ejecución y registro de evidencias.

## 4. Publicación de la imagen en Docker Hub

Una vez construida y probada la imagen, se realizará su publicación en Docker Hub.

El repositorio de la imagen tendrá como nombre:

`mari1031/proyecto-so-g02`

Se utilizarán los siguientes comandos, después de confirmar el nombre de usuario de Docker Hub:

```bash
docker login
docker push mari1031/proyecto-so-g02:1.0
```

Posteriormente, se eliminará la imagen local y se descargará nuevamente desde Docker Hub para comprobar que quedó publicada correctamente.

```bash
docker rmi mari1031/proyecto-so-g02:1.0
docker pull mari1031/proyecto-so-g02:1.0
```

También se agregará un README con la descripción de la imagen y las instrucciones para utilizarla.

**Estado:** Pendiente de publicación y verificación.

## 5. Despliegue en Kubernetes

Para esta actividad se utilizará Minikube como entorno local de Kubernetes.

Se configurará el entorno con 3 GB de memoria, sin utilizar permisos de administrador, según las indicaciones del proyecto.

Se creará un archivo `deployment.yaml` para desplegar la imagen Docker del grupo con dos réplicas.

### Actividades previstas

- Iniciar Minikube.
- Verificar el funcionamiento del clúster.
- Aplicar el archivo de despliegue.
- Comprobar que se ejecuten las dos réplicas.
- Utilizar el comando `kubectl exec` para ingresar a un contenedor.
- Escalar el despliegue a tres réplicas y comprobar el cambio.
- Eliminar uno de los pods y verificar su comportamiento.

### Comandos previstos

```bash
minikube start --memory=3072
kubectl apply -f deployment.yaml
kubectl get pods
kubectl get deployments
kubectl exec -it deployment/proyecto-so-g02 -- bash
kubectl scale deployment proyecto-so-g02 --replicas=3
kubectl get pods
kubectl delete pod NOMBRE_DEL_POD
```

**Estado:** Pendiente de ejecución y verificación.

## 6. Evidencias del desarrollo

En esta sección se agregarán las capturas de pantalla correspondientes a cada actividad realizada.

Las evidencias deberán mostrar los comandos ejecutados, sus resultados y la fecha mediante el comando `date`, siguiendo las indicaciones del profesor.

| Actividad | Evidencia

## Resultados de las pruebas de Docker

Las siguientes pruebas fueron realizadas en Docker Desktop sobre Windows.

### 1. Construcción de la imagen

Se construyó correctamente la imagen utilizando Debian 13 como sistema base.

Imagen: `mari1031/proyecto-so-g02:1.0`

### 2. Verificación del usuario

Se comprobó que el contenedor se ejecuta con el usuario `estudiante`.

- UID: 1000.
- GID: 1000.
- No pertenece a grupos administrativos.
- No tiene sudo instalado.

### 3. Herramientas instaladas

Se verificó la instalación de:

- Git 2.47.3.
- Curl 8.14.1.
- Nano 8.4.
- GCC 14.2.0.

### 4. Pruebas de ejecución del contenedor

Se realizaron las siguientes pruebas:

- `docker run`: ejecución del contenedor.
- `docker ps`: consulta de contenedores activos.
- `docker exec`: acceso al contenedor en ejecución.
- `docker logs`: consulta de registros.
- `docker inspect`: consulta de configuración y estado.
- `docker stop`: detención del contenedor.
- `docker rm`: eliminación del contenedor.

Las pruebas se realizaron correctamente.

### 5. Publicación en Docker Hub

La imagen se publicó correctamente:

`mari1031/proyecto-so-g02:1.0`

Repositorio:
https://hub.docker.com/r/mari1031/proyecto-so-g02

### 6. Descarga de la imagen

Se eliminó la imagen local mediante `docker rmi` y posteriormente se descargó nuevamente utilizando `docker pull`.

La descarga terminó correctamente y se verificó la imagen con `docker images`.

### 7. Pruebas pendientes

Las pruebas de Kubernetes y Minikube se encuentran pendientes de ejecución en las máquinas virtuales asignadas al grupo.

[Volver al inicio](index.html)
