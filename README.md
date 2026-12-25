# 🔍💾 EviDumpLin - Herramienta de Recolección de Evidencias Forenses para Linux

![License](https://img.shields.io/badge/license-MIT-green)
![Bash](https://img.shields.io/badge/Bash-script-121011?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/Linux-forense-FCC624?logo=linux&logoColor=black)
![Version](https://img.shields.io/badge/version-3.1-blue)

## Descripción

EviDumpLin es un script avanzado para la recolección de evidencias forenses en sistemas Linux, diseñado para recopilar información exhaustiva del sistema durante investigaciones de incidentes y análisis forenses. La herramienta organiza los datos críticos del sistema en directorios categorizados, preservando la integridad de las evidencias.

## Características Principales

- **Recolección exhaustiva**: Recopila información del sistema, procesos, usuarios, red y servicios
- **Análisis de memoria**: Captura opcional de RAM con AVML, LiME o fmem (ver [Captura de memoria RAM](#captura-de-memoria-ram)) e información de procesos desde `/proc`
- **Salida estructurada**: Organiza evidencias en categorías lógicas (sistema, usuarios, red, logs, etc.)
- **Orden de volatilidad**: Recoge primero la memoria, los procesos y la red, que es lo que antes se pierde (RFC 3227)
- **Protección de integridad**: Genera hashes SHA256 verificables (rutas relativas) para todos los archivos recolectados
- **Cierre seguro**: Si se interrumpe (Ctrl+C), genera igualmente el resumen y los hashes de lo recolectado
- **Interfaz amigable**: Seguimiento de progreso y salida con códigos de color
- **Opciones flexibles**: Guarda evidencias en USB o directorios locales

---

## Instalación y Uso

### Requisitos
- Sistema Linux
- Privilegios de root
- Herramientas básicas de terminal (tar, find, grep, etc.)

### Instalación

Clonar el repositorio:
```bash
git clone https://github.com/Mayky23/EviDumpLin.git
cd EviDumpLin
```

Dar permisos de ejecución:
```bash
chmod +x EviDumpLin.sh
```

### Ejecución
Ejecutar con privilegios root (el script no admite parámetros):
```bash
sudo ./EviDumpLin.sh
```

Todo se solicita de forma interactiva al iniciar:

1. **Nombre del caso** (opcional; letras, números, `.`, `-` y `_`). Pulse Enter para omitirlo.
2. **Ubicación de las evidencias**: dispositivo USB (se muestran los detectados) o directorio local.

---

## Estructura del Directorio de Evidencias

```
EviDump_[CASO]_[FECHAHORA]/
├── aplicaciones/
├── archivos/
├── cronologia/
├── dispositivos/
├── logs/
├── memoria/
├── red/
├── servicios/
├── sistema/
├── usuarios/
├── evidump.log
├── hashes_cierre.sha256
├── hashes_sha256.txt
├── identificacion_sistema.txt
├── resumen_evidencias.txt
└── resumen_evidencias.txt.sha256
```

### Verificar la integridad de las evidencias

```bash
cd EviDump_[CASO]_[FECHAHORA]
sha256sum -c hashes_sha256.txt      # todos los archivos recolectados
sha256sum -c hashes_cierre.sha256   # el log y el propio archivo de hashes
```

---

## Proceso de Recolección

Se sigue el orden de volatilidad de la [RFC 3227](https://www.rfc-editor.org/rfc/rfc3227): primero lo que cambia o desaparece antes.

1. **Memoria**: Volcado opcional de RAM (si hay herramientas disponibles) e información de `/proc`
2. **Procesos**: Procesos en ejecución, archivos abiertos, tareas cron
3. **Red**: Interfaces, conexiones, reglas de firewall, DNS
4. **Usuarios**: Cuentas, sudoers, historial de acceso, historiales bash
5. **Servicios**: Servicios systemd, scripts init, servicios habilitados
6. **Sistema y dispositivos**: Hardware, SO, disco, kernel y variables de entorno
7. **Logs**: Logs del sistema, de autenticación y de aplicaciones
8. **Aplicaciones y archivos**: Software instalado, archivos sospechosos, binarios SUID/SGID, archivos ocultos

---

## Captura de memoria RAM

La captura de RAM es opcional y se realiza si se detecta alguna de estas herramientas (en este orden):

1. **[AVML](https://github.com/microsoft/avml)**: binario estático; basta con que `avml` esté en el `PATH`.
2. **[LiME](https://github.com/504ensicsLabs/LiME)**: módulo del kernel. Se usa el archivo `lime*.ko` situado junto al script o el módulo `lime` instalado para el kernel en ejecución.
3. **fmem**: si el dispositivo `/dev/fmem` está disponible.

Se requiere espacio libre en el destino de al menos el tamaño de la RAM más un 10%.

---

## Pruebas

```bash
sudo apt install bats
sudo bats tests/
```

Hacen una recolección real del equipo en una carpeta temporal, comprueban los hashes y la borran al terminar.

---

## Licencia

Distribuido bajo licencia [MIT](LICENSE). © 2026 Miguel Ángel Roldán de Haro ([Mayky23](https://github.com/Mayky23)).
