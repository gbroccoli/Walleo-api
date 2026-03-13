-- +goose Up
CREATE TABLE IF NOT EXISTS milova_categories (
    id uuid NOT NULL PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid,
    name varchar NOT NULL,
    icon varchar,
    color varchar,
    is_system BOOLEAN DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT fk_milova_categories_user_id FOREIGN KEY (user_id) REFERENCES milova_users (id) ON DELETE CASCADE
);

-- +goose Down
DROP TABLE IF EXISTS milova_categories;