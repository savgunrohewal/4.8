# TaskBridge Video Explanation Script

Hello everyone, my project is TaskBridge ERD Fix.

In the original ER diagram, the main problems were missing or unclear primary keys, missing foreign key relationships, redundant fields, and weak constraints. A task management system should not repeat user or project details inside every task record. Instead, users, projects, and tasks should be stored separately.

In my corrected ERD, I created three entities: Users, Projects, and Tasks. The Users table has user_id as the primary key, along with name and unique email. The Projects table has project_id as the primary key, project_name, description, start_date, and end_date. The Tasks table has task_id as the primary key, title, description, status, due_date, user_id, and project_id.

The corrected relationships are simple and normalized. One user can be assigned many tasks, and one project can contain many tasks. Each task belongs to exactly one user and exactly one project. This is implemented using two foreign keys in the tasks table: user_id references users, and project_id references projects.

In the PostgreSQL schema, I used primary keys for all tables, unique constraints for email and project name, NOT NULL constraints for required fields, and check constraints for task status and project dates. The task status can only be Pending, In Progress, or Completed.

To test the schema, I run the command: psql -U username -d database_name -f schema.sql. After that, I use \dt to check the tables and \d users, \d projects, and \d tasks to inspect the structure. The output confirms that the tables are created correctly and the foreign key relationships are implemented.

Thank you.
