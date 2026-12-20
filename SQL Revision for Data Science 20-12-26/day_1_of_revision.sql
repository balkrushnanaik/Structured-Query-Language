CREATE DATABASE IF NOT EXISTS Revision_of_SQL;

USE Revision_of_SQL;

-- The DROP DATABASE command is used to permanently delete a database, along with all its tables, data and objects.
DROP DATABASE advanced_sql_concepts;

-- The RENAME DATABASE command can be used where you need to rename an existing database
    -- MySQL previously supported this command but removed it because it could cause data inconsistency if the operation failed.
-- The SHOW DATABASES command is used to display the list of databases available databases.
SHOW DATABASES;

-- The BACKUP DATABASE command is used to create a backup of a database. It helps protect data and restore it if the original database is lost or damaged.
   -- MySQL does not support the BACKUP DATABASE command because it is a vendor-specific SQL statement. MySQL provides separate backup utilities such as mysqldump to perform database backups.
