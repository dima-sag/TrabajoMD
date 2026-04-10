# TrabajoMD — Cronómetro para Garmin

App de cronómetro para relojes Garmin, escrita en **Monkey C** con el
**Connect IQ SDK**.

## Funcionalidades

- Cronómetro con precisión de centésimas de segundo (formato `mm:ss.cc`
  y `h:mm:ss` a partir de 1 hora).
- Iniciar / pausar con el botón `START`.
- Registrar vueltas (laps) con el botón `DOWN` o `UP` mientras corre.
- Reiniciar con `DOWN` cuando está en pausa.
- Refresco a 10 Hz mientras está activo.
- Indicador visual: tiempo en verde cuando corre, blanco cuando está pausado.

## Controles

| Botón          | Acción                                         |
| -------------- | ---------------------------------------------- |
| `START`        | Iniciar / pausar el cronómetro                 |
| `DOWN`         | Vuelta (corriendo) / Reiniciar (pausado)       |
| `UP`           | Vuelta (mientras corre)                        |
| `BACK`         | Salir de la app                                |

## Estructura del proyecto

```
.
├── manifest.xml                       # Manifest de Connect IQ
├── monkey.jungle                      # Configuración de build
├── source/
│   ├── CronometroApp.mc               # Clase AppBase — punto de entrada
│   ├── CronometroView.mc              # Lógica del cronómetro y dibujado
│   └── CronometroDelegate.mc          # Manejo de botones/gestos
└── resources/
    ├── strings/strings.xml            # Nombre de la app
    ├── layouts/layout.xml             # Placeholder de layouts
    └── drawables/
        ├── drawables.xml              # Declaración del icono
        └── launcher_icon.png          # Icono 40x40 RGBA
```

## Dispositivos soportados

Declarados en `manifest.xml`:

- Fenix 6 / 6S / 6 Pro, Fenix 7 / 7S / 7X
- Forerunner 245 / 245 Music / 255 / 255S / 955
- Venu / Venu 2 / Venu 2S / Venu 3
- Vivoactive 4 / 4S

Se puede añadir más dispositivos editando la sección `<iq:products>`
del `manifest.xml`.

## Cómo compilar e instalar

Se necesita el
[Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) de Garmin
y una clave de desarrollador (`developer_key`).

```bash
# Compilar para un dispositivo concreto (ej. fenix7)
monkeyc -d fenix7 \
        -f monkey.jungle \
        -o Cronometro.prg \
        -y /ruta/a/developer_key

# Ejecutar en el simulador
connectiq
monkeydo Cronometro.prg fenix7
```

Para instalar en un reloj real, copia `Cronometro.prg` a la carpeta
`GARMIN/APPS/` del reloj mientras esté conectado por USB.

## Notas técnicas

- El `Timer` interno se crea una sola vez en `initialize()` y se
  arranca / detiene con `start()` y `pause()`, así se evita la
  acumulación de instancias.
- `System.getTimer()` devuelve milisegundos monotónicos, por lo que
  el cronómetro no se ve afectado por cambios de la hora del sistema.
- El icono está generado como PNG RGBA de 40x40 px, válido para la
  mayoría de dispositivos modernos (se escala automáticamente en los
  de resolución más alta).
