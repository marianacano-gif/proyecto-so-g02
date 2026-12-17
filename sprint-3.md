
# Sprint 3 - Cierre: Docker Hub y Kubernetes

**Fecha de entrega:** 18 de diciembre de 2026  
**Grupo:** 02  
**Asignatura:** Sistemas Operativos

## 1. Objetivo

Implementar Docker y Kubernetes en la máquina virtual de consola, utilizando Debian 13 como imagen base, para construir una imagen, ejecutar contenedores, publicarlos en Docker Hub y realizar su despliegue mediante Kubernetes.

## 2. Dockerfile

Se creó un Dockerfile utilizando Debian 13 como imagen base. Se instalaron las herramientas Git, Curl, Nano y Build-essential. También se creó un usuario sin permisos de administrador.

**Archivo:** Dockerfile

**Comandos utilizados:**

```bash
docker build -t mari1031/proyecto-so-g02:1.0 .
docker images
```

**Evidencia:**

Pendiente de agregar captura de la construcción de la imagen.

## 3. Administración de contenedores

Se realizarán pruebas para verificar el funcionamiento de los contenedores y sus diferentes comandos de administración.

**Comandos:**

```bash
docker run
docker ps
docker exec
docker logs
docker stop
docker rm
docker inspect
```

**Evidencia:**

Pendiente de agregar capturas de las pruebas realizadas.

## 4. Publicación en Docker Hub

La imagen del proyecto se publicará en Docker Hub utilizando el nombre mari1031/proyecto-so-g02:1.0.

**Comandos:**

```bash
docker login
docker push mari1031/proyecto-so-g02:1.0
docker rmi mari1031/proyecto-so-g02:1.0
docker pull mari1031/proyecto-so-g02:1.0
```

**Evidencia:**

Pendiente de agregar captura de la imagen publicada.

## 5. Kubernetes

Se utilizará Minikube para realizar el despliegue de la imagen creada, configurando dos réplicas.

**Archivo:** deployment.yaml

**Comandos:**

```bash
minikube start --memory=3072
kubectl apply -f deployment.yaml
kubectl get pods
kubectl get deployments
kubectl scale deployment proyecto-so-g02 --replicas=3
kubectl get pods
kubectl delete pod NOMBRE_DEL_POD
```

**Evidencia:**

Pendiente de agregar capturas del despliegue y las pruebas realizadas.

## 6. Archivos del proyecto

- Dockerfile
- deployment.yaml
- README-DockerHub.md

## 7. Video del Sprint 3

Pendiente de agregar el enlace del video explicativo de máximo 5 minutos.

## 8. Conclusiones

Pendiente de agregar las conclusiones individuales de los integrantes.

## 9. Referencias

- Documentación oficial de Docker: https://docs.docker.com/
- Docker Hub: https://hub.docker.com/
- Documentación oficial de Kubernetes: https://kubernetes.io/docs/
- Minikube: https://minikube.sigs.k8s.io/docs/


[Volver al inicio](index.html)
