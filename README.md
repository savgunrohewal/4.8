# TaskBridge ERD Fix

This repository contains the corrected Entity Relationship Diagram and PostgreSQL schema for the **TaskBridge** task management system.

## 1. Problems in the Original ERD

The original ERD had design flaws and inconsistencies that could cause duplicate data, weak relationships, and poor database structure.

### Identified Problems

- **Redundant attributes:** Storing user or project details directly inside the `tasks` table would repeat the same data many times.
- **Missing primary keys:** Each entity must have a clear unique identifier such as `user_id`, `project_id`, and `task_id`.
- **Missing foreign keys:** Tasks must reference the user assigned to them and the project they belong to.
- **Incorrect relationships:** The correct design should show one user having many tasks and one project having many tasks.
- **Normalization issues:** User information, project information, and task information should be stored in separate tables.
- **Missing constraints:** Important fields such as user email, task title, task status, and foreign keys should not be left without validation.
- **Possible duplicate values:** User email should be unique because two users should not share the same email address.

## 2. Corrected Design

The corrected ERD uses three main entities:

1. **Users**
2. **Projects**
3. **Tasks**

### Correct Relationships

- A user can be assigned multiple tasks.
- A project can contain multiple tasks.
- Each task belongs to one user.
- Each task belongs to one project.

This creates two one-to-many relationships:

- `users.user_id` → `tasks.user_id`
- `projects.project_id` → `tasks.project_id`

## 3. Database Schema Explanation

### Users Table

The `users` table stores information about users of the system.

Important fields:

- `user_id` is the primary key.
- `name` is required.
- `email` is required and unique.
- `created_at` stores the record creation time.

### Projects Table

The `projects` table stores project information.

Important fields:

- `project_id` is the primary key.
- `project_name` is required and unique.
- `description` stores optional project details.
- `start_date` and `end_date` store project timeline information.
- A check constraint ensures the project end date is not earlier than the start date.

### Tasks Table

The `tasks` table stores task information.

Important fields:

- `task_id` is the primary key.
- `title` is required.
- `status` is required and restricted to `Pending`, `In Progress`, or `Completed`.
- `user_id` is a foreign key referencing `users(user_id)`.
- `project_id` is a foreign key referencing `projects(project_id)`.

## 4. How to Run the Schema

Run the schema using PostgreSQL:

```bash
psql -U username -d database_name -f schema.sql
```

Verify that the tables were created:

```sql
\dt
```

Inspect each table:

```sql
\d users
\d projects
\d tasks
```

## 5. Expected Output

After running the schema, PostgreSQL should show these tables:

- `users`
- `projects`
- `tasks`

The `tasks` table should contain foreign keys connecting it to both `users` and `projects`.

## 6. Files Included

```text
taskbridge-erd-fix
│
├── corrected_erd.png
├── schema.sql
└── README.md
```
