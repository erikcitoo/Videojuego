# Plan de Navidad · Videojuego

Abre **AYUDA.html** en tu navegador para usar la lista interactiva y los diagramas. Las tareas proceden de las siete fichas del equipo. Las flechas de dependencia proponen cómo coordinar cada entrega. El equipo debe confirmar los acuerdos.

Al terminar, informa por WhatsApp y registra la PR o el recurso entregado y las incidencias. Si te bloqueas, avisa y continúa una tarea independiente.

## Adrián · Diseño de combates, narrativa y sonido

Rama `audio/sonido-adrian` · Diseño, programación y sonido

Comparte las dos fichas de diseño con Alexis, Pablo, Marta y Laura. Acordad valores provisionales para empezar.

### Tareas obligatorias en orden

1. Define para cada jefe la salud, fases, transiciones, patrones, avisos, daño, frecuencia, sprites, sonido y criterios de aceptación.
2. Escribe la introducción, el contexto cultural de los tres combates y el desenlace. Envía los textos a Laura y Jaume.
3. Inventaría el audio existente. Comprueba las licencias y elige las pistas y los efectos que faltan.
4. Acuerda con Erik cómo integrar el sonido común. Comprueba que se oyen música, avisos, impactos, victoria y derrota.
5. Prueba la dificultad progresiva de los tres niveles. Ajusta parámetros con los programadores y registra las observaciones.

### Criterios de cierre

1. Las dos fichas están compartidas, los textos listos y las fuentes culturales identificadas.
2. El sonido se reproduce en el juego, las licencias están registradas y la dificultad se ajustó tras las pruebas.

### Tareas de reserva

1. Prepara con Laura el contenido y las ilustraciones de fichas culturales desbloqueables.
2. Diseña la puntuación en papel. Espera la aprobación antes de añadirla al juego.
3. Documenta propuestas para futuros jefes sin implementarlas todavía.

### Contrato de eventos

La segunda página de la ficha de Adrián pide acordar con Alexis, Pablo y Jaume una tabla en docs/CONTRATO_EVENTOS.md. Coordinadla con Erik. Incluid variables globales, de escena y objeto, grupos, objetos, estados, funciones y eventos reutilizables. Indicad responsables, quién lee o escribe, valores iniciales y condiciones de reinicio. Es un acuerdo pendiente.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Alexis, Pablo · Estado de los combates | Fichas de los dos jefes | Alexis, Pablo, Marta, Laura · Valores y avisos acordados |
| Laura, Jaume · Formato de ilustraciones y pantallas | Narrativa | Laura, Jaume · Introducción, contexto y final |
| Inventario · Archivos de audio y licencias | Selección de audio | Erik · Lista de pistas y permisos |
| Erik · Acuerdo de integración | Sonido común | Jaume, Alexis, Pablo · Señales y efectos en el juego |
| Alexis, Pablo, Erik · Tres combates jugables | Equilibrio | Alexis, Pablo, Erik · Ajustes y resultados de pruebas |

## Marta · Diseño y animación de los dos jefes

Rama `art/personajes-marta` · Arte y diseño

Entrega dos conceptos visuales. Acuerda tamaño, origen, poses y máscaras de colisión con Alexis y Pablo.

### Tareas obligatorias en orden

1. Define la apariencia original de los dos jefes según el estilo de Laura y entrega sprites estáticos provisionales.
2. Especifica poses de preparación, ataque y transición de fase a partir de las fichas de Adrián.
3. Crea sprites y animaciones de reposo, preparación, ataque, daño o cambio de fase y derrota.
4. Entrega los recursos a escala, con origen coherente en todos los fotogramas y las rutas y nombres acordados. Ayuda a integrarlos.
5. Revisa las animaciones en combate y corrige problemas de silueta, avisos y colisiones.

### Criterios de cierre

1. Los jefes se distinguen. Los sprites y animaciones funcionan y los avisos y cambios de fase son visibles.
2. Los archivos están ordenados y es posible sustituir los provisionales sin rehacer colisiones.

