
-- Question 1: Creating a Complete Database Backup
-- ============================================================
-- Command:
mysqldump -u root -p sales > sales_backup.sql

-- Explanation:
-- 1. What the command does:
--    - 'mysqldump' invokes the MySQL command-line backup utility.
--    - '-u root' specifies 'root' as the MySQL user account.
--    - '-p' instructs MySQL to securely prompt for the root password before running.
--    - 'sales' specifies the target database to export (both table structures/schema and data).
--    - '> sales_backup.sql' redirects the output into a file named sales_backup.sql.
--
-- 2. Why regular database backups are important:
--    Regular backups protect critical business data against accidental deletion,
--    hardware failures, software bugs during updates, and cyberattacks (such as ransomware),
--    allowing quick recovery with minimal downtime and data loss.


-- Question 2: Backing Up All Databases
-- ============================================================
-- Command:
mysqldump -u root -p --all-databases > all_databases_backup.sql

-- Explanation:
-- 1. What the command does:
--    - '--all-databases' instructs mysqldump to export every database hosted on the 
--      MySQL server instance (including system databases, user privileges, and 'sales')
--      into a single SQL dump file named all_databases_backup.sql.
--
-- 2. Why backing up all databases is important before server migration:
--    - Prevents data loss if an error, network interruption, or hardware issue occurs 
--      during the transfer.
--    - Ensures all related databases, schemas, stored procedures, and user permissions 
--      are preserved intact so applications continue running smoothly on the new server.
--    - Provides an immediate rollback point if the new server environment encounters 
--      compatibility issues.
