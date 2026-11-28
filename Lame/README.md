# Lame

Estado: **pendiente de retomar**. No hay acceso inicial ni resolución documentados en esta carpeta.

## Objetivo

- Plataforma: Hack The Box.
- IP observada en los resultados: `10.129.108.232`. Confirmar al volver a iniciar la instancia.
- Puertos TCP observados: `21,22,139,445,3632`.

## Organización

```text
Lame/
├── README.md                 # Bitácora, hallazgos y writeup
├── scans/
│   ├── discovery/            # Descubrimiento de puertos
│   └── services/             # Detección de versiones y resultados por servicio
│       ├── ftp/
│       ├── smb/
│       ├── ssh/
│       └── distcc/
├── scripts/                  # Código propio o adaptado; anotar origen y cambios
├── evidence/
│   └── images/               # Imágenes del writeup con nombres descriptivos
└── loot/                     # Material privado; excluido de Git
    └── users/
```

Usar la misma estructura para otras máquinas. Crear carpetas de servicios solo cuando hagan falta. Para nuevas ejecuciones usar nombres como `2026-11-27_ftp-enum` y guardar formatos Nmap con `-oA scans/services/ftp/2026-11-27_ftp-enum`. No sobrescribir resultados anteriores.

## Hallazgos confirmados

Fuente: [detección de servicios](scans/services/AllPorts.txt).

| Puerto | Servicio observado | Nota |
| --- | --- | --- |
| 21 | vsftpd 2.3.4 | El escaneo informa acceso FTP anónimo |
| 22 | OpenSSH 4.7p1 Debian 8ubuntu1 | SSH disponible |
| 139, 445 | Samba, versión informada 3.0.20-Debian en 445 | El log indica que la negociación SMB2 falla; comprobar compatibilidad del cliente |
| 3632 | distccd | Servicio detectado, sin enumeración adicional guardada |

Las versiones son datos del escaneo, no pruebas por sí solas de explotación.

## Punto de bloqueo

No hay evidencia suficiente para afirmar que la máquina esté bugueada.

- [PORT_21.txt](scans/services/ftp/PORT_21.txt) contiene `ftp-brute` y tiempos límite de diez minutos. El escaneo permanecía en fase NSE; este archivo no contiene un cierre de Nmap.
- [FTP_PORT_21.txt](scans/services/ftp/FTP_PORT_21.txt) también está incompleto. `500 Illegal PORT command` es una respuesta registrada por `ftp-bounce`, no prueba por sí sola de un fallo de la máquina.
- [SMB_PORTS_139_445.txt](scans/services/smb/SMB_PORTS_139_445.txt) incluye scripts broadcast, descubrimiento IPv6 y consultas externas. No está limitado a enumeración SMB del objetivo y tampoco tiene cierre de Nmap. Mantenerlo como registro local, no como resultado SMB limpio.
- No se conservan los comandos completos de esas ejecuciones parciales. No se puede reconstruir exactamente cómo se seleccionaron los scripts.

## Para retomar

1. Confirmar IP de la instancia y dirección de la VPN.
2. Revisar los resultados existentes antes de repetir escaneos.
3. Elegir scripts concretos y previsualizarlos con `nmap --script-help 'ftp-anon,ftp-syst'` o `nmap --script-help 'smb-os-discovery,smb-security-mode'`. Esta previsualización no escanea el objetivo.
4. Registrar el comando completo, fecha, resultado y error exacto de cada prueba. Separar FTP, SMB y distcc para aislar el bloqueo.
5. Anotar las hipótesis descartadas y por qué. Un intento fallido no confirma un bug.

Referencia: [selección de scripts NSE](https://nmap.org/book/man-nse.html). Los comodines seleccionan todos los nombres coincidentes; `all` carga todos los scripts de la base.

## Bitácora

| Fecha | Prueba / comando | Resultado | Siguiente paso |
| --- | --- | --- | --- |
| Pendiente | Retomar instancia | | |

## Writeup

### Enumeración

Pendiente de desarrollar a partir de los resultados enlazados.

### Acceso inicial

Pendiente.

### Escalada de privilegios

Pendiente.

### Lo aprendido

Pendiente.

Para imágenes usar enlaces Markdown relativos, por ejemplo `![Enumeración de servicios](evidence/images/01-servicios.png)`, después de guardar esa imagen. Evitar rutas absolutas o enlaces exclusivos de Obsidian para que funcione también en GitHub.

## Publicación

`loot/` queda fuera de Git. Revisar manualmente capturas, resultados, tokens, contraseñas y flags antes de publicar. El ignore no retira archivos ya versionados. Los logs originales conservan direcciones de red observadas durante las pruebas.

## Archivos reorganizados

Se conservaron intactos los cinco resultados originales: `Reconnaissance/OpenPorts.txt` pasó a `scans/discovery/`; `InformationGathering/AllPorts.txt` a `scans/services/`; los dos resultados FTP a `scans/services/ftp/`; el resultado SMB a `scans/services/smb/`. Las carpetas vacías `Users`, `Scripts` y `Evidence` pasaron a `loot/users`, `scripts` y `evidence`.
