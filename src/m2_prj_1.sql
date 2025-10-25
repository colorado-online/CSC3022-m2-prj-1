-- Filename: m2_prj_1.sql
-- Author: Colorado Online
-- Student Name: [Enter your full name here]

CREATE DATABASE m2prj1db;
USE m2prj1db;

-- this table is used for user authentication at the application level
CREATE TABLE Users (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- password is '12345678'
INSERT INTO Users 
VALUES ('jdoe', '$2b$12$Vp.dRolLABv7lg7Teyvi3egweqI8jRN.qU9RZLzzbnHaUAc3f0tBK', 'client', CURRENT_TIMESTAMP);

-- password is 'password'
INSERT INTO Users 
VALUES ('asmith', '$2b$12$.S/cDy1kGufgoR8eq3pJV.Qf3pU9breXtMDZDiOp5k26dQFFalhme', 'client', CURRENT_TIMESTAMP);

-- password is james007
INSERT INTO Users 
VALUES ('james', '$2b$12$A0zHMfsSYN50SE1bjqdifelZWQc0co1i8tDJMKoHabAElVZXZ01ZO', 'client', CURRENT_TIMESTAMP);

-- password is 'peetscoffee'
INSERT INTO Users 
VALUES ('mgarcia', '$2b$12$Y2Abic7u5tPBbwa/Xm6p.uPCRkc32/CMVDrwKwV7GGfGGsO3Ri7q6', 'attorney', CURRENT_TIMESTAMP);

-- password is 'lchan123'
INSERT INTO Users 
VALUES ('lchan', '$2b$12$W2Du4AaRKaooBoYrQ76JsOS/bx63ft0p0gvHduFSzsoYeV.677kTa', 'attorney', CURRENT_TIMESTAMP);

-- password is rpatel2025
INSERT INTO Users 
VALUES ('rpatel', '$2b$12$AkhhM/zN8HL1.bnMCvrOrOzqweLDOzkYfnpeksNhh3HhAgMOKAXvy', 'admin', CURRENT_TIMESTAMP);

CREATE TABLE Clients (
    username VARCHAR(50) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
    FOREIGN KEY (username) REFERENCES Users(username)
);

INSERT INTO Clients 
VALUES ('jdoe', 'John', 'Doe', 'jdoe@gmail.com', '(720) 123-4567', '123 South North St', CURRENT_TIMESTAMP);

INSERT INTO Clients 
VALUES ('asmith', 'Adam', 'Smith', 'asmith@gmail.com', '(720) 234-5678', '234 North West St', CURRENT_TIMESTAMP);

INSERT INTO Clients 
VALUES ('james', 'James', 'Brown', 'james@gmail.com', '(720) 345-6789', '345 North East St', CURRENT_TIMESTAMP);

CREATE TABLE Attorneys (
    username VARCHAR(50) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100),
    FOREIGN KEY (username) REFERENCES Users(username)
);

-- Insert attorney 'mgarcia'
INSERT INTO Attorneys (username, first_name, last_name, specialization)
VALUES ('mgarcia', 'Maria', 'Garcia', 'Family Law');

-- Insert attorney 'lchan'
INSERT INTO Attorneys (username, first_name, last_name, specialization)
VALUES ('lchan', 'Leonard', 'Chan', 'Intellectual Property');

CREATE TABLE Cases (
    case_id INT AUTO_INCREMENT PRIMARY KEY,
    client VARCHAR(50),
    attorney VARCHAR(50),
    case_type VARCHAR(50),
    case_status VARCHAR(20),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (client) REFERENCES Clients(username),
    FOREIGN KEY (attorney) REFERENCES Attorneys(username)
);

-- Cases for jdoe
INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('jdoe', 'mgarcia', 'Divorce', 'Open', 'Client is initiating divorce proceedings.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('jdoe', 'lchan', 'Trademark Registration', 'Pending', 'Client is registering a new brand name.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('jdoe', 'mgarcia', 'Child Custody', 'Closed', 'Custody case resolved in favor of the client.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('jdoe', 'lchan', 'Copyright Violation', 'Open', 'Client’s blog content was copied without permission.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('jdoe', 'mgarcia', 'Alimony', 'Pending', 'Client is negotiating alimony terms.');

-- Cases for asmith
INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('asmith', 'lchan', 'Patent Filing', 'Open', 'Client wants to file a patent for a new device.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('asmith', 'mgarcia', 'Family Mediation', 'Open', 'Client is seeking mediation for a family dispute.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('asmith', 'lchan', 'IP Licensing', 'Pending', 'Client is negotiating licensing terms for a software.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('asmith', 'mgarcia', 'Domestic Violence', 'Open', 'Client is seeking legal protection.');

INSERT INTO Cases (client, attorney, case_type, case_status, description)
VALUES ('asmith', 'lchan', 'Trademark Dispute', 'Closed', 'Trademark dispute resolved through settlement.');

-- db access user
CREATE USER 'm2prj1'@'%' IDENTIFIED BY 'easy123';
GRANT ALL PRIVILEGES ON m2prj1db.* TO 'm2prj1'@'%';
