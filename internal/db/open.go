package db

import (
	"database/sql"
	"fmt"

	_ "modernc.org/sqlite"
)

// Open opens a SQLite database at path and verifies that it is reachable.
// Foreign key constraints are enforced on every connection the pool opens.
func Open(path string) (*sql.DB, error) {
	dsn := path + "?_pragma=foreign_keys(1)"
	database, err := sql.Open("sqlite", dsn)
	if err != nil {
		return nil, fmt.Errorf("open SQLite database: %w", err)
	}

	if err := database.Ping(); err != nil {
		database.Close()
		return nil, fmt.Errorf("connect to SQLite database: %w", err)
	}

	return database, nil
}
