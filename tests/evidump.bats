#!/usr/bin/env bats
#
# Prueba completa de EviDumpLin:  sudo bats tests/
#
# Hace una recolección real de este equipo en una carpeta temporal y la borra al
# terminar. Necesita unos 500 MB libres en /tmp y tarda alrededor de un minuto.

setup_file() {
    [ "$(id -u)" -eq 0 ] || skip "hay que ejecutarla como root"
    export DESTINO="$BATS_FILE_TMPDIR"
    # Caso "prueba", opción 2 (directorio local), y "s" por si pide confirmar el espacio.
    printf 'prueba\n2\n%s\ns\n' "$DESTINO" |
        TERM=xterm bash "$BATS_TEST_DIRNAME/../EviDumpLin.sh" > "$DESTINO/salida.txt" 2>&1
    EVIDENCIAS="$(find "$DESTINO" -maxdepth 1 -type d -name 'EviDump_prueba_*')"
    export EVIDENCIAS
}

teardown_file() {
    [ -z "${EVIDENCIAS:-}" ] || chmod -R u+w "$EVIDENCIAS"
}

@test "termina y genera el resumen" {
    grep -q "FINALIZADA CON ÉXITO" "$DESTINO/salida.txt"
    [ -s "$EVIDENCIAS/resumen_evidencias.txt" ]
}

@test "los hashes coinciden y cubren todos los archivos" {
    cd "$EVIDENCIAS"
    sha256sum -c --quiet hashes_sha256.txt
    sha256sum -c --quiet hashes_cierre.sha256
    # Quedan fuera el propio archivo de hashes, el log y el cierre.
    [ "$(find . -type f | wc -l)" -eq "$(($(wc -l < hashes_sha256.txt) + 3))" ]
}

@test "la memoria y los procesos se recogen antes que lo demás" {
    linea() { grep -n -m1 "$1" "$EVIDENCIAS/evidump.log" | cut -d: -f1; }
    [ "$(linea 'captura de memoria')" -lt "$(linea 'información de procesos')" ]
    [ "$(linea 'información de procesos')" -lt "$(linea 'información de red')" ]
    [ "$(linea 'información de red')" -lt "$(linea 'identificación del sistema')" ]
}

@test "las evidencias quedan en solo lectura" {
    [ -z "$(find "$EVIDENCIAS" -type f -perm /222)" ]
}

@test "no admite parámetros" {
    run bash "$BATS_TEST_DIRNAME/../EviDumpLin.sh" --algo
    [ "$status" -ne 0 ]
}
