CREATE TABLE bikes (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    serial_number VARCHAR(50)  NOT NULL UNIQUE,
    brand_id      UUID         NOT NULL REFERENCES brands(id) ON DELETE RESTRICT,
    model         VARCHAR(100) NOT NULL,
    category      VARCHAR(50)  NOT NULL
                  CHECK (category IN ('MTB', 'Road', 'Urban', 'Gravel', 'BMX')),
    year          SMALLINT     NOT NULL CHECK (year BETWEEN 2000 AND 2100),
    status        VARCHAR(20)  NOT NULL DEFAULT 'ACTIVE'
                  CHECK (status IN ('ACTIVE', 'STOLEN', 'FOUND', 'INACTIVE')),
    owner_id      VARCHAR(50),
    created_at    TIMESTAMP    NOT NULL DEFAULT NOW(),
    updated_at    TIMESTAMP    NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE bikes IS 'Catálogo principal de bicicletas';
COMMENT ON COLUMN bikes.serial_number IS 'Número de serie único del fabricante';
COMMENT ON COLUMN bikes.status        IS 'Estado actual: ACTIVE | STOLEN | FOUND | INACTIVE';

