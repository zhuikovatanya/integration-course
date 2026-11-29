CREATE TABLE IF NOT EXISTS public.spares (
    spare_code TEXT PRIMARY KEY,
    spare_name TEXT,
    spare_description TEXT,
    spare_type TEXT,
    spare_status TEXT,
    price NUMERIC,
    quantity INTEGER,
    updated_at TIMESTAMP,
    updated_at_raw TEXT
);

CREATE TABLE IF NOT EXISTS public.spares_history (
    history_id BIGSERIAL PRIMARY KEY,
    spare_code TEXT NOT NULL,
    spare_name TEXT,
    spare_description TEXT,
    spare_type TEXT,
    spare_status TEXT,
    price NUMERIC,
    quantity INTEGER,
    updated_at_raw TEXT,
    captured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE
);

CREATE UNIQUE INDEX IF NOT EXISTS ux_spares_history_code_updated
ON public.spares_history (spare_code, updated_at_raw);