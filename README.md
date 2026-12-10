# Guía de Aprendizaje N.º 2 – SQL, NoSQL y EDA

Repositorio colaborativo para el desarrollo de la **Guía de Aprendizaje N.º 2** del programa Técnico en Procesamiento de Datos para Modelos de Inteligencia Artificial del SENA.

El proyecto reúne las consultas SQL, operaciones de MongoDB y análisis exploratorios de datos desarrollados por los integrantes del equipo.

## Información académica

| Campo | Información |
|---|---|
| Institución | Servicio Nacional de Aprendizaje – SENA |
| Programa | Procesamiento de Datos para Modelos de Inteligencia Artificial |
| Unidad de Competencia Evaluada | INTEGRAR DATOS SEGÚN TÉCNICAS DE VISUALIZACIÓN Y METODOLOGÍAS DE ANÁLISIS |
| Resultados de Aprendizaje Evaluados | <ul><li> RAP 1. PREPARAR DATOS DE SEGÚN LAS FUENTES DE INFORMACIÓN. (144 H)</li><li>RAP 2. ALISTAR DATOS PARA UNA SOLUCIÓN IA SEGÚN TÉCNICAS DE TRATAMIENTO DE DATOS Y LA NECESIDAD DEL NEGOCIO. (240 H) </li></ul> |
| Trimestre | II |
| Centro de formación | Centro de Materiales y Ensayos |
| Actividad | Guía de Aprendizaje N.º 2 |
| Tema | SQL, NoSQL con MongoDB, Análisis Exploratorio de Datos (EDA) |
| Instructora | Ing. Nathalia Martínez Vargas |
| Fecha de entrega | 10 de diciembre de 2026 |

## Integrantes

