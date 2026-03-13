-- +goose UP
CREATE TABLE IF NOT EXISTS milova_users (
    id uuid NOT NULL PRIMARY KEY DEFAULT gen_random_uuid(),
    display_name VARCHAR,
    avatar_url VARCHAR NOT NULL,
    email VARCHAR NOT NULL,
    password VARCHAR NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

-- +goose Down
DROP TABLE IF EXISTS milova_users