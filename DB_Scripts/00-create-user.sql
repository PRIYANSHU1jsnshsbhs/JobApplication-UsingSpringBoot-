-- Drop user first if they exist-- Drop user first if they exist

DROP USER IF EXISTS jobportal;DROP USER IF EXISTS 'jobportal'@'%';



-- Now create user with proper privileges-- Now create user with prop privileges

CREATE USER jobportal WITH PASSWORD 'jobportal';CREATE USER 'jobportal'@'localhost' IDENTIFIED BY 'jobportal';



-- Grant privileges on the database (you'll need to run this after creating the database)GRANT ALL PRIVILEGES ON * . * TO 'jobportal'@'localhost';
GRANT ALL PRIVILEGES ON DATABASE jobportal TO jobportal;

-- Grant schema privileges
GRANT ALL ON SCHEMA public TO jobportal;
