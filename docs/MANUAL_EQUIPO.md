# Manual del equipo · Fallera Studio Oficial

Para trabajar con [erikcitoo/Videojuego](https://github.com/erikcitoo/Videojuego), instala **Fallera Studio Oficial 4.0.2** para tu sistema. Las instrucciones anteriores del piloto y los PDF de instalación de la carpeta documentos quedan como referencia histórica. Los antiguos accesos de abrir y subir dejan de usarse.

## Primera vez

1. Guarda el trabajo, cierra GDevelop y conserva aparte la carpeta de pruebas, los borradores y los respaldos. Usa una carpeta nueva para la copia oficial.
2. En Windows abre `FalleraStudio-4.0.2-Instalador.exe` y comprueba Git, Git Credential Manager y GDevelop. En Ubuntu 24.04 amd64 extrae `FalleraStudio-Instalar-Ubuntu-4.0.2-1.zip`, abre una terminal donde estén juntos Instalar.sh y el paquete .deb y ejecuta `bash Instalar.sh`. Abre la aplicación como usuario normal. En Ubuntu se usa GitHub CLI.
3. En **Configuración** inicia sesión con la cuenta de GitHub que tiene acceso al proyecto. Selecciona tu rama según la [tabla del equipo](../README.md) y elige una carpeta y la ruta del editor. Confirma los datos en **Preparar mi rama y entrar**. Si falta acceso, revisa la invitación y la cuenta con Erik.
4. Si quieres el enlace automático con Erik, revisa los permisos para los avisos, las reparaciones y las actualizaciones. Puedes cambiarlos en Configuración. El panel de coordinación corresponde a Erik en Windows.
5. Si aparece **Revisar actualización**, confirma tu rama y revisa los cambios de main con GDevelop cerrado. Si reconoces las modificaciones y las bajas, pulsa **Respaldar y combinar**. Si falta un recurso o ves una eliminación inesperada, cancela y avisa a Erik. Esta sincronización solo se aplica en tu PC.
6. Pulsa **Inicio → Abrir GDevelop**. En la barra del proyecto pulsa **?** para abrir la ayuda local. El editor necesita acceso a Node.js y npm para ejecutar el botón. También puedes pulsar **Carpeta del juego** en Fallera y abrir **AYUDA.html** directamente en tu navegador.

## Cada sesión

- Revisa el nombre del repositorio y tu rama al entrar. Si hay cambios de tu rama o de main, compruébalos en Fallera antes de abrir. Mantén Fallera abierto.
- Elige tu escena y tu hoja o diseño. Coordina los cambios de archivos comunes. En **Proyecto** consulta los módulos, el historial y los pendientes. En **Equipo** verás sesiones y publicaciones por rama. Un borrador guardado en un PC sigue siendo privado.
- Prueba el nivel, guarda con Ctrl + S y comprueba que desaparece el asterisco. Cierra las vistas previas y GDevelop por completo.
- En **Mis cambios** comprueba los archivos que se proponen, incluidos los recursos nuevos y el catálogo. Un archivo con cambios de contenido y ajustes del editor se publica completo. Valida las eliminaciones. Escribe un resumen y confirma **Subir cambios** hacia tu rama personal.
- Comprueba tu envío en **Equipo** y la PR en GitHub. Si falla el push, actualiza el estado y comprueba si quedó un commit local antes de repetirlo. Revisa con Erik los cambios antes de incorporarlos a main.

## Si alguien publica durante la edición

1. Guarda, cierra el editor y espera a que Fallera revise el estado. Evita mezclar herramientas de Git en esa copia.
2. Para main y tu propia rama usa **Sincronizar**. Para una publicación opcional de otra persona, pulsa **Ver cambios**. Puedes esperar a su incorporación a main.
3. En **Antes de combinar**, revisa el contenido que llega, las bajas y tus cambios locales. Si estás conforme, pulsa **Respaldar y combinar**. Si hay dudas, pulsa **Cancelar**. Los commits de otras ramas aceptados viajarán también en el próximo envío.
4. Vuelve a abrir desde Fallera y prueba las dos aportaciones. Si coinciden cambios incompatibles o alguien elimina algo que has modificado, conserva tu copia y coordina la decisión antes de continuar.

## Plan de Navidad

Consulta el [plan del equipo](PLAN_NAVIDAD.md) o abre **? → Mis tareas**. En **Dependencias** pulsa un nombre para ver la ficha de esa persona. Las marcas son recordatorios locales, independientes de los commits. Comparte las entregas y los bloqueos por el canal habitual del equipo. Las tareas previstas para otros niveles no implican que las escenas ya estén creadas en el juego.

## Problemas frecuentes

- **Texto grande en los eventos.** Usa Ctrl y la rueda del ratón sobre una hoja. El proyecto deja de imponer el zoom al iniciar. La escena y la cámara del juego se ajustan por separado.
- **No aparece la ayuda.** Confirma que has sincronizado los archivos del proyecto, reinicia GDevelop y abre AYUDA.html directamente si el editor carece de npm. No se necesita npm install.
- **El equipo parece inactivo.** Comprueba la red y el modo local. Fallera consulta las ramas periódicamente. Si un compañero hizo un commit en main, búscalo en el historial de main.
- **JSON inválido o conflicto.** Guarda el nombre del archivo y el aviso. Evita sobrescribirlo con una versión temporal. Consulta Proyecto → Respaldos y, si está habilitada la asistencia, Ayuda → Pedir ayuda a Erik. En Configuración, tres pulsaciones muestran el registro.
- **Sesión interrumpida.** Cuando el editor esté cerrado, revisa Ayuda → Recuperar sesión. Conserva la carpeta .git y las copias anteriores.
- **Recursos ausentes.** Examina Proyecto → Recursos y comprueba que el nombre respeta las mayúsculas de la ruta real. Revisa las [convenciones técnicas](CONVENCIONES_TECNICAS.md).