### Tareas de reserva

1. Mejora las animaciones del primer jefe o de la protagonista donde haya fallos.
2. Acuerda con Laura qué recursos ambientales o fotogramas puede preparar manteniendo el estilo.
3. Haz bocetos de otros jefes únicamente después de validar las dos entregas.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Laura, Alexis, Pablo · Estilo, tamaño y colisiones | Conceptos visuales | Alexis, Pablo · Sprites provisionales |
| Adrián · Fichas y tiempos de ataques | Poses y señales | Jaume, Alexis, Pablo · Preparación y transición |
| Alexis, Pablo · Ritmos y máscaras acordados | Animaciones | Jaume · Estilo y tiempos de efectos |
| Alexis, Pablo · Origen y rutas de cada jefe | Entrega de sprites | Alexis, Pablo · Recursos para ambos combates |
| Laura, Jaume, Alexis, Pablo · Pruebas visuales en combate | Revisión final | Alexis, Pablo, Erik · Correcciones e incidencias |

## Laura · Escenarios, menús e ilustraciones

Rama `art/escenarios-laura` · Arte y pruebas visuales

Inventaría los recursos y prepara los bocetos de los dos escenarios. Aprovecha primero los fondos de Mascletà existentes.

### Tareas obligatorias en orden

1. Revisa assets/escenarios. Define los fondos, capas, suelo y decoración de ambos combates. Entrega los bocetos y la paleta.
2. Diseña el fondo del menú y las tarjetas de selección. Acuerda dimensiones y estados con Jaume.
3. Entrega el escenario de Mascletà adaptado y el de Fase 3 completo. Exporta las capas e identifica cada recurso.
4. Crea las ilustraciones de introducción, desenlace y contenido cultural a partir de los textos de Adrián.
5. Revisa la legibilidad de los proyectiles, el contraste, la coherencia, las colisiones visuales y la optimización. Registra las incidencias.

### Criterios de cierre

1. Los dos escenarios se diferencian y son legibles. Las capas, la paleta, los nombres y las rutas están acordados.
2. Jaume y Adrián han recibido menús e ilustraciones. Has registrado las incidencias de la revisión visual.

### Tareas de reserva

1. Anima banderas, humo o luces sin interferir con los ataques.
2. Apoya a Marta con sprites acordados y optimiza recursos con Jaume y Marta sin romper referencias.
3. Tras la validación, crea un boceto del mapa de Valencia o una biblioteca gráfica reutilizable. Deja el mapa sin implementar.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Adrián, Marta · Ambientación y escala de jefes | Bocetos y paleta | Marta, Erik · Estilo y capas acordadas |
| Jaume · Formatos y estados de selección | Fondo y tarjetas | Jaume · Menú y tarjetas de nivel |
| Erik, Marta · Escenas y tamaños | Dos escenarios | Alexis, Pablo, Erik · Capas de Mascletà y Fase 3 |
| Adrián · Textos y contexto cultural | Ilustraciones | Adrián, Jaume · Introducción y desenlace |
| Jaume, Marta · Efectos y sprites en combate | Pruebas visuales | Erik, Jaume, Marta · Incidencias de legibilidad |

## Jaume · Interfaz, menús y efectos de combate

Rama `ui/interfaz-jaume` · Arte y programación

Acuerda con Alexis y Pablo de dónde se lee la salud. Prepara con Laura un boceto del menú y de la selección de nivel.

### Tareas obligatorias en orden

1. Revisa Eventos_Interfaz. Desvincula la barra de salud y los efectos comunes de cualquier jefe concreto.
2. Acuerda con Laura el menú, el formato de las tarjetas y sus estados de bloqueo y desbloqueo.
3. Implementa el menú, la selección y la interfaz común. Coordina con Erik la navegación, las escenas y la progresión.
4. Crea recursos de proyectiles, efectos y avisos de ataque visibles, y las pantallas de introducción y final.
5. Prueba el HUD con los tres jefes. Comprueba que se actualiza la salud y que los botones y las transiciones funcionan.

