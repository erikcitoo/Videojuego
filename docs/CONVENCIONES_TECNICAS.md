# Convenciones Técnicas Oficiales de Desarrollo

**Repositorio:** [erikcitoo/Videojuego](https://github.com/erikcitoo/Videojuego) | **Motor:** GDevelop 5 | **Equipo:** 7 Integrantes

El presente documento establece los estándares de ingeniería y diseño técnico obligatorios para la producción de nuestro videojuego. La sincronización de siete personas sobre un único repositorio Git requiere un seguimiento estricto de estas pautas para evitar la corrupción de datos, conflictos irresolubles en archivos JSON y pérdida de trabajo.

---

## 1. Propósito de las Convenciones Técnicas

En un entorno colaborativo multidisciplinar de 7 integrantes, las convenciones técnicas son un protocolo de seguridad operativa indispensable. Su cumplimiento estricto garantiza:

* **Unicidad en el panel global:** Evitar el colapso del gestor de recursos de GDevelop 5 impidiendo que dos integrantes registren elementos homónimos o sobrescriban configuraciones ajenas.
* **Integridad en rutas de compilación:** Garantizar rutas relativas limpias que no fallen al compilar para Web, escritorio o móviles debido a caracteres invisibles, espacios o signos diacríticos.
* **Cohesión visual y espacial:** Eliminar discrepancias dimensionales y de relación de aspecto entre el arte modular, los decorados y los objetos programables.
* **Modularidad y desacoplamiento lógico:** Permitir que los programadores trabajen en eventos externos concurrentes sin sobrescribir la lógica global ni bloquear la rama principal `main`.

---

## 2. Nomenclatura de Archivos y Recursos (`snake_case`)

### Regla Estricta de Escritura

Todo archivo introducido en la carpeta `assets/`, así como cada objeto, animación, variable y grupo declarado dentro de GDevelop 5, debe seguir estas tres reglas:

1. **Minúsculas exclusivas:** Queda prohibido el uso de mayúsculas (ni `camelCase` ni `PascalCase` en identificadores de recursos o archivos).
2. **Separación por guion bajo:** Las palabras compuestas se unen únicamente con el carácter `_`.
3. **Prohibición de caracteres no estándar:** Prohibido el uso de espacios, tildes, la letra `ñ`, diéresis y signos especiales (`-`, `#`, `%`, `&`, `(`, `)`).

### Ejemplos Comparativos

| Contexto / Tipo | Correcto (Permitido) | Incorrecto (Prohibido) | Motivo del Rechazo |
| :--- | :--- | :--- | :--- |
| **Sprite de personaje** | `plr_correr_01.png` | `Jugador Corriendo (1).png` | Contiene mayúsculas, espacios y paréntesis. |
| **Audio de combate** | `sfx_golpe_jefe.ogg` | `Daño Jefe final.wav` | Contiene letra `ñ`, mayúsculas y espacios. |
| **Textura de entorno** | `env_suelo_piedra.png` | `Suelo-Piedra#2.png` | Contiene guion medio, mayúsculas y símbolo `#`. |
| **Elemento de UI** | `ui_barra_vida.png` | `Barra de Vida!.png` | Contiene espacios, mayúsculas y exclamación. |
| **Bucle musical** | `bgm_combate_fase1.ogg` | `música combate.ogg` | Contiene tilde y espacio en blanco. |

### Tabla de Prefijos Obligatorios por Área y Responsable

| Prefijo | Área Funcional | Responsables | Carpeta Destino | Ejemplos de Implementación |
| :--- | :--- | :--- | :--- | :--- |
| `plr_` | Protagonista | Alexis y Marta | `assets/personajes/` | `plr_jugador`, `plr_espada`, `plr_correr_01.png` |
| `boss_` / `ene_` | Jefes y Enemigos | Pablo y Marta | `assets/personajes/` | `boss_guardian`, `ene_centinela`, `boss_ataque_01.png` |
| `env_` | Escenarios y Props | Laura | `assets/escenarios/` | `env_suelo_piedra`, `env_plataforma_movil`, `env_fondo_bosque.png` |
| `ui_` | Interfaz y HUD | Jaume | `assets/ui/` | `ui_barra_vida`, `ui_boton_jugar`, `ui_icono_moneda.png` |
| `sfx_` | Efectos de Sonido | Adrián | `assets/audio/` | `sfx_salto.ogg`, `sfx_golpe_espada.ogg` |
| `bgm_` | Música y Ambientes | Adrián | `assets/audio/` | `bgm_menu.ogg`, `bgm_combate_jefe.ogg` |

---

## 3. Convenciones de Programación, Variables y Eventos

### Jerarquía y Prefijos de Variables en GDevelop 5

Para evitar ambigüedad en el motor sobre el ciclo de vida del dato, se establecen los siguientes prefijos según el alcance:

* **Variables Globales (`g_`):** Almacenan datos persistentes a lo largo de toda la ejecución y entre transiciones de escenas.
  * *Ejemplos:* `g_vida_maxima`, `g_nivel_actual`, `g_jefe_derrotado`, `g_volumen_musica`.
* **Variables de Escena (`s_`):** Almacenan estados temporales específicos de un nivel o pantalla. Se destruyen al cambiar de escena.
  * *Ejemplos:* `s_fase_combate`, `s_tiempo_restante`, `s_enemigos_vivos`.
* **Variables de Objeto (Sin prefijo):** Modificadores intrínsecos de cada instancia individual del juego.
  * *Ejemplos:* `hp`, `hp_max`, `velocidad`, `estado`, `puede_atacar`, `danio`.

### Grupos de Objetos Compartidos (*Object Groups*)

Queda prohibido programar condiciones directas hacia instancias aisladas en eventos generales. Todas las comprobaciones de impacto, colisión y cinemática deben evaluar los siguientes grupos estandarizados:

* `Grupo_Suelos`: Superficies transitables sólidas.
* `Grupo_Paredes`: Límites laterales que bloquean el avance o permiten mecánicas de salto de muro.
* `Grupo_Enemigos`: Cualquier entidad hostil pasiva o activa.
* `Grupo_Danio_Jugador`: Proyectiles, filos o hitboxes emitidos por el protagonista.
* `Grupo_Danio_Enemigo`: Ataques, trampas o proyectiles capaces de infligir daño al jugador.
* `Grupo_Interactuables`: Palancas, cofres, puertas o NPCs que admiten interacción.

### Organización de Hojas de Eventos Externas (*External Event Sheets*)

Para que Alexis, Pablo y Erik puedan programar concurrentemente sin generar colisiones en el archivo central del proyecto:

* **Aislamiento de código:** Cada programador trabajará exclusivamente en su hoja externa asignada. El archivo maestro `Videojuego.json` solo se abrirá para incluir la hoja externa como enlace.
* **Estructura por bloques colapsables:** Todo bloque de eventos debe estar encapsulado en un grupo visual superior con la siguiente sintaxis en mayúsculas:
  * `=== INICIALIZACION ===`
  * `=== MOVIMIENTO ===`
  * `=== COMBATE Y COLISIONES ===`
  * `=== CAMARA Y EFECTOS ===`
* **Documentación interna:** Cualquier cálculo algebraico no elemental, temporizador compuesto o máquina de estados debe acompañarse de un comentario descriptivo justo encima del evento.

---

## 4. Escala, Capas (*Layers*), Cámara y Colisiones

### Resolución Base y Cuadrícula

* **Resolución nativa:** El proyecto se renderiza a un formato fijo panorámico 16:9 (`1280x720` o `1920x1080` según el estándar del equipo). Ningún integrante puede modificar la configuración de pantalla en el gestor del proyecto.
* **Rejilla (*Grid*):** Toda disposición de escena debe ajustarse a bloques múltiplos de base binaria (`32x32` px o `64x64` px).
* **Elementos 3D (si aplican):** Mantener factores de escala `1.0` en exportaciones glTF y ubicar la distancia de plano de recorte lejano (*Far Clip*) alineada con los parámetros visuales aprobados.

### Jerarquía Estándar de Capas (*Layers*)

En todas las escenas del juego, la disposición vertical de capas en el panel de GDevelop debe mantener el orden estricto de abajo hacia arriba:

1. **`Fondo`:** Capa inferior. Planos lejanos, cielo y elementos sin física que se mueven por paralaje.
2. **`Escenario`:** Bloques sólidos, muros, trampas estáticas y plataformas físicas.
3. **`Capa base` (o `Juego`):** Instancias dinámicas: protagonista, enemigos, jefes, proyectiles y consumibles.
4. **`Efectos`:** Sistemas de partículas, iluminación puntual dinámica, destellos de daño y transiciones.
5. **`UI`:** Capa superior fija (cámara sin desplazamiento). Marcadores de salud, recuento de objetos y menús contextuales.

### Máscaras de Colisión (*Hitboxes*) y Puntos de Origen

* **Optimización de Hitboxes:** Se prohíben las máscaras automáticas por defecto. Toda máscara debe ajustarse manualmente mediante cajas convexas mínimas en torno al cuerpo real del personaje o plataforma, eliminando por completo los bordes transparentes.
* **Punto `Origin`:** El punto de origen debe mantenerse idéntico en todos los fotogramas y animaciones de un objeto (preferentemente en el punto medio inferior / pies: `X = ancho / 2`, `Y = alto`). Un cambio en el origen entre fotogramas provocará saltos y vibraciones visuales en el motor.

---

## 5. Formatos y Límites Técnicos de Archivos Multimedia

Los activos deben integrarse optimizados desde su creación para mantener el peso del repositorio bajo control:

| Recurso | Carpeta Asignada | Formatos Permitidos | Requisitos y Restricciones Técnicas |
| :--- | :--- | :--- | :--- |
| **Sprites y Personajes** | `assets/personajes/` | `.png` | Transparencia limpia de 8-bit/32-bit. Sin márgenes sobrantes. Máximo `512x512` px por fotograma. |
| **Escenarios y Fondos** | `assets/escenarios/` | `.png`, `.jpg` | Tilesets configurados en potencias de 32 (`32x32`, `64x64`). Fondos completos máximo `1920x1080` px. |
| **Modelos Tridimensionales** | `assets/escenarios/`, `assets/personajes/` | `.glb` | Texturas integradas y optimizadas dentro del archivo empaquetado. Escala `1.0` normalizada. |
| **Interfaz y Tipografía** | `assets/ui/` | `.png`, `.ttf`, `.otf` | Iconos exportados a PNG limpio. Toda fuente debe alojarse obligatoriamente aquí antes de enlazarse. |
| **Efectos Sonoros (SFX)** | `assets/audio/` | `.ogg` (óptimo), `.wav` | Duración menor a 3 segundos. Volumen normalizado a `-6 dB` para evitar saturación y recortes. |
| **Música de Fondo (BGM)** | `assets/audio/` | `.ogg`, `.mp3` | Audio estéreo a `44.1 kHz`, tasa de bits entre `128 kbps` y `192 kbps` para contener el tamaño del repositorio. |

---

## 6. Lista de Verificación Rápida antes de Subir Cambios (Checklist QA)

Cada uno de los 7 integrantes debe verificar rigurosamente estos 5 puntos antes de publicar desde **Mis cambios** en Fallera Studio.

- [ ] **1. Ubicación y sintaxis de recursos:** Cada archivo nuevo se encuentra en su subcarpeta correspondiente dentro de `assets/` y su nombre respeta la norma `snake_case` (únicamente minúsculas, guiones bajos, sin tildes ni espacios).
- [ ] **2. Nombres y prefijos validados:** Todos los objetos, animaciones y variables nuevas contienen su identificador obligatorio (`plr_`, `boss_`, `ene_`, `env_`, `ui_`, `g_`, `s_`).
- [ ] **3. Asignación correcta de capas:** Ningún objeto dinámico se encuentra en `Fondo` ni ningún elemento del HUD se encuentra en `Capa base`. Todos están en su *layer* correspondiente.
- [ ] **4. Comprobación en Vista Previa:** Se ha corrido la vista previa local sin errores de consola, texturas faltantes o comportamientos anómalos, y se ha cerrado la ventana de prueba.
- [ ] **5. Guardado e integridad de sesión:** Se ha guardado el proyecto con **`Ctrl + S`** y se ha cerrado GDevelop 5 por completo antes de confirmar **Subir cambios** en Fallera Studio.
