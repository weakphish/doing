-- name: CreateTask :one
INSERT INTO tasks (parent_id, name)
VALUES (?, ?)
RETURNING *;

-- name: GetTask :one
SELECT * FROM tasks WHERE id = ?;

-- name: ListTasks :many
SELECT * FROM tasks ORDER BY id;

-- name: SetTaskStatus :exec
UPDATE tasks SET status = ? WHERE id = ?;

-- name: HasUnfinishedChildren :one
SELECT EXISTS(
    SELECT 1 FROM tasks WHERE parent_id = ? AND status != 'done'
) AS has_unfinished;

-- Deleting a done parent that still has unfinished children reparents those
-- children to its parent first. Any other delete lets the FK cascade.
-- name: ReparentChildren :exec
UPDATE tasks SET parent_id = sqlc.arg(grandparent_id) WHERE parent_id = sqlc.arg(parent_id);

-- name: DeleteTask :exec
DELETE FROM tasks WHERE id = ?;
