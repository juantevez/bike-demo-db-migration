CREATE TABLE bike_status_history (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bike_id         UUID        NOT NULL REFERENCES bikes(id) ON DELETE CASCADE,
    previous_status VARCHAR(20)
                    CHECK (previous_status IN ('ACTIVE', 'STOLEN', 'FOUND', 'INACTIVE')),
    new_status      VARCHAR(20) NOT NULL
                    CHECK (new_status IN ('ACTIVE', 'STOLEN', 'FOUND', 'INACTIVE')),
    reason          TEXT,
    kafka_offset    BIGINT,       -- offset del evento Kafka que disparó el cambio
    kafka_partition SMALLINT,     -- partición de origen (útil para debug)
    changed_at      TIMESTAMP NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE bike_status_history  IS 'Historial de cambios de estado, trazable hasta el evento Kafka';
COMMENT ON COLUMN bike_status_history.kafka_offset    IS 'Offset del mensaje Kafka que originó el cambio';
COMMENT ON COLUMN bike_status_history.kafka_partition IS 'Partición Kafka de origen del evento';
