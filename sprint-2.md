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

En Rocky Linux se activó y habilitó el servicio del firewall con sudo systemctl enable --now firewalld, se aseguró el acceso remoto permitiendo el servicio SSH (--add-service=ssh), se eliminó la regla anterior del puerto 80 y se recargó la configuración. Posteriormente, se levantó un servidor web de prueba en el puerto 8080 mediante python3 -m http.server 8080 &, se obtuvo la dirección IP de la máquina virtual con hostname -I y se intentó establecer una conexión externa desde Windows antes de modificar el cortafuegos. Luego, se habilitó el tráfico TCP en dicho puerto con sudo firewall-cmd --permanent --add-port=8080/tcp, se recargó firewalld y se repitió la prueba de conexión desde el equipo anfitrión, organizando finalmente las evidencias del firewall por separado de las capturas de panel_rocky.sh y su lanzador.

Pendiente.

sudo dnf install -y httpd

sudo systemctl enable --now httpd

sudo firewall-cmd --add-service=http --permanent

sudo firewall-cmd --reload

sudo firewall-cmd --list-services

curl -I http://10.205.21.244
Pendiente.

### Evidencias

<img width="963" height="638" alt="image" src="https://github.com/user-attachments/assets/e1b9be45-3680-4920-af9f-c23e57d732fc" />

<img width="604" height="79" alt="image" src="https://github.com/user-attachments/assets/c7ee3b09-f61c-4deb-83c8-8452c2819b92" />

<img width="440" height="149" alt="image" src="https://github.com/user-attachments/assets/c0f76ded-5ca2-4f3d-8120-32128720b2a8" />

<img width="1365" height="767" alt="image" src="https://github.com/user-attachments/assets/d3881f46-d3f2-404d-ad95-c3c316147f6f" />


### Explicación de los resultados

Las pruebas confirmaron el correcto funcionamiento de firewalld como barrera de seguridad del sistema: mientras el puerto 8080/tcp permaneció cerrado, el cortafuegos bloqueó el tráfico entrante y la conexión desde el exterior falló por tiempo agotado, aun cuando el servidor de Python ya se encontraba escuchando en el puerto. Una vez que se añadió la regla permanente para 8080/tcp y se recargó el servicio, el firewall permitió el paso de las peticiones y la conexión externa respondió exitosamente, evidenciando además que el acceso administrativo por SSH se mantuvo habilitado durante todo el proceso.

---

## 4. Llave SSH y actualización

### Procedimiento
la configuración de una conexión entre dos máquinas virtuales con distribuciones Linux, con el objetivo de permitir el acceso de una a la otra sin necesidad de introducir una contraseña cada vez que se establece la conexión. Para ello, se generó una clave SSH en la primera máquina y posteriormente se configuró el acceso a la segunda máquina virtual utilizando dicha clave. De esta manera, se consiguió establecer una conexión segura y más sencilla entre ambos sistemas.

### Comandos utilizados

ssh-keygen -t ed25519 

ssh-copy-id ivan@10.205.21.244

ssh ivan@10.205.21.244 

sudo dnf upgrade -y

sudo dnf check-update

curl -I http://10.205.21.244


### Evidencias

Primero, en la configuración de la maquina virtual, en el apartado de red hay que configurar el tipo de red, que por defecto esta en NAT a "adaptador puente" en ambas distribuciones

<img width="1365" height="713" alt="image" src="https://github.com/user-attachments/assets/2a2fc723-424f-43d0-8e26-a7829b069bf2" />

En la terminal de linuxMint ejecutamos el comando ssh -keygen

<img width="944" height="422" alt="image" src="https://github.com/user-attachments/assets/6a8d6392-a34e-4bb4-8453-5c05cfcf15f7" />

<img width="723" height="460" alt="image" src="https://github.com/user-attachments/assets/c0a20387-54dc-45fb-b0ed-eaa81b91a0f2" />

deespues, en rockylinux ejecutamos el comando hostname - i 

<img width="634" height="218" alt="image" src="https://github.com/user-attachments/assets/a3440218-a5a5-45ad-ab36-535cbb3daf86" />

<img width="1248" height="269" alt="image" src="https://github.com/user-attachments/assets/fa85a9b0-ad37-4e69-9ad9-da914138ea9c" />

<img width="1294" height="157" alt="image" src="https://github.com/user-attachments/assets/c3438543-e8d3-4c0e-92bc-fa7a4c606318" />

<img width="1365" height="328" alt="image" src="https://github.com/user-attachments/assets/c98a6cfd-ef03-4f56-a0a6-ec5bb752fbb9" />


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

chmod +x ~/organizar.sh

### Evidencias

<img width="1365" height="720" alt="image" src="https://github.com/user-attachments/assets/43f2a184-5c73-45d1-8799-e799a4223aa7" />

<img width="557" height="87" alt="image" src="https://github.com/user-attachments/assets/fff36ab1-72bf-456a-8ca5-12b9109656ec" />

