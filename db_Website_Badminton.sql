-- SQL Script to Create Database and Tables for VNB Sports

-- Create Database
CREATE DATABASE WebSite_Badminton;
GO

USE WebSite_Badminton;
GO

-- Category Table
CREATE TABLE Category (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(150) NULL,
    Description NVARCHAR(500) NULL,
    Position INT NULL,
    SeoTitle NVARCHAR(250) NULL,
    SeoDescription NVARCHAR(550) NULL,
    SeoKeywords NVARCHAR(250) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifierBy NVARCHAR(150) NULL
);

-- Adv Table
CREATE TABLE Adv (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,
    Description NVARCHAR(500) NULL,
    Image NVARCHAR(500) NULL,
    Type INT NULL,
    Link NVARCHAR(500) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifierBy NVARCHAR(150) NULL
);

-- Contact Table
CREATE TABLE Contact (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(150) NULL,
    Website NVARCHAR(150) NULL,
    Email NVARCHAR(150) NULL,
    Message NVARCHAR(4000) NULL,
    IsRead BIT DEFAULT 0,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifierBy NVARCHAR(150) NULL
);

-- ProductCategory Table
CREATE TABLE ProductCategory (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(150) NULL,
    Description NVARCHAR(500) NULL,
    Icon NVARCHAR(500) NULL,
    CreatedDate DATETIME NOT NULL DEFAULT GETDATE(),
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NOT NULL DEFAULT GETDATE(),
    ModifierBy NVARCHAR(150) NULL
);

-- Brand Table
CREATE TABLE Brand (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(150) NOT NULL
);

-- Product Table
CREATE TABLE Product (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,
    ProductCategoryID INT,
    Description NVARCHAR(4000) NULL,
    Detail NVARCHAR(MAX) NULL,
    Image NVARCHAR(500) NULL,
    Price DECIMAL(18, 2) NULL,
    PriceSale DECIMAL(18, 2) NULL,
    Quantity INT NULL,
    BrandID INT,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifierBy NVARCHAR(150) NULL,
    CONSTRAINT FK_Product_Category FOREIGN KEY (ProductCategoryID) REFERENCES ProductCategory(Id),
    CONSTRAINT FK_Product_Brand FOREIGN KEY (BrandID) REFERENCES Brand(Id)
);

-- ProductOptions Table
CREATE TABLE ProductOptions (
    OptionID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ProductID INT NOT NULL,
    OptionType NVARCHAR(50) NULL,
    OptionValue NVARCHAR(50) NULL,
    CONSTRAINT FK_ProductOptions_Product FOREIGN KEY (ProductID) REFERENCES Product(Id)
);

-- Post Table
CREATE TABLE Post (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,
    CategoryId INT NULL,
    Description NVARCHAR(4000) NULL,
    Detail NVARCHAR(MAX) NULL,
    Image NVARCHAR(500) NULL,
    SeoTitle NVARCHAR(250) NULL,
    SeoDescription NVARCHAR(550) NULL,
    SeoKeywords NVARCHAR(250) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    CONSTRAINT FK_Post_Category FOREIGN KEY (CategoryId) REFERENCES Category(Id)
);

-- [Order] Table
CREATE TABLE [Order] (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Code NVARCHAR(50) NULL,
    CustomerName NVARCHAR(150) NULL,
    Phone NVARCHAR(15) NULL,
    Address NVARCHAR(500) NULL,
    TotalAmount DECIMAL(18, 0) NULL,
    Quantity INT NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifierBy NVARCHAR(150) NULL
);

-- OrderDetail Table
CREATE TABLE OrderDetail (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Price DECIMAL(18, 0) NOT NULL,
    Quantity INT NOT NULL,
    CONSTRAINT FK_OrderDetail_Order FOREIGN KEY (OrderId) REFERENCES [Order](Id),
    CONSTRAINT FK_OrderDetail_Product FOREIGN KEY (ProductId) REFERENCES Product(Id)
);

-- Subscribe Table
CREATE TABLE Subscribe (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Email NVARCHAR(150) NOT NULL,
    CreatedDate DATETIME NULL DEFAULT GETDATE()
);

-- SystemSetting Table
CREATE TABLE SystemSetting (
    SettingKey NVARCHAR(50) NOT NULL PRIMARY KEY,
    SettingValue NVARCHAR(MAX) NULL,
    SettingDescription NVARCHAR(250) NULL
);

-- Contact Table
CREATE TABLE Contact (
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL,
    Message NVARCHAR(4000) NULL,
    IsRead BIT DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE()
);

