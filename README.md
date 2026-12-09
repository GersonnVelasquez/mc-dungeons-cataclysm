# mc-dungeons-cataclysm

Servidor de Minecraft Java **NeoForge 1.21.1** con mazmorras y jefes, en Docker y expuesto a internet gratis con [playit.gg](https://playit.gg).

| Mod | Qué agrega | Dónde se instala |
|---|---|---|
| [When Dungeons Arise](https://modrinth.com/mod/when-dungeons-arise) | Estructuras y mazmorras enormes | Solo servidor |
| [YUNG's Better Dungeons](https://modrinth.com/mod/yungs-better-dungeons) | Mazmorras vanilla rehechas | Solo servidor |
| [L_Ender's Cataclysm](https://modrinth.com/mod/l_enders-cataclysm) | Jefes difíciles, armas y armaduras | Servidor **y** jugadores |
| [Waystones](https://modrinth.com/mod/waystones) | Piedras para teletransportarse entre lugares ya visitados | Servidor **y** jugadores |
| [Sophisticated Backpacks](https://modrinth.com/mod/sophisticated-backpacks) | Mochilas con mejoras (recoger objetos, imán, comer solo…) | Servidor **y** jugadores |
| [Immersive Aircraft](https://modrinth.com/mod/immersive-aircraft) | Aviones rústicos y dirigibles | Servidor **y** jugadores |
| [Small Ships](https://modrinth.com/mod/small-ships) | Barcos medievales con velas y cañones | Servidor **y** jugadores |
| [GraveStone Mod](https://modrinth.com/mod/gravestone-mod) | Al morir, el inventario queda guardado en una tumba | Servidor **y** jugadores |
| [ChoiceTheorem's Overhauled Village](https://modrinth.com/mod/ct-overhaul-village) | Aldeas más grandes y distintas según el bioma | Solo servidor |
| [Villager Names](https://modrinth.com/mod/villager-names-serilum) | Nombres propios para los aldeanos | Solo servidor |
| [Guard Villagers](https://modrinth.com/mod/guard-villagers) | Guardias que patrullan y defienden las aldeas | Servidor **y** jugadores |
| [Apotheosis](https://modrinth.com/mod/apotheosis) | Encantamientos mejorados, gemas, equipo con rarezas y mobs élite | Servidor **y** jugadores |
| [Mowzie's Mobs](https://modrinth.com/mod/mowzies-mobs) | Criaturas y jefes nuevos | Servidor **y** jugadores |
| [Pufferfish's Skills](https://modrinth.com/mod/skills) + [Default Skill Trees](https://modrinth.com/mod/default-skill-trees) | Árboles de habilidades que se suben con experiencia (tecla **K**) | Servidor **y** jugadores |
| [PVP Flagging](https://modrinth.com/mod/pvp-flagging) | PvP opcional: solo pelean los que lo activan con `/pvpFlag`, y los operadores pueden crear zonas PvP | Servidor **y** jugadores |
| [Distant Horizons](https://modrinth.com/mod/distanthorizons) | Terreno lejano hasta el horizonte; el servidor lo envía a quien tenga el mod en la misma versión | Servidor y, opcional, jugadores |
| [Lithium](https://modrinth.com/mod/lithium), [ModernFix](https://modrinth.com/mod/modernfix) y [FerriteCore](https://modrinth.com/mod/ferrite-core) | Rendimiento: menos CPU por tick, menos RAM y arranque más rápido, sin cambiar el juego | Servidor y, opcional, jugadores |
| [spark](https://modrinth.com/mod/spark) | Mide qué hace lento al servidor (`/spark tps`, `/spark profiler`) | Solo servidor |
| [Custom BattleRoyale](https://modrinth.com/mod/custom-battleroyale) | Partidas tipo Juegos del Hambre en una arena aparte del mundo | Servidor **y** jugadores |
| [Xaero's Minimap](https://modrinth.com/mod/xaeros-minimap) + [Xaero's World Map](https://modrinth.com/mod/xaeros-world-map) | Minimapa y mapa completo; el servidor les manda la posición de todos los jugadores | Servidor y, opcional, jugadores |

Los mods y sus dependencias (bibliotecas como Curios, Balm, GeckoLib o Placebo) se descargan solos desde Modrinth al arrancar.

## Requisitos

- Un servidor Linux con Docker y el plugin `docker compose`.
- 12 GB de RAM o más (el servidor de Minecraft usa 8 GB por defecto).
- Una cuenta gratis en [playit.gg](https://playit.gg).
- Cada jugador necesita su propio **Minecraft Java Edition** original. Bedrock (consola, móvil, Microsoft Store) no puede entrar.

## Levantar el servidor

```bash
git clone https://github.com/GersonnVelasquez/mc-dungeons-cataclysm.git
cd mc-dungeons-cataclysm
cp .env.example .env
nano .env
```

En `.env` rellena:

- `PLAYIT_SECRET_KEY`: en playit.gg entra a **Add Agent → Docker** y copia la clave secreta.
- `MC_OPS`: tu nick de Minecraft, para tener permisos de operador.
- `MC_MEMORY`: RAM del servidor (por defecto `10G`). Usa la configuración de memoria de Aikar, que evita pausas largas al limpiar la memoria.
- `RCON_PASSWORD`: una contraseña cualquiera; con ella los respaldos automáticos le piden al servidor que pause el guardado mientras copian el mundo. Genera una con `openssl rand -hex 16`.

Arranca todo:

```bash
docker compose up -d
docker compose logs -f minecraft
```

El primer arranque tarda unos minutos (descarga NeoForge, los mods y genera el mundo). Está listo cuando aparece `Done (...)! For help, type "help"`.

## Exponerlo a internet con playit.gg

1. En el panel de playit.gg el agente aparecerá como conectado.
2. Crea un túnel de tipo **Minecraft Java** con dirección local `127.0.0.1` y puerto `25565`.
3. playit te da una dirección fija (por ejemplo `algo.joinmc.link`). Esa es la que compartes.

No hace falta abrir puertos en el router. Cualquiera con la dirección y un Minecraft original puede entrar: no hay lista blanca.

## Qué instalan los jugadores

1. Instalar [Modrinth App](https://modrinth.com/app) o [Prism Launcher](https://prismlauncher.org) e iniciar sesión con la cuenta de Microsoft.
2. Crear una instancia **NeoForge 1.21.1**.
3. Agregar estos mods; sus dependencias se instalan solas. Sin ellos no se puede entrar al servidor:
   - L_Ender's Cataclysm
   - Waystones
   - Sophisticated Backpacks
   - Immersive Aircraft
   - Small Ships
   - GraveStone Mod
   - Guard Villagers
   - Apotheosis
   - Mowzie's Mobs
   - Pufferfish's Skills
   - Default Skill Trees
   - PVP Flagging
   - Custom BattleRoyale
4. Multijugador → Agregar servidor → la dirección de playit.

Pufferfish's Skills e Iris usan la misma tecla (**K**); hay que cambiar una en **Opciones → Controles**.

Lo más fácil es que el administrador exporte su instancia de Modrinth App como modpack (tres puntos de la instancia → **Export**) y los demás la importen con **+ → Import**: quedan con los mismos mods y versiones.

When Dungeons Arise y YUNG's Better Dungeons no hacen falta en el cliente: las estructuras las genera el servidor.

Opcionales, cada jugador decide (no hacen falta para entrar):

| Mod | Para qué |
|---|---|
| Sodium | Más FPS |
| ModernFix, FerriteCore, ImmediatelyFast, Entity Culling, More Culling, Dynamic FPS | Más FPS y menos RAM; Dynamic FPS además baja los FPS con el juego minimizado. Ninguno cambia el juego |
| Iris Shaders | Cargar shaders; necesita Sodium. Después, en **Add content → Shaders**, instalar uno como Photon Shaders |
| Distant Horizons | Ver hasta el horizonte; como el servidor también lo tiene, el terreno lejano llega solo si tienes la misma versión que el servidor |
| JEI | Ver todos los objetos y sus recetas; buscar `@cataclysm` para ver los del mod |
| Xaero's Minimap + Xaero's World Map | Minimapa, mapa completo (**M**) y waypoints (**B**), con todos los jugadores marcados |
| Xaero's Maps x Waystones | Muestra las waystones en el mapa de Xaero's |

Con shaders y Distant Horizons conviene darle 6–8 GB de RAM a la instancia (**Settings → Java and memory**).

Con Xaero's, todos ven a todos en el mapa, también en la arena y con el PvP activo, y además salen marcas sobre los jugadores a través de las paredes. Esas marcas se apagan en los ajustes del minimapa (**Y**) con **In-World Tracked Players**.

## PvP

Un jugador solo puede lastimar a otro si **los dos** tienen el PvP activo. Cada uno lo maneja desde el chat:

| Comando | Qué hace |
|---|---|
| `/pvpFlag` | Activa o apaga tu PvP |
| `/pvpFlag on` / `/pvpFlag off` | Lo activa / lo apaga |
| `/pvpFlag status` | Dice si lo tienes activo |

- Quien tiene el PvP activo lleva una daga roja junto al nombre.
- Apagarlo tarda 15 segundos, y se cancela si en ese tiempo pegas o te pega otro jugador.
- Al morir se apaga solo.

Los operadores pueden crear zonas PvP: un rectángulo entre dos esquinas, a cualquier altura, en la dimensión donde estén. Al entrar, el PvP se activa solo y no se puede apagar adentro; al salir sigue activo hasta usar `/pvpFlag off`.

```
/pvpZone add arena 100 200 140 240 5
/pvpZone list
/pvpZone remove arena
```

`100 200` y `140 240` son las coordenadas X y Z de dos esquinas opuestas (se ven con **F3**). El último número son los bloques alrededor de la zona donde avisa que estás por entrar.

Los tiempos y el estado al morir o al conectarse se cambian en `data/world/serverconfig/pvp_flagging-server.toml`.

## Juegos del Hambre

La arena es el mapa [Downstream](https://www.planetminecraft.com/project/downstream-survival-games-map/) de Schnogot, hecho con eti28 y flashced. Es una isla de unos 400 × 300 bloques con cascadas, ruinas, túneles y 166 cofres, y la cornucopia en el centro (X 0, Z 0) con 24 pedestales. Vive en una dimensión aparte, `hambre:arena`, donde siempre es de día y alrededor solo hay vacío. El autor permite usarlo en servidores dando crédito; el mapa no está en este repo.

### Instalar el mapa (una sola vez)

1. Descarga el mapa desde su página. Es de Minecraft 1.7, y el servidor no puede convertir mapas tan viejos dentro de una dimensión nueva (`Unknown dimension type` en el log), así que primero se convierte con un servidor vanilla 1.21.1 vacío: pon la carpeta `region` del mapa en `world/DIM1/region` de ese servidor y arráncalo una vez con `java -jar server.jar --forceUpgrade --nogui`. Se usa el End porque conserva la altura antigua (0 a 255), igual que la dimensión de la arena.
2. Con el servidor detenido, deja esa carpeta `world/DIM1/region` ya convertida en `data/world/dimensions/hambre/arena/region`. Los archivos tienen que quedar del mismo dueño que el resto del mundo:

   ```bash
   sudo chown -R --reference=data/world data/world/dimensions
   ```

3. Arranca el servidor y, con nadie conectado, prepara la arena:

   ```bash
   docker exec mc-dungeons rcon-cli function hambre:arena/preparar
   ```

   Carga el mapa por partes, arma un lobby flotante al sur de la isla y marca la arena como zona PvP de PVP Flagging. Termina cuando en los logs sale `Arena lista`.

### Jugar una partida

1. El operador abre la partida con `/function hambre:partida/preparar`. A todos les llega un mensaje con dos botones.
2. Cada jugador que quiera jugar guarda sus cosas en un cofre (**al empezar la partida se vacía el inventario**), va al lobby de la arena con `/battleroyale game toLobby` y, ya ahí, se une con `/battleroyale team join`. El mod solo cuenta a quien está dentro de la arena: unirse desde el mundo normal no sirve.
3. El operador empieza con `/function hambre:partida/empezar`. Cada jugador aparece en un pedestal alrededor de la cornucopia, con 10 segundos sin recibir daño.

- Se juega en modo aventura: no se rompen ni se ponen bloques, y los cofres se llenan solos cuando alguien se acerca.
- La zona empieza a cerrarse a los 5 minutos y llega a la cornucopia en unos 20; fuera de ella se pierde vida.
- Quien muere pasa a espectador. Gana el último en pie y todos vuelven al lobby.
- En el lobby, pisar el bloque de oro devuelve al spawn del mundo normal, en modo supervivencia y con el PvP apagado. Quien se unió y ya no quiere jugar sale antes del equipo con `/battleroyale team leave`.
- `/function hambre:partida/parar` cancela la partida y regresa a todos al lobby.
- Para probar solo, invoca un mob en el lobby y agrégalo como rival: `/summon minecraft:pig ~ ~ ~` y luego `/battleroyale team add @e[type=minecraft:pig,limit=1,sort=nearest] 2`.

Usa siempre estas funciones en vez de `/battleroyale game load`, `init`, `start` o `stop` directos. El mod juega la partida en la dimensión donde se escribe el comando, así que desde el mundo normal la partida se movería ahí.

Equipos, tiempos, lobby y botín se cambian en `config/battleroyale/`; esos archivos se copian al servidor en cada arranque.

Desde que se abre la primera partida y hasta reiniciar el servidor, `/battleroyale game toLobby` lleva a cualquier jugador al lobby, juegue o no. El mod no permite quitarlo.

## Kits gratis

Cinco bloques de comando con un botón encima. Al presionar el botón, el jugador que está al lado recibe el kit, las veces que quiera.

| Bloque | Qué da |
|---|---|
| Kit de avión | Biplano, ballesta pesada, cuatro mejoras (motor de Nether, caldera de acero, refuerzo del casco y giroscopio), 64 flechas, 16 cohetes y 16 bloques de carbón |
| Cohetes | 64 cohetes de duración 3, los que más impulsan |
| Flechas | 64 flechas, la munición de la ballesta pesada |
| Carbón | 64 bloques de carbón, el combustible del biplano |
| Set de hierro | Casco, peto, pantalones, botas, espada y escudo |

El biplano llega desarmado. Colócalo y, en su inventario, pon la ballesta en la ranura del arma, las mejoras en sus cuatro ranuras, el carbón en la de combustible y los cohetes en la de propulsión. Las flechas van en el resto del inventario del avión, que es de donde las toma la ballesta.

Para poner los bloques, el operador se para donde los quiere, mira hacia ese lado y escribe:

```
/function kits:construir
```

Quedan en fila, tres bloques adelante. Correrla otra vez parado en el mismo lugar cambia los bloques y letreros viejos por los nuevos. Para quitarlos, rómpelos en creativo y borra los letreros con `/kill @e[type=minecraft:text_display,tag=kits,distance=..8]`.

Lo que da cada bloque está en `datapacks/kits/data/kits/function/` y se copia al servidor en cada arranque.

## Comandos útiles

Ejecutar un comando en la consola del servidor:

```bash
docker exec mc-dungeons rcon-cli op NickDeAlguien
docker exec mc-dungeons rcon-cli say Reinicio en 5 minutos
```

Consola interactiva (salir con `Ctrl+P` y luego `Ctrl+Q`, no con `Ctrl+C`):

```bash
docker attach mc-dungeons
```

Detener, reiniciar y actualizar imágenes:

```bash
docker compose down
docker compose restart minecraft
docker compose pull && docker compose up -d
```

Copias de seguridad: el contenedor `mc-backups` copia `data/` en `backups/` cada 12 horas mientras haya gente jugando y borra las de más de 7 días. Deja fuera los mods, los logs y la base de datos de Distant Horizons, que se vuelve a generar sola. Para hacer una en este momento:

```bash
docker compose exec backups backup now
```

Volver a un respaldo. Dentro del archivo las rutas son relativas a `data/`, y esto saca solo el mundo. La primera vez instala `zstd`, que abre ese formato:

```bash
sudo apt install -y zstd
docker compose stop minecraft
mv data/world data/world-antes-de-restaurar
tar -xf backups/world-AAAAMMDD-HHMMSS.tar.zst -C data ./world
docker compose start minecraft
```

Ver si el servidor se atrasa: en el juego, como operador, `/spark tps` muestra los TPS y cuánto tarda cada tick, con los picos. Para ver qué consume ese tiempo, `/spark profiler start` y, unos minutos después, `/spark profiler stop`, que da un enlace con el detalle; ese informe se sube a la página de spark.

Empezar un mundo nuevo (el anterior queda guardado en `backups/`):

```bash
docker compose stop minecraft
mkdir -p backups
mv data/world backups/world-$(date +%F)
docker compose start minecraft
```

El mundo nuevo usa la semilla de `SEED` en `docker-compose.yml`: 2786386421968123439, que aparece en un valle entre montañas (Jagged Peaks) y un bosque de cerezos, con una aldea de llanura en X 64, Z -192 y océano a los lados. Para otro terreno, cambia `SEED` antes de mover el mundo, o quítala para que salga uno al azar.

Se conservan los operadores y la configuración de `data/config`. Se pierde todo lo que vive en el mundo: terreno, inventarios, waystones, progreso de habilidades, zonas PvP y la configuración por mundo (`serverconfig`). Para volver al mundo anterior, detén el servidor y devuelve esa carpeta a `data/world`.

Cada jugador debe borrar en su instancia las carpetas de este servidor dentro de `xaero/minimap`, `xaero/world-map` y `Distant_Horizons_server_data`. Si no, verá el mapa y el horizonte del mundo anterior.

## Generar el mapa por adelantado

Con el terreno ya generado, explorar no obliga al servidor a crearlo en el momento, que es lo que más lo atrasa. Conviene hacerlo cuando nadie esté jugando, porque usa casi toda la CPU. Distant Horizons 3.3.3 tumba el servidor si Chunky está instalado, así que mientras se pregenera, Chunky toma su lugar:

```bash
MC_HORIZON_MOD=chunky docker compose up -d
docker compose logs -f minecraft
```

Cuando salga `Done (...)!`, sal de los logs con `Ctrl+C` y arranca la generación:

```bash
docker exec mc-dungeons rcon-cli chunky spawn
docker exec mc-dungeons rcon-cli chunky radius 2000
docker exec mc-dungeons rcon-cli chunky quiet 60
docker exec mc-dungeons rcon-cli chunky start
```

Eso genera un cuadrado de 4000 × 4000 bloques alrededor del spawn y muestra el avance cada minuto en `docker compose logs -f minecraft`. `chunky pause` lo detiene guardando el avance y `chunky continue` lo retoma, también después de un reinicio. Cuando termine, vuelve a Distant Horizons:

```bash
docker exec -u 1000 mc-dungeons sh -c 'rm -f /data/mods/Chunky-*.jar'
docker compose up -d
```

## Actualizaciones de mods

En cada arranque el servidor descarga la última versión compatible de cada mod. Si después de un reinicio alguien no puede entrar por "versión distinta", que actualice sus mods en el launcher (en Modrinth App, **Content → Update all**).

Distant Horizons no da ese aviso: con otra versión se entra igual, pero el terreno lejano deja de llegar del servidor y cada uno ve solo lo que ya recorrió. Se arregla actualizándolo igual que los demás mods.

NeoForge queda fijo en `NEOFORGE_VERSION` (21.1.268), para que un reinicio no intente instalar otra versión. Para actualizarlo, cambia ese valor.

Distant Horizons genera el terreno lejano en el servidor y lo guarda dentro de `data/`, así que usa más CPU y disco mientras haya jugadores explorando. En el servidor está limitado a 2 hilos para que no le quite CPU al juego. Ese ajuste vive en `data/config/DistantHorizons.toml` y se cambia con este comando, que aplica en el siguiente reinicio:

```bash
docker exec -u 1000 mc-dungeons sed -i -E 's/^(\s*numberOfThreads = ).*/\12/' /data/config/DistantHorizons.toml
```

## Problemas comunes

- **`PKIX path building failed` en los logs:** un firewall de la red está interceptando o bloqueando HTTPS. El servidor necesita salir sin inspección SSL hacia `*.mojang.com`, `*.minecraft.net`, `*.minecraftservices.com`, `*.modrinth.com`, `*.neoforged.net` y `*.playit.gg`.
- **El servidor se cae al arrancar con `Chunky is not loaded`:** Distant Horizons 3.3.3 intenta usar Chunky antes de que Chunky termine de cargar. No instales los dos juntos; para pregenerar, usa el cambio de [Generar el mapa por adelantado](#generar-el-mapa-por-adelantado).
- **El mapa de Xaero's sale vacío o faltan waypoints:** el servidor elige qué mapa usa cada mundo, y puede haber elegido uno nuevo. Abre el mapa (**M**), haz clic en el ícono de abajo a la izquierda, elige el mapa anterior en la lista de arriba y confirma; los waypoints vuelven con él.

## Agregar más mods

Añade el *slug* de Modrinth (la última parte de la URL del mod) a `MODRINTH_PROJECTS` en `docker-compose.yml` y ejecuta `docker compose up -d`. El mod debe tener versión **NeoForge 1.21.1**. Si el mod agrega objetos, mobs o bloques, los jugadores también deben instalarlo.

Estos mods tienen versión NeoForge 1.21.1 y encajan con este servidor:

- Clases: `wizards`, `paladins-and-priests`, `rogues-and-warriors`, `archers` (RPG Series)
- Niveles y habilidades: `skills` (Pufferfish's Skills)
- Loot con rarezas: `apotheosis`

## ¿Por qué NeoForge y no Fabric?

L_Ender's Cataclysm y Apotheosis solo existen para Forge/NeoForge. Fabric y NeoForge no se pueden mezclar en el mismo servidor, así que NeoForge es el único loader que soporta todos los mods. La 1.21.1 es la versión con más mods al día en NeoForge.

Mundo existente: las estructuras nuevas solo aparecen en zonas que todavía no se han explorado.
