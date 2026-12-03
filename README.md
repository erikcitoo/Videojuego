# Proyecto Videojuego (GDevelop 5)

Repositorio oficial del equipo de desarrollo del videojuego en **GDevelop 5**.

## Documentación y Registro de Errores

* **[Manual del Equipo (Instalación, GDevelop 5 y GitHub)](docs/MANUAL_EQUIPO.md)** — Guía paso a paso para configurar el ordenador, usar los accesos directos del Escritorio y entender cómo funciona Git por dentro.
* **[Convenciones Técnicas Oficiales](docs/CONVENCIONES_TECNICAS.md)** — Reglas obligatorias de nomenclatura (`snake_case`), prefijos por área, variables, capas (`Layers`) y formatos de archivos en `assets/`.
* **[Reportar un Error (QA / Issues)](../../issues/new?template=bug_report.yml)** — Formulario directo para registrar fallos y asignarlos al responsable correspondiente.

---

## Equipo y Ramas Asignadas

| N.º Instalador | Integrante | Área / Rol Asignado | Rama Asignada |
| :---: | :--- | :--- | :--- |
| **1** | **Adrián** | Audio y sonido | `audio/sonido-adrian` |
| **2** | **Marta** | Arte de personajes | `art/personajes-marta` |
| **3** | **Laura** | Arte de escenarios | `art/escenarios-laura` |
| **4** | **Jaume** | Interfaz UI | `ui/interfaz-jaume` |
| **5** | **Alexis** | Programación protagonista | `feat/protagonista-alexis` |
| **6** | **Pablo** | Programación jefe | `feat/jefe-pablo` |
| **7** | **Erik** | Integración y QA (Administrador) | `qa/integracion-erik` |

---

## Flujo Diario en 4 Pasos

1. **Abrir siempre desde el Escritorio:** Haz doble clic en **`1 - Abrir Videojuego`** (descarga los últimos cambios aprobados en `main` antes de abrir GDevelop 5).
2. **Editar solo en tu módulo:** Trabaja únicamente en tu hoja de eventos externa, tu diseño externo y tu subcarpeta dentro de `assets/`.
3. **Guardar y cerrar:** Pulsa **`Ctrl + S`** en GDevelop 5, comprueba que desaparece el asterisco `*` y **cierra GDevelop por completo**.
4. **Subir cambios:** Haz doble clic en **`2 - Subir Cambios`**, escribe qué has hecho y espera a que se genere automáticamente la *Pull Request* hacia `main`.