<img width="1365" height="716" alt="image" src="https://github.com/user-attachments/assets/4acb0f8b-feaa-42d3-8f93-8c0ad9eb181a" />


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

sudo dnf install -y rsync

chmod +x ~/backup_proyecto.

echo "archivo 1" | sudo tee /srv/proyecto/doc1.txt
echo "archivo 2" | sudo tee /srv/proyecto/doc2.txt
mkdir -p ~/respaldo_proyecto
ls -l /srv/proyecto

sudo ~/backup_proyecto.sh ~/respaldo_proyecto
echo $?
ls -l ~/respaldo_proyecto

~/backup_proyecto.sh /tmp/no_existe
echo $?


### Evidencias

<img width="1365" height="616" alt="image" src="https://github.com/user-attachments/assets/f12a2378-a584-4928-b20c-29ae09c5f5c7" />

<img width="1365" height="722" alt="image" src="https://github.com/user-attachments/assets/31bbf623-17d1-47e6-b232-ed32b085957c" />

<img width="630" height="135" alt="image" src="https://github.com/user-attachments/assets/b0a5ecb7-c712-4ed5-b99a-be4f6b8fb573" />

<img width="688" height="333" alt="image" src="https://github.com/user-attachments/assets/3e3acf2b-8634-48ef-8c91-d1a617f466c8" />

<img width="879" height="507" alt="image" src="https://github.com/user-attachments/assets/10679eb2-f538-4ab7-a088-ac967810d27b" />

<img width="509" height="236" alt="Captura de pantalla 2026-12-18 093807" src="https://github.com/user-attachments/assets/01b95323-e82d-4214-89c7-c6916914eca5" />


### Explicación de los resultados

El script permite realizar copias de seguridad de los archivos ubicados en /srv/proyecto hacia una carpeta de destino indicada por el usuario. Primero verifica que se haya proporcionado un argumento y que las carpetas de origen y destino existan. Después utiliza rsync -a para copiar los archivos conservando sus atributos. Si la copia se realiza correctamente, muestra un mensaje de confirmación y la fecha. En caso de error, informa la situación y termina con un código de salida diferente de cero.

---

## 7. Procesos

### Procedimiento

En Rocky Linux se emplearon las herramientas ps, top y pstree para listar los procesos activos, monitorear el consumo de recursos y visualizar su jerarquía. Posteriormente, se ejecutaron procesos de prueba en segundo plano (sleep 300 &) para localizarlos por nombre con pgrep, finalizarlos mediante kill y pkill, y modificar su prioridad de ejecución iniciándolos con nice -n 10 y ajustándolos en vivo con renice -n 15. Finalmente, para demostrar los cuatro estados del sistema consultando directamente el archivo /proc/<PID>/status, se utilizó un proceso continuo en segundo plano (yes > /dev/null &) para el estado R, el comando sleep para el estado S, la señal kill -STOP para el estado T y el script zombi.py para generar un proceso hijo en estado Z.

### Comandos utilizados

ps aux | head -n 15
pstree -p | head -n 20
top -n 1 -b | head -n 15

sleep 300 &
pgrep -a sleep
kill $(pgrep -n sleep)

sleep 300 &
pgrep -a sleep
pkill sleep
pgrep -a sleep

nice -n 10 sleep 300 &
pgrep -a sleep
ps -o pid,ni,cmd -p $(pgrep -n sleep)
renice -n 15 -p $(pgrep -n sleep)
ps -o pid,ni,cmd -p $(pgrep -n sleep)
pkill sleep

ps -eo pid,stat,comm | grep " R"
grep -E "Name|State" /proc/PID/status

sleep 300 &
PID_S=$!
grep -E "Name|State" /proc/$PID_S/status

kill -STOP $PID_S
grep -E "Name|State" /proc/$PID_S/status


### Evidencias

<img width="1242" height="236" alt="Captura de pantalla 2026-12-17 230207" src="https://github.com/user-attachments/assets/72131588-4c6d-4483-8b5e-4a6c5cd81fa8" />

<img width="743" height="564" alt="Captura de pantalla 2026-12-17 230125" src="https://github.com/user-attachments/assets/06e22335-2086-4461-ab0b-f9e8d633bca2" />

<img width="435" height="245" alt="Captura de pantalla 2026-12-17 230433" src="https://github.com/user-attachments/assets/379bc140-99c4-46f5-b539-72cec11295b8" />


<img width="495" height="262" alt="Captura de pantalla 2026-12-17 230633" src="https://github.com/user-attachments/assets/e630013b-ec10-4677-8057-42741f6778fc" />

<img width="537" height="314" alt="Captura de pantalla 2026-12-17 230951" src="https://github.com/user-attachments/assets/e9aa7e29-9d13-4262-a63a-999a63f3d704" />

