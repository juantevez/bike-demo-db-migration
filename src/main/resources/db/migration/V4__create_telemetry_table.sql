CREATE TABLE telemetry (
    id            UUID      PRIMARY KEY DEFAULT gen_random_uuid(),
    bike_id       UUID      NOT NULL REFERENCES bikes(id) ON DELETE CASCADE,
    lat           DECIMAL(9, 6)  NOT NULL,
    lng           DECIMAL(9, 6)  NOT NULL,
    speed_kmh     DECIMAL(5, 2)  CHECK (speed_kmh >= 0),
    battery_pct   SMALLINT       CHECK (battery_pct BETWEEN 0 AND 100),
    kafka_offset    BIGINT,       -- trazabilidad al evento Round Robin
    kafka_partition SMALLINT,     -- qué partición del topic bike.telemetry
    recorded_at   TIMESTAMP NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE telemetry IS 'Datos GPS/telemetría recibidos vía Kafka topic bike.telemetry (Round Robin)';