### Criterios de cierre

1. La interfaz muestra la salud real en los tres niveles y se puede navegar sin que los efectos oculten peligros.
2. Has probado botones y pantallas. Los recursos gráficos y la PR están listos para integración.

### Tareas de reserva

1. Prepara una pausa si la navegación funciona y Erik lo aprueba.
2. Pule partículas y transiciones. Revisa su legibilidad con Laura.
3. Añade volumen u opciones de accesibilidad sencillas con aprobación previa.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Alexis, Pablo · Salud de protagonista y jefes | Barra de salud común | Alexis, Pablo · HUD para probar en combate |
| Laura · Fondos, tarjetas y formatos | Diseño de selección | Laura, Erik · Estados visuales de los niveles |
| Erik · Estados, escenas y desbloqueos | Menú y navegación | Erik · Pantallas y botones conectados |
| Adrián, Laura, Marta · Textos, ilustraciones y poses | Avisos y pantallas | Alexis, Pablo, Erik · Proyectiles, efectos y final |
| Alexis, Pablo, Erik · Tres combates jugables | Prueba de interfaz | Erik, Laura · PR y revisión de legibilidad |

## Alexis · Protagonista reutilizable y jefe 2

Rama `feat/protagonista-alexis` · Programación y pruebas

Demuestra que la protagonista funciona en una segunda escena de prueba con grupos de enemigos y daño, sin depender del primer jefe.

### Tareas obligatorias en orden

1. Revisa Eventos_Protagonista. Acuerda los grupos y el daño con Pablo. Conserva movimiento, salto, disparo y dash.
2. Unifica la salud del jugador con Jaume. Verifica la invulnerabilidad, los controles y las colisiones en una segunda escena.
3. Crea un prototipo separado de Mascletà que reciba daño y lance un ataque con aviso.
4. Implementa las 2 fases y los 3 ataques acordados. Integra los sprites de Marta.
5. Ajusta la dificultad con Adrián, prueba los ataques de Pablo y corrige tus propios fallos.

### Criterios de cierre

1. La misma lógica de la protagonista funciona en los tres niveles y el HUD muestra la salud real.
2. Se puede ganar y perder contra Mascletà. Los ataques se anticipan, la fase cambia y el reinicio funciona.

### Tareas de reserva

1. Pule los controles y el dash sin añadir mecánicas que afecten a todos los niveles.
2. Prueba los tres combates y registra errores reproducibles.
3. Propón mejoras de accesibilidad o movimiento solo con autorización.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Erik, Pablo · Escena base, contrato y grupos | Protagonista común | Pablo, Erik · Daño por grupos y controles |
| Jaume, Erik · Fuente de salud y escena de prueba | Salud y colisiones | Jaume · Datos para el HUD |
| Adrián, Marta · Ficha de Mascletà, sprite y máscara | Prototipo del jefe 2 | Jaume, Marta · Prueba de aviso y daño |
| Marta, Adrián · Animaciones y ataques acordados | 2 fases y 3 ataques | Pablo, Erik · Combate listo para revisión |
| Pablo, Adrián · Jefe 3 y criterios de dificultad | Pruebas cruzadas | Pablo, Adrián, Erik · Incidencias y correcciones |

## Pablo · Jefe 3 y sistemas comunes de enemigos

Rama `feat/jefe-pablo` · Programación y diseño

Identifica la lógica reutilizable en Eventos_Jefe y acuerda con Alexis el modelo de salud y los grupos comunes.

### Tareas obligatorias en orden

