-- bikes: búsquedas frecuentes por marca y estado
CREATE INDEX idx_bikes_brand_id  ON bikes(brand_id);
CREATE INDEX idx_bikes_status    ON bikes(status);
CREATE INDEX idx_bikes_category  ON bikes(category);

-- búsqueda combinada más común en la API
CREATE INDEX idx_bikes_brand_status ON bikes(brand_id, status);

-- historial: siempre se consulta por bicicleta ordenado por tiempo
CREATE INDEX idx_status_history_bike_id    ON bike_status_history(bike_id);
CREATE INDEX idx_status_history_changed_at ON bike_status_history(changed_at DESC);

-- telemetría: queries por bicicleta en rango de tiempo
CREATE INDEX idx_telemetry_bike_id     ON telemetry(bike_id);
CREATE INDEX idx_telemetry_recorded_at ON telemetry(recorded_at DESC);

-- índice compuesto para queries tipo "últimas N posiciones de bike X"
CREATE INDEX idx_telemetry_bike_time ON telemetry(bike_id, recorded_at DESC);
