# Changelog

Todos los cambios notables de este proyecto se documentan en este archivo.

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/)
y el proyecto adopta [Versionado Semántico](https://semver.org/lang/es/).

## [1.0.0] - 2026-10-01

### Añadido
- Script `EviDumpLin.sh` para la recolección de evidencias forenses en vivo en sistemas Linux.
- Recolección estructurada por categorías: sistema, usuarios, red, logs, procesos, dispositivos, etc.
- Captura opcional de memoria RAM (AVML, LiME o fmem) e información de procesos desde `/proc`.
- Generación de hashes SHA-256 verificables para preservar la integridad de las evidencias.
- Cierre seguro ante interrupción (Ctrl+C): genera resumen y hashes de lo recolectado.
- Guardado de evidencias en USB o en directorio local.
- Documentación completa (`README.md`) y licencia MIT.

[1.0.0]: https://github.com/Mayky23/EviDumpLin/releases/tag/v1.0.0