<img width="382" height="297" alt="Captura de pantalla 2026-12-17 231723" src="https://github.com/user-attachments/assets/ca212201-0301-45c4-83e2-9c5ec50d7d0f" />

<img width="567" height="178" alt="Captura de pantalla 2026-12-17 231919" src="https://github.com/user-attachments/assets/a2299501-10c7-4edc-92e5-b30c8bb3cfba" />

<img width="568" height="169" alt="Captura de pantalla 2026-12-17 232035" src="https://github.com/user-attachments/assets/35c20a10-627a-41d1-825e-b0ad45de7335" />


<img width="533" height="208" alt="Captura de pantalla 2026-12-17 232532" src="https://github.com/user-attachments/assets/af1d9f61-c4c7-4d62-a27a-ecb333862624" />

<img width="567" height="206" alt="Captura de pantalla 2026-12-17 233202" src="https://github.com/user-attachments/assets/402ab6d5-ab06-4439-990c-a42e12dbd1a4" />

### Explicación de los resultados

Las pruebas confirmaron el control efectivo sobre el ciclo de vida y la prioridad de los procesos: kill y pkill cerraron correctamente las instancias localizadas por pgrep, mientras que nice y renice reflejaron el cambio de prioridad en la columna NI (de 10 a 15). Asimismo, las consultas en ps y /proc/<PID>/status validaron de forma exacta los cuatro estados solicitados: R (running) para el proceso en ejecución activa, S (sleeping) para el proceso en espera, T (stopped) tras recibir la señal de detención y Z (zombie) para el proceso hijo de zombi.py que terminó su ejecución mientras su padre permanecía a la espera sin recoger su estado.

---

## 8. Docker Engine

### Procedimiento

En Rocky Linux se instaló Docker Engine desde el repositorio oficial agregando dnf-plugins-core y el repositorio de Docker para instalar docker-ce, docker-ce-cli, containerd.io y sus complementos. Posteriormente, se habilitó el servicio con systemctl enable --now docker y, tras detectar un conflicto con el backend de red en firewalld (INVALID_IPV: 'ipv4'), se instaló iptables-nft, se configuró FirewallBackend=nftables en /etc/firewalld/firewalld.conf y se reiniciaron containerd, firewalld y docker para levantar el motor correctamente. Luego se añadió el usuario al grupo docker con usermod -aG docker $USER, se cerró e inició sesión nuevamente para aplicar el cambio de grupo y se ejecutaron sin sudo los comandos docker version, docker ps, docker run hello-world, docker info y df -h /var/lib/docker.

### Comandos utilizados
sudo dnf -y install dnf-plugins-core
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo systemctl enable --now docker
sudo usermod -aG docker $USER

docker version
docker ps
docker run hello-world
docker info
df -h /var/lib/docker


### Evidencias

<img width="1182" height="289" alt="Captura de pantalla 2026-12-18 202701" src="https://github.com/user-attachments/assets/321bb475-5c74-438f-9b02-ad7e02524494" />

<img width="1283" height="726" alt="Captura de pantalla 2026-12-18 203952" src="https://github.com/user-attachments/assets/f3c8c0c3-a5f9-459c-8498-4208055eed14" />

<img width="562" height="238" alt="Captura de pantalla 2026-12-18 204055" src="https://github.com/user-attachments/assets/a246ef80-34d9-4fb1-8022-3bbf4ec3c716" />

<img width="760" height="467" alt="Captura de pantalla 2026-12-18 204207" src="https://github.com/user-attachments/assets/4b5bedc5-46d4-4ebc-b200-659e09590d37" />

<img width="728" height="642" alt="Captura de pantalla 2026-12-18 204259" src="https://github.com/user-attachments/assets/7d1468fb-f868-42d9-8298-a0971476df84" />

<img width="719" height="709" alt="Captura de pantalla 2026-12-18 204340" src="https://github.com/user-attachments/assets/3f780636-7b20-40c5-964d-9a8ea15fc9de" />

<img width="554" height="172" alt="Captura de pantalla 2026-12-18 204540" src="https://github.com/user-attachments/assets/a6aaf735-ebe8-49b0-a43f-0b308075443e" />


### Explicación de los resultados

Las pruebas confirmaron que Docker Engine quedó operativo (active (running)) y que el usuario pudo administrar contenedores sin utilizar sudo, evidenciado por la respuesta limpia de docker ps y la descarga y ejecución exitosa de la imagen de prueba hello-world. Asimismo, docker version, docker info y df -h /var/lib/docker mostraron la versión del cliente y del servidor, la configuración del entorno y el espacio en disco disponible para el almacenamiento de contenedores. Por último, se comprobó que pertenecer al grupo docker implica privilegios equivalentes a los de un administrador (root), ya que el demonio se ejecuta como root y cualquier miembro del grupo puede montar el sistema de archivos del anfitrión dentro de un contenedor y modificar o eliminar cualquier recurso sin necesidad de contraseña administrativa.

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