1. Unifica la salud del jefe para evitar contradicciones entre variables de escena y de objeto. Revisa impacto, daño y eliminación de proyectiles.
2. Acuerda grupos de enemigos y proyectiles con Alexis y valores con Jaume. Mantén funcional el primer jefe.
3. Crea en una hoja específica un prototipo del jefe Fase 3 con salud y un ataque anunciado.
4. Implementa de 2 a 3 fases y de 3 a 4 patrones acordados. Reutiliza los que funcionen, integra las animaciones de Marta y la derrota.
5. Prueba el equilibrio con Adrián, revisa el jefe 2 de Alexis y corrige tus propios fallos.

### Criterios de cierre

1. La salud es coherente, el primer jefe sigue funcionando y los patrones reutilizables están documentados.
2. El jefe Fase 3 se puede vencer y perder. Las fases y los avisos se distinguen, y no quedan proyectiles al reiniciar.

### Tareas de reserva

1. Parametriza la frecuencia, la velocidad y el daño de los patrones para otros jefes.
2. Comprueba que se detienen los ataques fuera del estado de juego activo.
3. Crea una biblioteca de patrones solo si ya funcionan los tres combates.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Alexis, Erik · Contrato de daño y estados | Salud del jefe | Jaume, Alexis · Una fuente de salud |
| Alexis, Jaume · Grupos, proyectiles y valores | Reglas comunes | Alexis, Jaume · Grupos y eliminación de disparos |
| Adrián, Erik · Ficha y escena de Fase 3 | Prototipo del jefe 3 | Marta, Jaume · Prueba de ataque y aviso |
| Marta, Jaume · Sprites, avisos y efectos | Fases y patrones | Alexis, Erik · Combate y derrota integrados |
| Adrián, Alexis · Dificultad y jefe 2 | Pruebas cruzadas | Adrián, Alexis, Erik · Balance e incidencias |

## Erik · Arquitectura, seguridad y progresión

Rama `qa/integracion-erik` · Integración, QA y programación

Conserva el piloto y revisa las ramas y PR pendientes. Demuestra que se sincroniza sin perder trabajo antes de editar en paralelo.

### Tareas obligatorias en orden

1. Revisa sync-branches.yml y las órdenes de Abrir_Proyecto de Windows y Linux. Identifica las que puedan sustituir o descartar trabajo.
2. Prepara un respaldo o etiqueta recuperable del piloto. Prueba dos ramas con cambios propios, conflicto y recuperación. Documenta el procedimiento.
3. Prepara las escenas de los niveles 2 y 3 y los menús. Registra hojas y diseños externos. Acordad variables, grupos y responsables de archivos compartidos.
4. Implementa progresión, desbloqueos y navegación. Revisa el inicio, la victoria, la derrota y el reinicio completo.
5. Revisa las PR, integra las versiones y coordina las pruebas. Comprueba la exportación y tres combates consecutivos.

### Criterios de cierre

1. La prueba Git conserva commits y contenido pendiente. Existe una versión recuperable del piloto.
2. Los tres niveles están conectados, el reinicio restaura vidas, jefe y temporizadores, la exportación funciona y hay un registro de pruebas.

### Tareas de reserva

1. Si hay tiempo, guarda el progreso y comprueba el arranque en equipos distintos.
2. Prepara una plantilla de nivel reutilizable y automatiza comprobaciones no destructivas.
3. Asigna cada error a su responsable para que pueda corregirlo.

### Coordinación propuesta

| Qué se necesita | Tarea | Qué se comparte |
|---|---|---|
| Piloto · Ramas, PR, scripts y workflow | Revisión de Git | Todo el equipo · Riesgos y flujo acordado |
| Prueba local · Dos ramas con trabajo propio | Respaldo y recuperación | Todo el equipo · Procedimiento probado |
| Alexis, Pablo, Jaume · Salud, grupos y estados | Escenas y contrato | Todo el equipo · Base de niveles y responsables |
| Jaume, Adrián · Menús, audio, progresión y final | Navegación | Alexis, Pablo, Jaume · Desbloqueos y reinicio |
| Todo el equipo · PR, recursos e incidencias | Integración y QA | Todo el equipo · Exportación y registro de pruebas |