| Integrante | GitHub |
|---|---|
| Alzate Orjuela Kevin Nicolas | [@kalzate70-max](https://github.com/kalzate70-max) |
| Arrieta Cotera Alejandro Jose | [@Alejo2-web](https://github.com/Alejo2-web) |
| Gamba Herrera Brayan Camilo | [@BrayanGamba](https://github.com/BrayanGamba) |
| González Urrea Diego Esteban | [@devghozt](https://github.com/devghozt) |

## Objetivo

Desarrollar las actividades propuestas en la guía mediante la aplicación de consultas en bases de datos relacionales y no relacionales, así como técnicas de análisis exploratorio de datos y estadística descriptiva utilizando R.

## Requisitos y ejecución

### R
Instala R y, para trabajar desde el IDE, RStudio. Abre `r/r.Rproj` y ejecuta una vez el instalador de dependencias:

```r
source("install_dependencies.R")
```

El único paquete externo requerido actualmente por los scripts R es `here`; `airquality` y `ChickWeight` vienen con R. Luego ejecuta el análisis disponible:

```r
source("airquality/run_all.R")
```

La actividad de `ChickWeight` todavía no tiene scripts ejecutables.

### SQL
Se requiere el motor SQL definido por el equipo de la actividad y una instancia con la base de datos ClassicModels cargada. El repositorio actualmente contiene la documentación de la actividad, pero no incluye un volcado de la base ni scripts de consultas ejecutables.

### MongoDB
Se requiere MongoDB Server 5.0 o posterior (local o Atlas) y `mongosh` o MongoDB Compass. La versión 5.0 es necesaria para `$setWindowFields`, incluido entre los ejercicios. La colección de películas y los scripts de consultas no están incluidos actualmente; deben obtenerse del material del curso o del equipo responsable. Prueba las operaciones de actualización y eliminación en una base de desarrollo.

### Documento LaTeX
Instala Python 3 y una distribución LaTeX, como MiKTeX en Windows o TeX Live, con `pdfLaTeX`, `biber` y los paquetes usados por `article/main.tex`. Desde la raíz del repositorio, compila el documento completo con:

```powershell
.\article\compilepdf.ps1
```

El script integra el informe SQL y sus capturas desde el DOCX, procesa la bibliografía y genera `article/main.pdf`. Si ya ejecutaste el análisis de `airquality`, también incorpora sus gráficos exportados. Los archivos auxiliares y el PDF generado están ignorados por Git mediante `.gitignore`.

## Contenido del repositorio

El repositorio está organizado por áreas de trabajo, separando la elaboración del documento académico, las consultas a bases de datos y los análisis exploratorios realizados en R.

| Directorio | Descripción |
|---|---|
| `article/` | Contiene los archivos fuente en LaTeX, recursos gráficos, referencias bibliográficas y el documento PDF con el desarrollo de la guía. |
| `sql/` | Documenta los requerimientos SQL para **ClassicModels**; los scripts de consultas y el volcado de la base deben agregarse para poder ejecutar la actividad. |
| `mongodb/` | Documenta los requerimientos MongoDB; se necesita agregar la colección de películas y los scripts de consultas para ejecutar la actividad. |
| `r/` | Contiene los scripts en R correspondientes a los análisis exploratorios de los conjuntos de datos `airquality` y `ChickWeight`, junto con los procedimientos estadísticos y las interpretaciones de los resultados. |
### 1. SQL – ClassicModels

Desarrollo de las consultas solicitadas para la base de datos ClassicModels.

Se incluyen consultas de:
- Selección y filtrado de registros.
- Funciones de agregación.
- Agrupaciones y ordenamientos.
- Consultas multitabla y JOIN.
- Subconsultas y análisis de información comercial.

### 2. NoSQL – MongoDB

Desarrollo de consultas y operaciones sobre la colección de películas trabajada durante las sesiones de formación.

Se trabajan operaciones de:
- Consultas y filtros.
- Operadores de arreglos.
- Agregaciones y agrupamientos.
- Índices de texto.
- Relaciones mediante `$lookup`.
- Actualizaciones y eliminación de documentos.
- Análisis mediante pipelines de agregación.

### 3. Análisis Exploratorio de Datos – R

**Dataset: airquality**

Análisis de calidad, limpieza, estadística descriptiva, distribuciones, valores atípicos, correlaciones, análisis multivariado y sensibilidad frente a datos faltantes.

**Dataset: ChickWeight**

Análisis del crecimiento de los pollitos según las dietas, registros incompletos, estadística descriptiva, distribuciones, valores atípicos, correlaciones, análisis multivariado y sensibilidad.

## Tecnologías y herramientas

- SQL y gestor de bases de datos relacionales.
- MongoDB.
- R y RStudio.
- Git y GitHub.
- Visualización de datos y estadística descriptiva.

## Organización del trabajo

El desarrollo se realiza de manera colaborativa utilizando Git y GitHub.

Para contribuir:

1. Clonar el repositorio.
2. Crear una rama para el desarrollo de la actividad correspondiente.
3. Realizar los cambios y documentar las consultas o análisis.
4. Guardar las evidencias y resultados en las carpetas correspondientes.
5. Realizar un commit descriptivo.
6. Enviar un Pull Request para integrar los cambios en la rama principal.

### Convención de commits

Se recomienda utilizar mensajes descriptivos:

- `feat(sql): agregar consultas de ClassicModels`
- `feat(mongodb): desarrollar consultas de películas`
- `feat(r): implementar análisis de airquality`
- `feat(r): implementar análisis de ChickWeight`
- `docs: actualizar documentación`
- `fix: corregir consulta SQL`
- `chore: organizar estructura del repositorio`

## Uso de Inteligencia Artificial

Si se utilizan herramientas de inteligencia artificial durante el desarrollo, se documentarán explícitamente en el informe final, indicando:

- Herramienta utilizada.
- Ejercicios o puntos en los que se utilizó.
- Porcentaje estimado de contribución en cada punto.

La utilización de estas herramientas no sustituye la revisión, comprensión y validación de los resultados por parte de los integrantes.

## Licenciamiento

El código fuente original desarrollado para este proyecto se distribuye bajo la licencia **MIT**.

La documentación y los análisis escritos originales del equipo se distribuyen bajo **Creative Commons Atribución 4.0 Internacional (CC BY 4.0)**.

Los materiales de terceros conservan sus respectivas licencias y derechos de autor.

## Entrega académica

Cada integrante deberá disponer de una copia pública y completa del repositorio en su cuenta de GitHub, conforme a las condiciones establecidas en la guía de aprendizaje.

---

**GUIA DE APRENDIZAJE NO. 2 – SENA | 2026**
