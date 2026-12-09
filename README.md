# Arquitectura de Datos Bibliométricos y Consultas SQL Comentadas
### *Bibliometric Data Architecture and Annotated SQL Queries*

[Versión en Español](#versión-en-español) | [English Version](#english-version)

---

## Versión en Español

### Descripción General
**Arquitectura de Datos Bibliométricos y Consultas SQL Comentadas** es un proyecto interdisciplinario que articula ingeniería y analítica de datos con historiografía, filosofía del lenguaje y métodos mixtos. A partir de un modelo relacional normalizado sobre revistas académicas internacionales, disciplinas y artículos científicos recolectados mediante Perplexity, este repositorio documenta cómo escalar consultas SQL hacia analítica de negocio y ciencia de datos mediante comentarios estructurados en tres niveles: rigor lógico-epistemológico, desempeño técnico y traducción clara para la toma de decisiones.

### Pilares Metodológicos y Técnicos
* **Modelado Relacional en Tercera Forma Normal (3FN):** Diseño de tablas e índices con nombres completos, explícitos y libres de abreviaturas para representar relaciones muchos-a-muchos entre revistas, artículos y múltiples disciplinas, las cuales son: Historia, Economía, Política, Matemática, Ciencia-Ingeniería-Análisis de Datos, Filosofía.
* **Recolección Asistida y Métodos Mixtos:** Articulación entre extracción estructurada de metadatos bibliométricos mediante Perplexity y criterios de validación cualitativa y cuantitativa inspirados en el diseño de métodos mixtos de John W. Creswell.
* **Arquitectura de Comentarios en Tres Capas:** Cada definición de esquema y consulta SQL se documenta en tres dimensiones complementarias:
  1. **Capa Lógica y Filosófica:** Examen de los supuestos categoriales, límites del lenguaje formal y recortes epistemológicos detrás de cada filtro o agrupación (inspirado en Ludwig Wittgenstein).
  2. **Capa Técnica y de Escalabilidad:** Evaluación de planes de ejecución, estrategia de indexación, integridad referencial y preparación del código para grandes volúmenes de registros.
  3. **Capa Llana para Toma de Decisiones:** Traducción ejecutiva de los resultados para investigadores, comités editoriales y equipos de negocio sin formación técnica en SQL.

### Estructura del Repositorio
```text
revistas-academicas-sql/
├── database/
│   ├── esquema_base_datos.sql      # Definición de tablas, llaves foráneas e índices (3FN)
│   └── datos_ejemplo.sql           # Población inicial de revistas, temáticas y artículos
├── consultas/
│   ├── 01_exploracion_y_conteos.sql
│   ├── 02_cruces_interdisciplinarios.sql
│   └── 03_metricas_impacto_y_ventanas.sql
├── metodologia/
│   └── extraccion_perplexity_y_metodos_mixtos.md
├── LICENSE                         # Licencia MIT
└── README.md
```

---

## English Version

### General Description
**Bibliometric Data Architecture and Annotated SQL Queries** is an interdisciplinary project bridging data engineering and data analytics with historiography, philosophy of language, and mixed-methods research. Built on a normalized relational model covering international academic journals, disciplines, and scientific articles gathered via Perplexity, this repository documents how to scale SQL queries toward business analytics and data science using three-layered commentary: logical-epistemological rigor, technical performance, and clear translation for decision-making.

### Methodological and Technical Pillars
* **Third Normal Form (3FN) Relational Modeling:** Design of tables and indexes with full, explicit, and unabbreviated names to represent many-to-many relationships across journals, articles, and multiple disciplines, which are: History, Economics, Politics, Mathematics, Data Science-Engineering-Analytics, and Philosophy.
* **AI-Assisted Extraction and Mixed Methods:** Integration of structured bibliometric metadata extraction via Perplexity with qualitative and quantitative validation criteria inspired by John W. Creswell's mixed-methods research design.
* **Three-Layered Commentary Architecture:** Every schema definition and SQL query is documented across three complementary dimensions:
  1. **Logical and Philosophical Layer:** Examination of categorical assumptions, boundaries of formal language, and epistemological trade-offs behind each filter or grouping (inspired by Ludwig Wittgenstein).
  2. **Technical and Scalability Layer:** Evaluation of execution plans, indexing strategy, referential integrity, and code readiness for large record volumes.
  3. **Plain-Language Layer for Decision-Making:** Executive translation of query results for researchers, editorial boards, and business teams without technical SQL training.

### Repository Structure
```text
revistas-academicas-sql/
├── database/
│   ├── esquema_base_datos.sql      # Table definitions, foreign keys, and indexes (3FN)
│   └── datos_ejemplo.sql           # Seed dataset covering journals, disciplines, and articles
├── consultas/
│   ├── 01_exploracion_y_conteos.sql
│   ├── 02_cruces_interdisciplinarios.sql
│   └── 03_metricas_impacto_y_ventanas.sql
├── metodologia/
│   └── extraccion_perplexity_y_metodos_mixtos.md
├── LICENSE                         # MIT License
└── README.md
```
