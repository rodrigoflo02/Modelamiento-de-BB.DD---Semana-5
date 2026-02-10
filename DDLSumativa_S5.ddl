-- Generado por Oracle SQL Developer Data Modeler 23.1.0.087.0806
--   en:        2026-02-09 22:22:40 CLST
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE boleta (
    num_boleta         NUMBER(4) NOT NULL,
    fecha_boleta       DATE NOT NULL,
    cliente_id_cliente NUMBER(5) NOT NULL,
    descripcion        VARCHAR2(50) NOT NULL,
    total_venta        NUMBER(7) NOT NULL
);

ALTER TABLE boleta ADD CONSTRAINT boleta_pk PRIMARY KEY ( num_boleta );

CREATE TABLE cliente (
    id_cliente        NUMBER(5) NOT NULL,
    primer_nombre     VARCHAR2(25) NOT NULL,
    segundo_nombre    VARCHAR2(25) NOT NULL,
    primer_apellido   VARCHAR2(25) NOT NULL,
    segundo_apellido  VARCHAR2(25) NOT NULL,
    comuna_cod_comuna NUMBER(3) NOT NULL,
    telefono_id_fono  NUMBER(3) NOT NULL
);

ALTER TABLE cliente ADD CONSTRAINT cliente_pk PRIMARY KEY ( id_cliente );

CREATE TABLE comuna (
    cod_comuna        NUMBER(3) NOT NULL,
    nombre            VARCHAR2(20) NOT NULL,
    cod_region        NUMBER(2) NOT NULL,
    region_cod_region NUMBER(2) NOT NULL
);

ALTER TABLE comuna ADD CONSTRAINT comuna_pk PRIMARY KEY ( cod_comuna );

CREATE TABLE email (
    id_email VARCHAR2(3) NOT NULL,
    email    VARCHAR2(50) NOT NULL
);

ALTER TABLE email ADD CONSTRAINT email_pk PRIMARY KEY ( id_email );

ALTER TABLE email ADD CONSTRAINT email_email_un UNIQUE ( email );

CREATE TABLE empresa (
    rut            NUMBER(10) NOT NULL,
    id_empresa     NUMBER(3) NOT NULL,
    nombre_empresa VARCHAR2(30) NOT NULL
);

ALTER TABLE empresa ADD CONSTRAINT empresa_pk PRIMARY KEY ( rut );

ALTER TABLE empresa ADD CONSTRAINT empresa_pkv1 UNIQUE ( id_empresa );

CREATE TABLE marca (
    id_marca     NUMBER(3) NOT NULL,
    nombre_marca VARCHAR2(15) NOT NULL
);

ALTER TABLE marca ADD CONSTRAINT marca_pk PRIMARY KEY ( id_marca );

CREATE TABLE modelo (
    id_modelo          VARCHAR2(3) NOT NULL,
    descripcion_modelo VARCHAR2(50) NOT NULL,
    marca_id_marca     NUMBER(3) NOT NULL
);

ALTER TABLE modelo ADD CONSTRAINT modelo_pk PRIMARY KEY ( id_modelo,
                                                          marca_id_marca );

CREATE TABLE persona_natural (
    rut        NUMBER(10) NOT NULL,
    id_persona NUMBER(3) NOT NULL,
    nombre     VARCHAR2(15) NOT NULL,
    apellido   VARCHAR2(15) NOT NULL
);

ALTER TABLE persona_natural ADD CONSTRAINT persona_natural_pk PRIMARY KEY ( rut );

ALTER TABLE persona_natural ADD CONSTRAINT persona_natural_pkv1 UNIQUE ( id_persona );

CREATE TABLE producto (
    id_producto           NUMBER(4) NOT NULL,
    nombre_producto       VARCHAR2(30) NOT NULL,
    descripcion           VARCHAR2(50) NOT NULL,
    fecha_vencimiento     DATE,
    categoria_producto    VARCHAR2(20) NOT NULL,
    monto_venta           NUMBER(7) NOT NULL,
    sucursal_sigla        VARCHAR2(20) NOT NULL,
    proveedor_rut         NUMBER(10) NOT NULL,
    modelo_id_modelo      VARCHAR2(3) NOT NULL,
    modelo_marca_id_marca NUMBER(3) NOT NULL
);

ALTER TABLE producto ADD CONSTRAINT producto_pk PRIMARY KEY ( id_producto,
                                                              sucursal_sigla );

CREATE TABLE "PRODUCTO-BOLETA" (
    producto_id_producto NUMBER(4) NOT NULL,
    producto_sigla       VARCHAR2(20) NOT NULL,
    boleta_num_boleta    NUMBER(4) NOT NULL,
    cantidad             NUMBER NOT NULL
);

ALTER TABLE "PRODUCTO-BOLETA"
    ADD CONSTRAINT "PRODUCTO-BOLETA_PK" PRIMARY KEY ( producto_id_producto,
                                                      producto_sigla,
                                                      boleta_num_boleta );

CREATE TABLE proveedor (
    rut                NUMBER(10) NOT NULL,
    dv                 NUMBER(1) NOT NULL,
    calle_direccion    VARCHAR2(40) NOT NULL,
    num_calle          NUMBER(4) NOT NULL,
    codpostal          NUMBER(7),
    comuna_cod_comuna  NUMBER(3) NOT NULL,
    website_id_website VARCHAR2(3),
    email_id_email     VARCHAR2(3) NOT NULL,
    telefono_id_fono   NUMBER(3) NOT NULL
);

