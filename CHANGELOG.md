# Changelog

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/).

## [3.0] - 2026-10-01

Este archivo empieza en la versión 3.0. Qué incluye:

- Script `EviDumpLin.sh` para la recolección de evidencias forenses en vivo en sistemas Linux.
- Recolección estructurada por categorías: sistema, usuarios, red, logs, procesos, dispositivos, etc.
- Captura opcional de memoria RAM (AVML, LiME o fmem) e información de procesos desde `/proc`.
- Generación de hashes SHA-256 verificables para preservar la integridad de las evidencias.
- Cierre seguro ante interrupción (Ctrl+C): genera resumen y hashes de lo recolectado.
- Guardado de evidencias en USB o en directorio local.

## Versiones anteriores

Sus cambios están en el [historial de commits](https://github.com/Mayky23/EviDumpLin/commits/main).

| Versión | Fecha |
| --- | --- |
| 2.0 | 2025-04-27 |
| 1.2 | 2025-02-01 |
| 1.1.2 | 2025-01-31 |
| 1.1.1 | 2025-01-31 |
| 1.1 | 2025-01-31 |
| 1.0 | 2025-01-28 |

[3.0]: https://github.com/Mayky23/EviDumpLin/releases/tag/v3.0.0
