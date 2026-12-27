# FF7 Remake Intergrade en Steam Deck OLED: 40 fps reales, 80 con LSFG

Configuración probada en una Steam Deck OLED con la versión de Steam (diciembre de 2026).
Se apoya en [wiggyoats/ff7r-steamdeck](https://github.com/wiggyoats/ff7r-steamdeck), que instala los mods.
Este repo solo contiene los ajustes; **no incluye las DLL de los mods**, que son de sus autores.

## Resultados

Lecturas de la barra de rendimiento en combates de la misma estación. Son orientativas, no un benchmark controlado.

| Configuración | Fps | Peor fotograma visible | Consumo |
|---|---:|---:|---:|
| FSR 4.1, escala 67% | 37 | 105 ms | 22,2 W |
| FSR 4.1, escala 58% | 42 | 32 ms | 22,2 W |
| Escala 58%, límite 80 y LSFG x2 | 80 (unos 40 reales) | 12,8 ms | 18,8 W |

## Instalación

1. Abre el juego una vez sin mods y ciérralo. Pasa a modo Escritorio.
2. Descarga [FFVIIHook](https://www.nexusmods.com/finalfantasy7remake/mods/74) (1.8d o posterior). Copia **solo** `xinput1_3.dll` en
   `FINAL FANTASY VII REMAKE/End/Binaries/Win64`, junto a `ff7remake_.exe`. No lo dejes en la raíz del juego.
3. Instala Luma, OptiScaler y FF7RemakeFix con el script de wiggyoats (fijado al commit que se revisó):

   ```bash
   curl -fLO https://raw.githubusercontent.com/wiggyoats/ff7r-steamdeck/7cfcf14bdf29728e92641246649790dc78237ea9/install.sh
   bash install.sh --preset 40 --scale 58
   ```

   Descarga versiones de Luma y OptiScaler modificadas por su autor. El script verifica los hashes, pero aquí no se han analizado esos binarios.
4. Aplica los ajustes de este repo, desde su carpeta:

   ```bash
   bash aplicar.sh
   ```

5. Parámetros de lanzamiento en Steam:

   ```
   WINEDLLOVERRIDES="xinput1_3,dsound,dxgi=n,b" %command% -dx11
   ```

6. En el juego: **1280x800** (sustituye a 3840x2160) y **60 fps**. En el menú `···`: límite de **40 fps**.

## LSFG (opcional)

Necesitas [Lossless Scaling](https://store.steampowered.com/app/993090/Lossless_Scaling/) (de pago, rama `lsfg-vk`) y
[decky-lsfg-vk](https://github.com/xXJSONDeruloXx/decky-lsfg-vk).

- Multiplicador **2x**, Flow Scale **70%**, Performance Mode activado.
- Límite de `···` en **80**. Sin LSFG, vuelve a 40.

## Mando

Si el juego muestra números en vez de A/B/X/Y, cambia en Options > Controller Settings, columna *Description*:

| Acción | Botón |
|---|---|
| Interact / Talk | Y (4) |
| Show Stats | L1 (5) |
| Dash / Guard | R1 (6) |
| Dash | L3 (9) |

No pulses Menú (8) en esa pantalla: es *Reset All*.

## Problemas

- **"FFVIIHook: unsupported game version":** busca una segunda `xinput1_3.dll` fuera de `Win64` y quítala. Si solo hay una, puede que el juego se haya actualizado y haga falta un FFVIIHook más nuevo.
- **Quitar el menú de OptiScaler:** tecla Insert; se puede asignar a L4 con Steam Input.
- **Siguen las caídas:** texturas y sombras en Low; después, baja `r.ScreenPercentage` a 54 o 50.
- **Volviste a ejecutar `install.sh`:** reescribe el `Engine.ini`. Ejecuta otra vez `aplicar.sh`.
- **Deshacer:** `bash aplicar.sh --restaurar`. Para quitar los mods, `bash install.sh --uninstall`, borra `xinput1_3.dll` y los parámetros de lanzamiento.

## Qué hace el Engine.ini

Las líneas de escala, sombras en cascada, niebla y transparencias vienen de la guía de wiggyoats, medidas por su autor.
Las cuatro últimas (desenfoque, sombras de focos, sombras pequeñas y de contacto) se añadieron para las caídas en ciertas escenas.
Con el conjunto dejaron de verse, pero no se midió cada línea por separado.

## Créditos

[wiggyoats](https://github.com/wiggyoats/ff7r-steamdeck), [Luma](https://github.com/Filoppi/Luma-Framework),
[OptiScaler](https://github.com/optiscaler/OptiScaler), [FF7RemakeFix](https://codeberg.org/Lyall/FF7RemakeFix) (Lyall),
FFVIIHook (emoose), [decky-lsfg-vk](https://github.com/xXJSONDeruloXx/decky-lsfg-vk) y lsfg-vk. Proyecto no afiliado a ninguno de ellos.
