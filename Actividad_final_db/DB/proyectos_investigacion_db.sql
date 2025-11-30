CREATE DATABASE GestionProyectosInvestigacion_db_v3;
GO

USE GestionProyectosInvestigacion_db_v3;
GO

CREATE TABLE dbo.profesores (
    id_profesores INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nombre NVARCHAR(100) NOT NULL,
    apellidos NVARCHAR(150) NOT NULL,
    despacho NVARCHAR(50) NULL,
    telefono NVARCHAR(20) NULL,
    es_doctor BIT NOT NULL DEFAULT(0)
);
CREATE UNIQUE INDEX ux_profesores_nombre_apellidos_telefono ON dbo.profesores (nombre, apellidos, telefono);
CREATE INDEX ix_profesores_apellidos ON dbo.profesores(apellidos);
GO

CREATE TABLE dbo.proyectos (
    id_proyectos INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    codigo_referencia NVARCHAR(50) NOT NULL,
    nombre NVARCHAR(200) NOT NULL,
    acronimo NVARCHAR(50) NULL,
    presupuesto_total DECIMAL(15,2) NOT NULL DEFAULT(0.00),
    programa_financiador NVARCHAR(200) NULL,
    fecha_inicio DATE NULL,
    fecha_fin DATE NULL,
    descripcion NVARCHAR(MAX) NULL
);
CREATE UNIQUE INDEX ux_proyectos_codigo_referencia ON dbo.proyectos(codigo_referencia);
CREATE INDEX ix_proyectos_nombre ON dbo.proyectos(nombre);
GO

CREATE TABLE dbo.lineas_investigacion (
    id_lineas_investigacion INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    codigo_linea_investigacion NVARCHAR(50) NOT NULL,
    nombre NVARCHAR(200) NOT NULL
);
CREATE UNIQUE INDEX ux_lineas_codigo ON dbo.lineas_investigacion(codigo_linea_investigacion);
CREATE INDEX ix_lineas_nombre ON dbo.lineas_investigacion(nombre);
GO

