    -- +goose Up
CREATE TABLE IF NOT EXISTS milova_refresh_tokens (
    id uuid NOT NULL PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid NOT NULL ,
    token_hash varchar NOT NULL UNIQUE,
    user_agent varchar,
    ip_address varchar,
    expires_at timestamptz NOT NULL DEFAULT now(),
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT fk_milova_refresh_tokens_user_id FOREIGN KEY (id) REFERENCES milova_users (id) ON DELETE CASCADE
);

-- +goose Down
DROP TABLE IF EXISTS milova_refresh_tokens;