-- Cite the opening hour
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.visits (id TEXT PRIMARY KEY, topic TEXT, body TEXT);

INSERT INTO unishop.visits VALUES ('A', 'telescope', 'telescope tour starts at nine'), ('B', 'garden', 'garden tour starts at six'), ('C', 'gallery', 'gallery opens at ten');

SELECT id, topic
FROM unishop.visits
ORDER BY id;

SELECT id, body
FROM unishop.visits
WHERE topic = 'telescope';
