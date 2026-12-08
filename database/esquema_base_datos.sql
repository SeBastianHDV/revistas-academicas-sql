--SQL
-- ============================================================================
-- PROYECTO / PROJECT: Arquitectura de Datos Bibliométricos y Consultas SQL Comentadas
--                      Bibliometric Data Architecture and Annotated SQL Queries
-- ARCHIVO / FILE: database/esquema_base_datos.sql
-- MOTOR COMPATIBLE / COMPATIBLE ENGINE: SQLite 3.x (para MySQL / for MySQL:
--   reemplazar / replace INTEGER PRIMARY KEY AUTOINCREMENT
--   por / with INT AUTO_INCREMENT PRIMARY KEY)
-- ============================================================================

-- [CAPA LÓGICA Y FILOSÓFICA / LOGICAL AND PHILOSOPHICAL LAYER]
-- ES: Toda taxonomía relacional impone un recorte ontológico sobre la producción
--     científica. Para evitar reducir una investigación compleja a una etiqueta
--     disciplinaria única y excluyente, el esquema separa las revistas de las
--     temáticas mediante una relación muchos-a-muchos. Así, el modelo captura
--     tanto la adscripción institucional de la revista como los cruces
--     interdisciplinarios reales de cada artículo.
-- EN: Every relational taxonomy imposes an ontological cut upon scientific
--     production. To avoid reducing complex research to a single, mutually
--     exclusive disciplinary label, the schema decouples journals from subject
--     disciplines through a many-to-many relationship. This captures both a
--     journal's institutional alignment and the actual interdisciplinary
--     intersections of each article.

-- [CAPA TÉCNICA Y DE ESCALABILIDAD / TECHNICAL AND SCALABILITY LAYER]
-- ES: Esquema normalizado en Tercera Forma Normal (3FN). Elimina anomalías de
--     actualización y redundancia de metadatos editoriales. Incorpora llaves
--     foráneas estrictas, restricciones de unicidad en identificadores persistentes
--     (DOI) e índices simples sobre columnas de filtrado y ordenamiento frecuente
--     (revista, año y conteo de citas) para mantener tiempos de respuesta bajos
--     al escalar de cientos a millones de registros.
-- EN: Third Normal Form (3FN) relational schema. Eliminates update anomalies and
--     editorial metadata redundancy. Enforces strict foreign keys, uniqueness
--     constraints on persistent identifiers (DOI), and targeted indexes on
--     frequent filter and sort columns (journal, publication year, and citation
--     count) to preserve low query latency when scaling from hundreds to millions
--     of records.

-- [CAPA LLANA PARA TOMA DE DECISIONES / PLAIN-LANGUAGE DECISION-MAKING LAYER]
-- ES: Este archivo construye la estructura de cuatro tablas donde se almacenarán
--     las revistas académicas, las seis áreas del conocimiento del estudio, los
--     artículos científicos y el mapa de cómo cada artículo conecta varias
--     disciplinas, permitiendo medir impacto y producción sin duplicar datos.
-- EN: This file creates a four-table structure that stores academic journals,
--     the six knowledge domains in the study, scientific articles, and the map
--     of how each article connects multiple disciplines, making it possible to
--     measure impact and output without duplicating data.

-- ----------------------------------------------------------------------------
-- 1. TABLA MAESTRA: REVISTAS ACADÉMICAS / MASTER TABLE: ACADEMIC JOURNALS
-- ES: Almacena el catálogo de revistas y sus atributos estables a nivel de
--     publicación periódica.
-- EN: Stores the catalog of academic journals and attributes that belong to
--     the periodical publication as a whole.
-- ----------------------------------------------------------------------------
CREATE TABLE revistas_academicas (
    identificador_revista INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_completo_revista VARCHAR(255) NOT NULL UNIQUE,
    pais_origen VARCHAR(100) NOT NULL,
    disciplina_principal VARCHAR(120) NOT NULL,
    editorial_o_institucion VARCHAR(200) NOT NULL,
    codigo_issn VARCHAR(20) UNIQUE,
    fecha_extraccion_datos DATE NOT NULL
);

