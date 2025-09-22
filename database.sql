-- Create database
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'complaint_portal')
BEGIN
    CREATE DATABASE complaint_portal;
    USE complaint_portal;
    

END
GO;

-- Create users table
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='users' AND xtype='U')
BEGIN
    CREATE TABLE users (
        id INT IDENTITY(1,1) PRIMARY KEY,
        email VARCHAR(255) NOT NULL,
        password VARCHAR(255) NOT NULL
    );
END

-- Insert default user (you)
INSERT INTO users (email, password)
VALUES ('aaishanimukhi@gmail.com', '123456');

-- Insert sample users
INSERT INTO users (email, password) VALUES
('riya@gmail.com', 'riyal123'),
('aman@gmail.com', 'aman123'),
('amit@gmail.com', 'amit123'),
('rohit@gmail.com', 'rohit123');