CREATE TABLE dbo.descripcion_lineas_investigacion (
    id_desc_lineas_investigacion INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_linea INT NOT NULL,
    descriptor NVARCHAR(200) NOT NULL,
    CONSTRAINT fk_desc_linea_linea FOREIGN KEY (id_linea)
        REFERENCES dbo.lineas_investigacion(id_lineas_investigacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

CREATE TABLE dbo.profesores_lineas_investigacion (
    id_prof_lineas_investigacion INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_profesor INT NOT NULL,
    id_linea INT NOT NULL,
    fecha_asignacion DATE NULL,
    CONSTRAINT ux_prof_linea UNIQUE (id_profesor, id_linea),
    CONSTRAINT fk_proflinea_prof FOREIGN KEY (id_profesor)
        REFERENCES dbo.profesores(id_profesores)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_proflinea_linea FOREIGN KEY (id_linea)
        REFERENCES dbo.lineas_investigacion(id_lineas_investigacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

CREATE TABLE dbo.supervisiones (
    id_supervisiones INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_doctor INT NOT NULL,
    id_no_doctor INT NULL,
    fecha_inicio DATE NULL,
    fecha_fin DATE NULL,
    CONSTRAINT fk_superv_doctor FOREIGN KEY (id_doctor)
        REFERENCES dbo.profesores(id_profesores)
        ON UPDATE CASCADE
        ON DELETE NO ACTION, -- RESTRICT equivalent
    CONSTRAINT fk_superv_no_doctor FOREIGN KEY (id_no_doctor)
        REFERENCES dbo.profesores(id_profesores)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);
GO

CREATE TABLE dbo.participaciones (
    id_participacion INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_profesor INT NOT NULL,
    id_proyecto INT NOT NULL,
    fecha_inicio DATE NULL,
    fecha_fin DATE NULL,
    CONSTRAINT ux_participacion_prof_proy UNIQUE (id_profesor, id_proyecto),
    CONSTRAINT fk_participacion_prof FOREIGN KEY (id_profesor)
        REFERENCES dbo.profesores(id_profesores)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_participacion_proy FOREIGN KEY (id_proyecto)
        REFERENCES dbo.proyectos(id_proyectos)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

CREATE TABLE dbo.publicaciones (
    id_publicaciones INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    tipo_publicacion NVARCHAR(50) NOT NULL,
    titulo NVARCHAR(300) NOT NULL,
    id_proyecto INT NULL,
    fecha_publicacion DATE NULL,
    resumen NVARCHAR(MAX) NULL,
    CONSTRAINT fk_publicacion_proyecto FOREIGN KEY (id_proyecto)
        REFERENCES dbo.proyectos(id_proyectos)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);
CREATE INDEX ix_publicaciones_titulo ON dbo.publicaciones(titulo);
GO

CREATE TABLE dbo.congresos (
    id_congreso INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nombre_congreso NVARCHAR(200) NOT NULL,
    tipo_congreso NVARCHAR(50) NULL,
    lugar NVARCHAR(150) NULL,
    editorial_actas NVARCHAR(150) NULL
);
CREATE INDEX ix_congresos_nombre ON dbo.congresos(nombre_congreso);
GO

CREATE TABLE dbo.publicaciones_congresos (
    id_publicaciones_congresos INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_publicacion INT NOT NULL,
    id_congreso INT NOT NULL,
    nombre_congreso NVARCHAR(200) NULL,
    tipo_congreso NVARCHAR(50) NULL,
    fecha_inicio DATE NULL,
    fecha_fin DATE NULL,
    lugar NVARCHAR(150) NULL,
    editorial_actas NVARCHAR(150) NULL,
    CONSTRAINT ux_pub_congreso UNIQUE (id_publicacion),
    CONSTRAINT fk_pubcong_pub FOREIGN KEY (id_publicacion)
        REFERENCES dbo.publicaciones(id_publicaciones)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_pubcong_cong FOREIGN KEY (id_congreso)
        REFERENCES dbo.congresos(id_congreso)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

CREATE TABLE dbo.revistas (
    id_revista INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nombre_revista NVARCHAR(200) NOT NULL,
    editorial NVARCHAR(150) NULL
);
CREATE INDEX ix_revistas_nombre ON dbo.revistas(nombre_revista);
GO

CREATE TABLE dbo.publicaciones_revistas (
    id_publicaciones_revistas INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_publicacion INT NOT NULL,
    id_revista INT NOT NULL,
    volumen NVARCHAR(20) NULL,
    numero NVARCHAR(20) NULL,
    pagina_inicio INT NULL,
    pagina_fin INT NULL,
    doi NVARCHAR(100) NULL,
    CONSTRAINT ux_pubrev_pub UNIQUE (id_publicacion),
    CONSTRAINT fk_pubrev_pub FOREIGN KEY (id_publicacion)
        REFERENCES dbo.publicaciones(id_publicaciones)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_pubrev_rev FOREIGN KEY (id_revista)
        REFERENCES dbo.revistas(id_revista)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

CREATE TABLE dbo.autores_publicaciones (
    id_autores_publicaciones INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_publicacion INT NOT NULL,
    id_profesor INT NOT NULL,
    orden_autoria INT NOT NULL DEFAULT(1),
    linea_investigacion_id INT NULL,
    contribucion NVARCHAR(200) NULL,
    CONSTRAINT ux_autores_pub UNIQUE (id_publicacion, id_profesor),
    CONSTRAINT fk_autores_pub FOREIGN KEY (id_publicacion)
        REFERENCES dbo.publicaciones(id_publicaciones)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_autores_prof FOREIGN KEY (id_profesor)
        REFERENCES dbo.profesores(id_profesores)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_autores_linea FOREIGN KEY (linea_investigacion_id)
        REFERENCES dbo.lineas_investigacion(id_lineas_investigacion)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);
GO

CREATE TABLE dbo.publicaciones_lineas_investigaciones (
    id_pub_lineas_investigacion INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    id_publicaciones INT NOT NULL,
    id_linea_investigacion INT NOT NULL,
    CONSTRAINT ux_pub_linea UNIQUE (id_publicaciones, id_linea_investigacion),
    CONSTRAINT fk_publinea_pub FOREIGN KEY (id_publicaciones)
        REFERENCES dbo.publicaciones(id_publicaciones)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_publinea_linea FOREIGN KEY (id_linea_investigacion)
        REFERENCES dbo.lineas_investigacion(id_lineas_investigacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

