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

En rockyLinux ponemos los comando sudo useradd, sudo passwd y usermod -aG wheel
Creamos el usuario jean y seguido no salimos del root con el comando exit
e ingresamos al usuario con el comando su jean

Pendiente.

### Comandos utilizados

useradd jean

passwd jean

usermod -aG wheel jean

exit

su jean

sudo groupadd proyecto

sudo useradd -m maria

sudo useradd -m externo

sudo usermod -aG proyecto jean

sudo usermod -aG proyecto maria

sudo su - jean -c "touch /srv/proyecto/prueba_jean.txt && ls -l /srv/proyecto/prueba_jean.txt"

sudo su - usuario_externo -c "ls /srv/proyecto"


### Evidencias

<img width="849" height="449" alt="image" src="https://github.com/user-attachments/assets/b38ffb44-8863-436c-b58c-6c96c09755ef" />

<img width="593" height="86" alt="image" src="https://github.com/user-attachments/assets/cb822f2e-363b-4e5f-8d95-84c1d6a05fed" />

<img width="963" height="378" alt="image" src="https://github.com/user-attachments/assets/55828bcf-4f7f-47ce-bff1-37fa61307c53" />

<img width="673" height="602" alt="Captura de pantalla 2026-12-12 010706" src="https://github.com/user-attachments/assets/658dc4fa-0094-4a4c-b00d-5e836d90e1a7" />

<img width="432" height="180" alt="image" src="https://github.com/user-attachments/assets/0076f362-8e48-4f6a-a9f4-6cc9fac7ae0c" />

<img width="829" height="143" alt="image" src="https://github.com/user-attachments/assets/71393d9d-445a-4129-9f6c-5003ddac07e2" />

![Uploading Captura de pantalla 2026-12-17 094002.png…]()





### Explicación de los resultados

Se realizó la configuración inicial del entorno en Rocky Linux: se escalaron privilegios a root para gestionar credenciales, asignar el usuario al grupo wheel habilitando el acceso mediante sudo y ajustar los permisos correspondientes en los directorios de trabajo. Asimismo, se actualizó el sistema completo mediante dnf upgrade y se habilitó de forma permanente el puerto 8080/tcp en la zona pública de firewalld, verificando su disponibilidad y respuesta HTTP.

---

## 2. Sudo y permisos

### Procedimiento

En Rocky Linux, primero se crea el grupo proyecto y los usuarios correspondientes para añadir a cada integrante (como jean) con usermod -aG proyecto, manteniendo a un usuario externo (teninson) fuera de él; luego se crea el directorio /srv/proyecto, se asigna al grupo con chown root:proyecto y se restringen los permisos con chmod 2770 para permitir lectura y escritura solo a los miembros mientras se bloquea el acceso externo, lo cual se demuestra accediendo con ambos usuarios y documentando los resultados mediante id, getent group proyecto y ls -ld /srv/proyecto. Para la gestión de privilegios administrativos, se incorpora a jean al grupo wheel (el grupo que en Rocky Linux otorga permisos para ejecutar comandos como root mediante sudo), se inicia sesión en cada cuenta para evidenciar un sudo whoami permitido con jean y otro denegado con teninson, y finalmente se valida la modificación de permisos y propiedad sobre un archivo de prueba usando chmod 600 y chown jean:proyecto.

### Comandos utilizados

sudo usermod -aG wheel jean

sudo passwd jean

sudo passwd teninson (ply777)

su jean
 
sudo whoami

su teninson

sudo whoami

### Evidencias

<img width="438" height="46" alt="Captura de pantalla 2026-12-17 170608" src="https://github.com/user-attachments/assets/22365636-467c-4a2e-a1cf-9255aa2a1fc4" />

<img width="566" height="126" alt="image" src="https://github.com/user-attachments/assets/309b5e13-ad39-4d2c-8f40-9ba2a0bea273" />

<img width="883" height="388" alt="image" src="https://github.com/user-attachments/assets/d4bfce17-bf22-4309-bebb-4731648a4b7a" />


<img width="596" height="222" alt="image" src="https://github.com/user-attachments/assets/9d0dcd97-e592-4fe7-aec0-0bb5ac703d39" />




### Explicación de los resultados

En Rocky Linux (y distribuciones basadas en Red Hat), el grupo wheel es el grupo administrativo del sistema. Los usuarios añadidos a este grupo tienen autorización en la configuración de sudoers para ejecutar comandos como root anteponiendo sudo, lo que permite administrar el sistema sin necesidad de compartir la contraseña de root.