-- ----------------------------------------------------------------------------
-- 2. TABLA DE CATÁLOGO: TEMÁTICAS DISCIPLINARIAS / CATALOG TABLE: DISCIPLINARY THEMES
-- ES: Define las seis disciplinas del estudio y su marco conceptual para evitar
--     etiquetas ambiguas o inconsistentes.
-- EN: Defines the six study disciplines and their conceptual framing to avoid
--     ambiguous or inconsistent category labels.
-- ----------------------------------------------------------------------------
CREATE TABLE tematicas_disciplinarias (
    identificador_tematica INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_tematica VARCHAR(120) NOT NULL UNIQUE,
    descripcion_epistemologica TEXT NOT NULL
);

-- ----------------------------------------------------------------------------
-- 3. TABLA DE HECHOS BIBLIOMÉTRICOS: ARTÍCULOS CIENTÍFICOS
--    BIBLIOMETRIC FACT TABLE: SCIENTIFIC ARTICLES
-- ES: Registra cada artículo, su revista de origen, su identificador DOI y su
--     conteo de citas en una fecha de corte específica.
-- EN: Records each article, its source journal, its persistent DOI, and its
--     citation count as of a specific cutoff date.
-- ----------------------------------------------------------------------------
CREATE TABLE articulos_cientificos (
    identificador_articulo INTEGER PRIMARY KEY AUTOINCREMENT,
    identificador_revista INTEGER NOT NULL,
    titulo_articulo VARCHAR(500) NOT NULL,
    anio_publicacion INTEGER NOT NULL,
    identificador_persistente_doi VARCHAR(150) UNIQUE,
    cantidad_citas_registradas INTEGER NOT NULL DEFAULT 0,
    enfoque_metodologico_principal VARCHAR(120) NOT NULL,
    fecha_corte_citas DATE NOT NULL,
    CONSTRAINT llave_foranea_articulo_revista
        FOREIGN KEY (identificador_revista)
        REFERENCES revistas_academicas (identificador_revista)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT verificacion_citas_no_negativas
        CHECK (cantidad_citas_registradas >= 0)
);

-- ----------------------------------------------------------------------------
-- 4. TABLA PUENTE (RELACIÓN MUCHOS A MUCHOS): ASIGNACIONES TEMÁTICAS
--    JUNCTION TABLE (MANY-TO-MANY RELATIONSHIP): THEMATIC ASSIGNMENTS
-- ES: Vincula cada artículo con una o más disciplinas y documenta el sentido
--     analítico de cada cruce interdisciplinario.
-- EN: Links each article to one or more disciplines and documents the analytical
--     role of each interdisciplinary intersection.
-- ----------------------------------------------------------------------------
CREATE TABLE asignaciones_tematicas (
    identificador_asignacion INTEGER PRIMARY KEY AUTOINCREMENT,
    identificador_articulo INTEGER NOT NULL,
    identificador_tematica INTEGER NOT NULL,
    nivel_relevancia_disciplinar VARCHAR(50) NOT NULL,
    nota_cruce_analitico TEXT,
    CONSTRAINT llave_foranea_asignacion_articulo
        FOREIGN KEY (identificador_articulo)
        REFERENCES articulos_cientificos (identificador_articulo)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT llave_foranea_asignacion_tematica
        FOREIGN KEY (identificador_tematica)
        REFERENCES tematicas_disciplinarias (identificador_tematica)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT unicidad_articulo_tematica
        UNIQUE (identificador_articulo, identificador_tematica)
);

-- ----------------------------------------------------------------------------
-- 5. ÍNDICES DE RENDIMIENTO Y ESCALABILIDAD
--    PERFORMANCE AND SCALABILITY INDEXES
-- ES: Aceleran uniones (JOIN), filtros temporales y ordenamientos por citas
--     sin escanear toda la tabla de artículos al crecer el volumen de datos.
-- EN: Accelerate joins, time-based filters, and citation rankings without
--     scanning the entire articles table as dataset volume grows.
-- ----------------------------------------------------------------------------
CREATE INDEX indice_articulos_identificador_revista
    ON articulos_cientificos (identificador_revista);

CREATE INDEX indice_articulos_cantidad_citas
    ON articulos_cientificos (cantidad_citas_registradas DESC);

CREATE INDEX indice_articulos_anio_publicacion
    ON articulos_cientificos (anio_publicacion);

CREATE INDEX indice_asignaciones_identificador_tematica
    ON asignaciones_tematicas (identificador_tematica);