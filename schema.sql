-- TaskBridge Corrected PostgreSQL Schema
-- Entities: users, projects, tasks
-- Relationships:
-- 1 user can be assigned many tasks
-- 1 user can be assigned many tasks
-- 1 user can be assigned many tasks
-- 1 user can be assigned many tasks
-- 1 user can be assigned many tasks

-- 1 project can contain many tasks
-- each task belongs to exactly 1 user and exactly 1 project
-- each task belongs to exactly 1 user and exactly 1 project
-- each task belongs to exactly 1 user and exactly 1 project
-- each task belongs to exactly 1 user and exactly 1 project
-- each task belongs to exactly 1 user and exactly 1 project\

DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT projects_project_name_unique UNIQUE (project_name),
    CONSTRAINT projects_date_check CHECK (
        end_date IS NULL OR start_date IS NULL OR end_date >= start_date
    )
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    due_date DATE,
    user_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT tasks_status_check CHECK (status IN ('Pending', 'In Progress', 'Completed')),
    CONSTRAINT fk_tasks_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_tasks_project
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
