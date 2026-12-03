# Manual de Desarrollo: Flujo de Trabajo con GDevelop 5 y GitHub

Guía operativa y estandarización para el equipo del proyecto **Videojuego** ([erikcitoo/Videojuego](https://github.com/erikcitoo/Videojuego)).

---

## 1. Introducción y Objetivo del Flujo de Trabajo

Este manual establece el método de trabajo coordinado para el desarrollo de nuestro videojuego mediante el motor **GDevelop 5** y la plataforma **GitHub**.

El sistema se ha diseñado específicamente para automatizar la sincronización y eliminar por completo la necesidad de interactuar manualmente con terminales o comandos complejos de Git. Todo el engranaje técnico está encapsulado en scripts automatizados creados para asegurar que ningún miembro pueda sobrescribir el trabajo de otro por accidente.

### La regla de oro del proyecto

* **Aislamiento total:** Ningún integrante trabaja directamente en la rama principal (`main`). Cada persona dispone de una rama asignada y un espacio de trabajo modular específico.
* **Control mediante dos accesos directos:** Todo el flujo diario se controla estrictamente desde dos accesos directos ubicados en el Escritorio: **`1 - Abrir Videojuego`** (para sincronizar e iniciar sesión de trabajo) y **`2 - Subir Cambios`** (para empaquetar y enviar el contenido a revisión).

---

## 2. Equipo, Ramas Asignadas y Organización del Proyecto

### Asignación de roles y ramas

Cada colaborador cuenta con un identificador numérico único dentro del instalador, un área de responsabilidad y una rama técnica aislada:

| N.º Instalador | Integrante | Área / Rol Asignado | Rama Asignada en GitHub |
| :---: | :--- | :--- | :--- |
| **1** | **Adrián** | Audio y sonido | `audio/sonido-adrian` |
| **2** | **Marta** | Arte de personajes | `art/personajes-marta` |
| **3** | **Laura** | Arte de escenarios | `art/escenarios-laura` |
| **4** | **Jaume** | Interfaz UI | `ui/interfaz-jaume` |
| **5** | **Alexis** | Programación protagonista | `feat/protagonista-alexis` |
| **6** | **Pablo** | Programación jefe | `feat/jefe-pablo` |
| **7** | **Erik** | Integración y QA (Administrador) | `qa/integracion-erik` |

### Estructura modular del repositorio local

El proyecto se ubica obligatoriamente en la ruta `C:\Proyectos\Videojuego`. Para evitar colisiones y conflictos de código al fusionar el trabajo de varios integrantes en GDevelop, la arquitectura está dividida de forma modular:

* **Archivo central (`Videojuego.json`):** Es el único archivo de proyecto que se abre en GDevelop. Contiene los enlaces a los módulos externos y la configuración global de la aplicación.
* **Diseños externos (*External Layouts*):** Dispone de 3 diseños externos aislados para que los equipos de arte e interfaz construyan pantallas y niveles sin intervenir simultáneamente en la escena principal.
* **Hojas de eventos externas (*External Event Sheets*):** Cuenta con 4 hojas externas de eventos para distribuir la lógica del juego. Cada programador o especialista programa exclusivamente en su propia hoja vinculada.
* **Subcarpetas organizadas de recursos (`assets/`):** Todos los archivos multimedia se distribuyen en carpetas aisladas:
  * `assets/audio`: Efectos de sonido y música de fondo (Adrián).
  * `assets/personajes`: Sprites, animaciones y texturas del protagonista y enemigos (Marta).
  * `assets/escenarios`: Tilesets, fondos y elementos de nivel (Laura).
  * `assets/ui`: Botones, fuentes, paneles e indicadores de interfaz (Jaume).

---

## 3. Puesta en Marcha Inicial (Primera vez en un ordenador)

Sigue estos tres pasos para configurar tu puesto de trabajo por primera vez:

### Paso 1: Configurar cuenta e invitación en GitHub

1. Inicia sesión en tu cuenta de GitHub desde tu navegador web habitual (o regístrate si aún no posees una cuenta).
2. Con la sesión iniciada en el navegador, accede al enlace de invitación del proyecto: <https://github.com/erikcitoo/Videojuego/invitations> y pulsa en **Accept invitation**.

### Paso 2: Ejecución del instalador automático

1. Descarga el archivo `Instalar_Todo.bat`.
2. Haz **doble clic normal** sobre el archivo (**importante:** **no** lo ejecutes como Administrador, ya que esto impediría que el script abra automáticamente tu navegador web para validar tus credenciales).
3. Mantén las manos fuera del teclado y ratón mientras la consola trabaja. **No hagas clic dentro de la ventana negra de la terminal**; hacer clic puede pausar la ejecución del script en Windows.

### Paso 3: Acciones automáticas que realiza el instalador

El script `Instalar_Todo.bat` realiza de forma completamente transparente las siguientes tareas:

1. Detecta si tienes instalado **Git para Windows**, **Node.js (versión LTS)** y **GDevelop 5**; si falta alguno, los descarga e instala de manera desatendida.
2. Configura los parámetros globales de Git:
   * Nombre y correo electrónico.
   * `pull.rebase false` (fusión estándar sin reescritura de historial).
   * `core.autocrlf true` (conversión correcta de saltos de línea en Windows).
   * `credential.helper manager` (almacén seguro de credenciales en el sistema).
   * `push.autoSetupRemote true` (vinculación automática de tu rama al servidor remoto).
3. Lanza la autenticación con GitHub mediante una ventana emergente (*Sign in with your browser*) o solicitando la validación del código temporal en <https://github.com/login/device>.
4. Crea el directorio base `C:\Proyectos\Videojuego`, clona el repositorio del proyecto y activa la rama asignada según el número elegido en el menú de bienvenida.
5. Genera en tu Escritorio los dos accesos directos de operación: **`1 - Abrir Videojuego`** y **`2 - Subir Cambios`**.

---

## 4. Cómo Modificar y Guardar Cambios en GDevelop 5 sin Errores

Para garantizar una sincronización limpia, respeta estrictamente la siguiente secuencia de desarrollo:

1. **Apertura controlada:** Abre siempre el entorno de trabajo mediante el acceso directo **`1 - Abrir Videojuego`**. Nunca ejecutes archivos copiados en carpetas temporales ni muevas manualmente la carpeta `C:\Proyectos\Videojuego`.
2. **Edición en tu espacio asignado:**
   * Trabaja únicamente dentro de tu hoja de eventos externa, tu diseño externo asignado y la subcarpeta correspondiente dentro de `assets/`.
   * Para cualquier recurso multimedia nuevo, utiliza nombres en minúsculas, sin espacios (usa guiones bajos `_`) y sin acentos ni caracteres especiales (ejemplo: `plr_salto_01.png`). Consulta las [Convenciones Técnicas](CONVENCIONES_TECNICAS.md).
3. **Guardado en disco:** Antes de pausar o finalizar tu trabajo, guarda el proyecto pulsando **`Ctrl + S`**. Comprueba visualmente que el asterisco (`*`) que aparece junto al nombre del proyecto en la barra de pestañas desaparece.
4. **Cierre de instancias:** Cierra completamente GDevelop 5 antes de intentar subir los cambios. Si tienes ventanas de depuración o vistas previas abiertas, ciérralas previamente; los procesos residuales bloquean la escritura de archivos en disco.

---

## 5. Qué Hacen los Botones del Escritorio por Dentro

Los accesos directos del Escritorio actúan como controladores lógicos que garantizan la integridad de la base de código.

### Botón `1 - Abrir Videojuego` (`Abrir_Proyecto.bat`)

1. **Posicionamiento:** Accede internamente al directorio del proyecto en `C:\Proyectos\Videojuego`.
2. **Sincronización:** Ejecuta una consulta al servidor remoto, descarga las últimas actualizaciones que Erik haya aprobado e integrado en la rama `main` y las fusiona dentro de tu rama de trabajo local. De este modo, comienzas tu sesión con las últimas novedades del equipo.
3. **Lanzamiento:** Ejecuta GDevelop 5 indicándole como parámetro directo el archivo `C:\Proyectos\Videojuego\Videojuego.json`.

### Botón `2 - Subir Cambios` (`Subir_Cambios.bat`)

1. **Control de procesos:** Comprueba si GDevelop 5 sigue en ejecución. Si detecta el programa abierto, detiene la subida y muestra una alerta solicitando que guardes (`Ctrl + S`) y cierres la aplicación.
2. **Validación de contexto:** Verifica que te encuentres en tu rama de trabajo personal y bloquea cualquier intento accidental de operar sobre `main`.
3. **Detección de modificaciones:** Ejecuta una comprobación del estado del árbol de trabajo (`git status`). Si no se detectan modificaciones (por ejemplo, si olvidaste guardar con `Ctrl + S`), aborta la operación para no generar envíos vacíos.
4. **Captura de contexto:** Lista los archivos añadidos, editados o eliminados y te solicita por teclado una descripción clara del trabajo realizado.
5. **Empaquetado y subida:** Agrupa las modificaciones (`git add -A`), genera un punto de guardado local (`git commit`) y transfiere los datos a tu rama remota en GitHub (`git push`).
6. **Desencadenador CI/CD:** Al recibir el envío, GitHub Actions procesa la entrega y crea automáticamente una *Pull Request* hacia la rama `main`, notificando y asignando la revisión técnica a Erik.

---

## 6. Diccionario de Git y GitHub: Comandos y Significado

Conceptos esenciales sobre las herramientas de control de versiones empleadas en segundo plano:

| Término / Comando | Categoría | Definición y Función en el Proyecto |
| :--- | :--- | :--- |
| **Repositorio** (`repository`) | Concepto | Carpeta central con el historial del proyecto alojada en GitHub (`erikcitoo/Videojuego`) y su réplica sincronizada en `C:\Proyectos\Videojuego`. |
| **Rama** (`branch`) | Concepto | Espacio de desarrollo paralelo e independiente (ej. `feat/protagonista-alexis`) para avanzar sin interferir en el trabajo de los demás. |
| **Rama principal** (`main`) | Concepto | Rama troncal que aloja la versión oficial, estable y compilable del videojuego. Solo se actualiza tras revisiones aprobadas. |
| **Pull Request** (`PR`) | Concepto | Solicitud formal de integración enviada a GitHub tras un `push`. Permite al responsable (Erik) revisar, validar y fusionar los cambios con *Squash and merge*. |
| `git fetch origin` | Comando | Inspecciona los cambios del servidor remoto en GitHub sin alterar ni modificar los archivos de tu carpeta de trabajo. |
| `git pull` / `git merge origin/main` | Comando | Descarga y aplica los cambios del servidor remoto en tu copia local. Es la operación inversa a `push` y se ejecuta al pulsar **`1 - Abrir Videojuego`**. |
| `git status` | Comando | Informa sobre el estado actual del repositorio, identificando archivos creados, modificados o borrados que aún no han sido registrados. |
| `git add -A` | Comando | Reúne todas las modificaciones del directorio de trabajo y las coloca en el área de preparación (*staging area*) listas para ser guardadas. |
| `git commit -m "mensaje"` | Comando | Registra una instantánea permanente en el historial local con la descripción introducida sobre los cambios realizados. |
| `git push -u origin <rama>` | Comando | Envía los commits locales desde tu ordenador hacia la rama designada en GitHub. Es la acción principal del botón **`2 - Subir Cambios`**. |

---

## 7. Solución Rápida de Problemas Frecuentes

### Error de acceso o `Repository not found` durante la instalación

* **Causa:** La cuenta de GitHub conectada no dispone de permisos o la invitación no ha sido aceptada en la plataforma.
* **Solución:**
  1. Abre tu navegador web, inicia sesión en tu cuenta y confirma que has aceptado la invitación en <https://github.com/erikcitoo/Videojuego/invitations>.
  2. Si el problema persiste por credenciales desactualizadas en Windows, abre la consola (`cmd`) y ejecuta el siguiente comando para limpiar el almacén de credenciales:
     ```bat
     cmdkey /delete:git:https://github.com
     ```
  3. Ejecuta nuevamente `Instalar_Todo.bat`.

### El botón `2 - Subir Cambios` notifica que no existen cambios detectados

* **Causa:** GDevelop no volcó los datos al disco antes de solicitar la subida, o no se utilizó el atajo de guardado.
* **Solución:**
  1. Vuelve a iniciar el proyecto pulsando **`1 - Abrir Videojuego`**.
  2. Realiza o revisa tu edición y presiona firmemente la combinación de teclas **`Ctrl + S`**.
  3. Comprueba que el asterisco (`*`) desaparece de la interfaz de GDevelop.
  4. Cierra GDevelop 5 por completo.
  5. Ejecuta nuevamente **`2 - Subir Cambios`**.

### La tipografía de los eventos en GDevelop aparece con tamaño desproporcionado

* **Causa:** Nivel de zoom de visualización desajustado accidentalmente dentro del motor.
* **Solución:**
  * Mantén pulsada la tecla **`Ctrl`** y mueve la rueda de desplazamiento del ratón hacia abajo para reducir el tamaño del texto.
  * También puedes acceder al menú de configuración pulsando **`Ctrl + ,`** (Preferencias), buscar la opción **Tamaño de fuente de la hoja de eventos** y fijar el valor numérico en `14`.

### Rendimiento lento o caídas de fluidez en equipos con 8 GB de RAM

* **Causa:** Sobrecarga de memoria RAM debido a procesos auxiliares concurrentes y pestañas de emulación activas.
* **Solución:**
  * Cierra navegadores web con múltiples pestañas abiertas, clientes de mensajería (Discord) o reproductores de audio (Spotify) antes de comenzar tu sesión de trabajo.
  * Nunca dejes ventanas de **Vista previa** abiertas o minimizadas en segundo plano. Cuando termines de probar una escena, ciérralas siempre desde su botón de aspa antes de continuar editando.
