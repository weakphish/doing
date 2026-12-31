package db

// Status values stored in tasks.status. sqlc does not derive a Go type from
// the column's CHECK constraint, so these are just plain strings.
const (
	StatusTodo    = "todo"
	StatusDoing   = "doing"
	StatusBlocked = "blocked"
	StatusDone    = "done"
)
