-- Modelo relacional: Gestión de Terceros (compatible con PostgreSQL / MySQL / SQL Server con ajustes menores)

CREATE TABLE tercero (
    id          INT PRIMARY KEY,
    tipo        CHAR(1)      NOT NULL CHECK (tipo IN ('N','J')),   -- N = natural, J = jurídica
    telefono    VARCHAR(15)  NOT NULL,
    correo      VARCHAR(120) NOT NULL,
    direccion   VARCHAR(200) NOT NULL,
    estado      CHAR(1)      NOT NULL DEFAULT 'A' CHECK (estado IN ('A','I'))  -- A = activo, I = inactivo
);

CREATE TABLE persona_natural (
    tercero_id     INT PRIMARY KEY REFERENCES tercero(id),
    nombres        VARCHAR(80)  NOT NULL,
    apellidos      VARCHAR(80)  NOT NULL,
    tipo_id        CHAR(2)      NOT NULL CHECK (tipo_id IN ('CC','CE','TI')),
    identificacion VARCHAR(15)  NOT NULL,
    CONSTRAINT uq_pn_identificacion UNIQUE (tipo_id, identificacion)
);

CREATE TABLE persona_juridica (
    tercero_id   INT PRIMARY KEY REFERENCES tercero(id),
    razon_social VARCHAR(150) NOT NULL,
    nit          VARCHAR(12)  NOT NULL UNIQUE
);

CREATE TABLE sede (
    id          INT PRIMARY KEY,
    tercero_id  INT          NOT NULL REFERENCES tercero(id),
    nombre      VARCHAR(100) NOT NULL,
    direccion   VARCHAR(200) NOT NULL,
    telefono    VARCHAR(15)  NOT NULL,
    estado      CHAR(1)      NOT NULL DEFAULT 'A' CHECK (estado IN ('A','I'))
);

-- Consulta de la grilla (filtro por identificación o NIT)
SELECT COALESCE(pn.identificacion, pj.nit)               AS identificacion_nit,
       COALESCE(pn.nombres || ' ' || pn.apellidos, pj.razon_social) AS nombre_razon_social,
       t.telefono, t.estado
FROM tercero t
LEFT JOIN persona_natural  pn ON pn.tercero_id = t.id
LEFT JOIN persona_juridica pj ON pj.tercero_id = t.id
WHERE pn.identificacion = :filtro OR pj.nit = :filtro;

-- Editar (solo el estado)
UPDATE tercero SET estado = :nuevo_estado WHERE id = :id;
