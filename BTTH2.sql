CREATE TABLE Persons (
    -- k để trông
    personId INT NOT NULL,
    
    -- k để trống
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    
    -- k trùng mail
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255),
	
    -- thiết lập khóa chính
    PRIMARY KEY (personId)
);

CREATE TABLE hobbies (
    id INT PRIMARY KEY,
	
    -- check độ dài 
    name VARCHAR(100) CHECK (LENGTH(name) > 4),
    
    personId INT,
    
    -- THIET LAP KHOA NGOAI 
    CONSTRAINT FK_PersonHobby 
    FOREIGN KEY (personId) REFERENCES Persons(personId)
);

-- bổ sung cột sdt
ALTER TABLE Persons 
ADD COLUMN phone VARCHAR(15);

-- xóa cột city
ALTER TABLE Persons 
DROP COLUMN city;