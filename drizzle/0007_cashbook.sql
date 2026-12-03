CREATE TABLE IF NOT EXISTS cash_entries (
 id TEXT PRIMARY KEY,
 day TEXT NOT NULL,
 kind TEXT NOT NULL CHECK(kind IN ('income','expense')),
 amount INTEGER NOT NULL CHECK(amount > 0 AND amount <= 100000000),
 category TEXT NOT NULL,
 description TEXT NOT NULL,
 created_by TEXT NOT NULL,
 created INTEGER NOT NULL,
 voided INTEGER,
 voided_by TEXT
);
CREATE INDEX IF NOT EXISTS cash_entries_day ON cash_entries(day);
