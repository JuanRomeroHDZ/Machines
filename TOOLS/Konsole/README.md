# Configuración de Konsole

Incluye el perfil Parrot, colores HTBFocus, completados adicionales para Bash y la configuración que permite usar `cat` como `batcat` dentro de Konsole. También incluye `md` si tienes instalado `glow`.

## Instalar en otra PC

En Debian o Parrot, abre una terminal en esta carpeta y ejecuta:

```bash
./install.sh
```

El instalador usa `sudo` para instalar Konsole, Bash completion, bat y la fuente Hack. Guarda una copia de cada archivo que reemplaza en `~/.local/state/konsole-migration-backups/` y añade la carga a `.bashrc` sin sustituirlo. Abre una pestaña nueva al terminar.

Si ya tienes las dependencias instaladas, usa `./install.sh --no-packages`. En otras distribuciones, instala los equivalentes y usa esa opción. Se necesita que el ejecutable se llame `batcat`; si tu distribución lo llama `bat`, instala o crea el enlace correspondiente.

`bashrc-referencia` e `inputrc-referencia` son copias para consultar. Se preserva la configuración de entrada de la otra PC. Las herramientas de pentesting no están incluidas y sus completados dependen de las versiones instaladas. La configuración del panel de Plasma y los atajos globales tampoco están incluidos.

Para usar el cat tradicional, ejecuta `command cat`.
