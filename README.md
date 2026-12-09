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
