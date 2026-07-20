-- SQL files in this directory run once when the MySQL data volume is first created.
-- Add schema, seed data, or extensions here.

CREATE TABLE IF NOT EXISTS example_items (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);

INSERT INTO example_items (name)
VALUES ('First item');
