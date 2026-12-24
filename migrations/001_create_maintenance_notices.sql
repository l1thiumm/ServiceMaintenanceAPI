CREATE TABLE IF NOT EXISTS maintenance_notices (
    id BIGSERIAL PRIMARY KEY,
    district_id VARCHAR(64) NOT NULL,
    notice_type VARCHAR(16) NOT NULL
        CHECK (notice_type IN ('planned', 'emergency')),
    description TEXT NOT NULL,
    starts_at TIMESTAMPTZ NOT NULL,
    ends_at TIMESTAMPTZ NOT NULL,
    status VARCHAR(24) NOT NULL
        CHECK (status IN ('scheduled', 'active', 'resolved', 'cancelled')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_maintenance_interval CHECK (ends_at > starts_at)
);

CREATE INDEX IF NOT EXISTS idx_notices_district_status_time
    ON maintenance_notices (district_id, status, starts_at, ends_at);