ALTER TABLE proveedor ADD CONSTRAINT proveedor_pk PRIMARY KEY ( rut );

ALTER TABLE proveedor ADD CONSTRAINT proveedor_rut_un UNIQUE ( rut );

CREATE TABLE region (
    cod_region    NUMBER(2) NOT NULL,
    nombre_region VARCHAR2(30) NOT NULL
);

ALTER TABLE region ADD CONSTRAINT region_pk PRIMARY KEY ( cod_region );

CREATE TABLE sucursal (
    sigla             VARCHAR2(20) NOT NULL,
    nombre            VARCHAR2(20) NOT NULL,
    comuna_cod_comuna NUMBER(3) NOT NULL
);

ALTER TABLE sucursal ADD CONSTRAINT sucursal_pk PRIMARY KEY ( sigla );

CREATE TABLE telefono (
    id_fono NUMBER(3) NOT NULL,
    fono    NUMBER(12) NOT NULL
);

ALTER TABLE telefono ADD CONSTRAINT telefono_pk PRIMARY KEY ( id_fono );

CREATE TABLE website (
    id_website VARCHAR2(3) NOT NULL,
    website    VARCHAR2(50) NOT NULL
);

ALTER TABLE website ADD CONSTRAINT website_pk PRIMARY KEY ( id_website );

ALTER TABLE boleta
    ADD CONSTRAINT boleta_cliente_fk FOREIGN KEY ( cliente_id_cliente )
        REFERENCES cliente ( id_cliente );

ALTER TABLE cliente
    ADD CONSTRAINT cliente_comuna_fk FOREIGN KEY ( comuna_cod_comuna )
        REFERENCES comuna ( cod_comuna );

ALTER TABLE cliente
    ADD CONSTRAINT cliente_telefono_fk FOREIGN KEY ( telefono_id_fono )
        REFERENCES telefono ( id_fono );

ALTER TABLE comuna
    ADD CONSTRAINT comuna_region_fk FOREIGN KEY ( region_cod_region )
        REFERENCES region ( cod_region );

ALTER TABLE empresa
    ADD CONSTRAINT empresa_proveedor_fk FOREIGN KEY ( rut )
        REFERENCES proveedor ( rut );

ALTER TABLE modelo
    ADD CONSTRAINT modelo_marca_fk FOREIGN KEY ( marca_id_marca )
        REFERENCES marca ( id_marca );

ALTER TABLE persona_natural
    ADD CONSTRAINT persona_natural_proveedor_fk FOREIGN KEY ( rut )
        REFERENCES proveedor ( rut );

ALTER TABLE producto
    ADD CONSTRAINT producto_modelo_fk FOREIGN KEY ( modelo_id_modelo,
                                                    modelo_marca_id_marca )
        REFERENCES modelo ( id_modelo,
                            marca_id_marca );

ALTER TABLE producto
    ADD CONSTRAINT producto_proveedor_fk FOREIGN KEY ( proveedor_rut )
        REFERENCES proveedor ( rut );

ALTER TABLE producto
    ADD CONSTRAINT producto_sucursal_fk FOREIGN KEY ( sucursal_sigla )
        REFERENCES sucursal ( sigla );

ALTER TABLE "PRODUCTO-BOLETA"
    ADD CONSTRAINT "PRODUCTO-BOLETA_BOLETA_FK" FOREIGN KEY ( boleta_num_boleta )
        REFERENCES boleta ( num_boleta );

ALTER TABLE "PRODUCTO-BOLETA"
    ADD CONSTRAINT "PRODUCTO-BOLETA_PRODUCTO_FK" FOREIGN KEY ( producto_id_producto,
                                                               producto_sigla )
        REFERENCES producto ( id_producto,
                              sucursal_sigla );

ALTER TABLE proveedor
    ADD CONSTRAINT proveedor_comuna_fk FOREIGN KEY ( comuna_cod_comuna )
        REFERENCES comuna ( cod_comuna );

ALTER TABLE proveedor
    ADD CONSTRAINT proveedor_email_fk FOREIGN KEY ( email_id_email )
        REFERENCES email ( id_email );

ALTER TABLE proveedor
    ADD CONSTRAINT proveedor_telefono_fk FOREIGN KEY ( telefono_id_fono )
        REFERENCES telefono ( id_fono );

ALTER TABLE proveedor
    ADD CONSTRAINT proveedor_website_fk FOREIGN KEY ( website_id_website )
        REFERENCES website ( id_website );

ALTER TABLE sucursal
    ADD CONSTRAINT sucursal_comuna_fk FOREIGN KEY ( comuna_cod_comuna )
        REFERENCES comuna ( cod_comuna );

--  ERROR: No Discriminator Column found in Arc FKArc_1 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc FKArc_1 - constraint trigger for Arc cannot be generated

--  ERROR: No Discriminator Column found in Arc Arc_2 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc Arc_2 - constraint trigger for Arc cannot be generated



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            15
-- CREATE INDEX                             0
-- ALTER TABLE                             36
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   4
-- WARNINGS                                 0