---

## 3. Firewall
### Procedimiento
instalamos la herramienta httpd con el comando: sudo dnf install -y httpd y 
activamos el receptor en rocky linux con el comando: sudo systemctl enable --now httpd y
ahora aremos las pruebas del curl del firewall con el comando curl -I http://10.205.21.244
ahora abrimos el puerto 80 en el firewall de Rocky con los comandos: sudo firewall-cmd --add-service=http --permanent
sudo firewall-cmd --reload
 y verificamos con: sudo firewall-cmd --list-services
 Despues creamos el script, que el codigo se vera en evidencias. Esto se hizo en linuxMint, con el editor de texto xed
 Posteriormente creamos el archivo .desktop. Tambien en xed.
 ahora lo probamos y verificamos su funcionamiento
 

 Ahora en linuxMint ejecutamos el comando curl -I http://10.205.21.244

Pendiente.

sudo dnf install -y httpd

sudo systemctl enable --now httpd

sudo firewall-cmd --add-service=http --permanent

sudo firewall-cmd --reload

sudo firewall-cmd --list-services

curl -I http://10.205.21.244
Pendiente.

### Evidencias

<img width="1335" height="335" alt="image" src="https://github.com/user-attachments/assets/5be2af12-f4f2-4d87-a80a-adb3c86cb6e1" />

<img width="443" height="120" alt="image" src="https://github.com/user-attachments/assets/a1839de4-c2f8-44fa-9e6b-59f478a947c0" />

<img width="989" height="561" alt="image" src="https://github.com/user-attachments/assets/445f61b2-23ab-4e6e-a91f-afb6411f5af3" />

<img width="1160" height="380" alt="image" src="https://github.com/user-attachments/assets/009fe9a1-b3cf-4ee9-8a3b-39256373f608" />

<img width="535" height="628" alt="image" src="https://github.com/user-attachments/assets/e41780da-bcd9-4fc5-8b6f-1eb907bdddb0" />

<img width="649" height="439" alt="image" src="https://github.com/user-attachments/assets/7137b05d-3fa6-4872-86e7-7bf4059b8ab6" />


### Explicación de los resultados

Pendiente.

---

## 4. Llave SSH y actualización

### Procedimiento
la configuración de una conexión entre dos máquinas virtuales con distribuciones Linux, con el objetivo de permitir el acceso de una a la otra sin necesidad de introducir una contraseña cada vez que se establece la conexión. Para ello, se generó una clave SSH en la primera máquina y posteriormente se configuró el acceso a la segunda máquina virtual utilizando dicha clave. De esta manera, se consiguió establecer una conexión segura y más sencilla entre ambos sistemas.

### Comandos utilizados

ssh-keygen -t ed25519 

ssh-copy-id ivan@10.205.21.244

ssh ivan@10.205.21.244 

curl -I http://10.205.21.244


### Evidencias

Primero, en la configuración de la maquina virtual, en el apartado de red hay que configurar el tipo de red, que por defecto esta en NAT a "adaptador puente" en ambas distribuciones

<img width="1365" height="713" alt="image" src="https://github.com/user-attachments/assets/2a2fc723-424f-43d0-8e26-a7829b069bf2" />

En la terminal de linuxMint ejecutamos el comando ssh -keygen

<img width="944" height="422" alt="image" src="https://github.com/user-attachments/assets/6a8d6392-a34e-4bb4-8453-5c05cfcf15f7" />

deespues, en rockylinux ejecutamos el comando hostname - i 

<img width="634" height="218" alt="image" src="https://github.com/user-attachments/assets/a3440218-a5a5-45ad-ab36-535cbb3daf86" />

Ahora ejecutamos el comando: ssh-copy-id ivan@10.205.21.244

<img width="895" height="590" alt="image" src="https://github.com/user-attachments/assets/98437c22-02e5-4d8d-b9e5-c24de9d2ad76" />

y la key ahora esta copiada en rocky linux y si ejecutamos el comando ssh ivan@10.205.21.244    

<img width="654" height="51" alt="image" src="https://github.com/user-attachments/assets/1a2ee9a6-f91c-445e-ba8f-5d9184eccc23" />

ahí ya estamos dentro de nuestra distribución de rockyLinux


### Explicación de los resultados


De esta manera, se consiguió establecer una conexión segura y más sencilla entre ambos sistemas, poniendo en práctica los conocimientos adquiridos durante el curso sobre el uso de Linux y la conexión remota entre equipos.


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
