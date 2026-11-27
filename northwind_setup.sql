-- =====================================================================
-- Northwind practice database (MySQL)
-- Contains ONLY table creation and sample data. No solution queries.
-- Tables: Categories, Suppliers, Products, Customers, Employees, Orders
-- =====================================================================

CREATE DATABASE IF NOT EXISTS northwind
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE northwind;
SET NAMES utf8mb4;

-- Drop tables (child tables first) so the script can be re-run safely
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Suppliers;
DROP TABLE IF EXISTS Categories;

-- ---------------------------------------------------------------------
-- TABLE CREATION
-- ---------------------------------------------------------------------

CREATE TABLE Categories (
    CategoryID    INT          NOT NULL PRIMARY KEY,
    CategoryName  VARCHAR(50)  NOT NULL,
    Description   VARCHAR(255)
);

CREATE TABLE Suppliers (
    SupplierID    INT          NOT NULL PRIMARY KEY,
    CompanyName   VARCHAR(80)  NOT NULL,
    ContactName   VARCHAR(60),
    ContactTitle  VARCHAR(60),
    Address       VARCHAR(100),
    City          VARCHAR(50),
    Region        VARCHAR(50),
    PostalCode    VARCHAR(20),
    Country       VARCHAR(50),
    Phone         VARCHAR(30)
);

CREATE TABLE Products (
    ProductID        INT           NOT NULL PRIMARY KEY,
    ProductName      VARCHAR(80)   NOT NULL,
    SupplierID       INT,
    CategoryID       INT,
    QuantityPerUnit  VARCHAR(50),
    UnitPrice        DECIMAL(10,2) DEFAULT 0,
    UnitsInStock     SMALLINT      DEFAULT 0,
    UnitsOnOrder     SMALLINT      DEFAULT 0,
    ReorderLevel     SMALLINT      DEFAULT 0,
    Discontinued     TINYINT(1)    NOT NULL DEFAULT 0,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- CustomerID is an INT here because the assignments compare it
-- numerically (for example "CustomerID is greater than 20").
CREATE TABLE Customers (
    CustomerID    INT          NOT NULL PRIMARY KEY,
    CompanyName   VARCHAR(80)  NOT NULL,
    ContactName   VARCHAR(60),
    ContactTitle  VARCHAR(60),
    Address       VARCHAR(100),
    City          VARCHAR(50),
    Region        VARCHAR(50),
    PostalCode    VARCHAR(20),
    Country       VARCHAR(50),
    Phone         VARCHAR(30),
    Fax           VARCHAR(30)
);

CREATE TABLE Employees (
    EmployeeID       INT          NOT NULL PRIMARY KEY,
    LastName         VARCHAR(30)  NOT NULL,
    FirstName        VARCHAR(30)  NOT NULL,
    Title            VARCHAR(60),
    TitleOfCourtesy  VARCHAR(25),
    BirthDate        DATE,
    HireDate         DATE,
    Address          VARCHAR(100),
    City             VARCHAR(50),
    Region           VARCHAR(50),
    PostalCode       VARCHAR(20),
    Country          VARCHAR(50),
    HomePhone        VARCHAR(30),
    ReportsTo        INT,
    FOREIGN KEY (ReportsTo) REFERENCES Employees(EmployeeID)
);

CREATE TABLE Orders (
    OrderID       INT           NOT NULL PRIMARY KEY,
    CustomerID    INT,
    EmployeeID    INT,
    OrderDate     DATE,
    RequiredDate  DATE,
    ShippedDate   DATE,
    Freight       DECIMAL(10,2) DEFAULT 0,
    ShipCity      VARCHAR(50),
    ShipCountry   VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- ---------------------------------------------------------------------
-- DATA INSERTION
-- ---------------------------------------------------------------------

-- Categories -----------------------------------------------------------
INSERT INTO Categories (CategoryID, CategoryName, Description) VALUES
(1, 'Beverages',      'Soft drinks, coffees, teas, beers, and ales'),
(2, 'Condiments',     'Sweet and savory sauces, relishes, spreads, and seasonings'),
(3, 'Confections',    'Desserts, candies, and sweet breads'),
(4, 'Dairy Products', 'Cheeses'),
(5, 'Grains/Cereals', 'Breads, crackers, pasta, and cereal'),
(6, 'Meat/Poultry',   'Prepared meats'),
(7, 'Produce',        'Dried fruit and bean curd'),
(8, 'Seafood',        'Seaweed and fish');

-- Suppliers ------------------------------------------------------------
INSERT INTO Suppliers (SupplierID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone) VALUES
(1,  'Exotic Liquids', 'Charlie Cooper', 'Purchasing Manager', '49 Gilbert St.', 'London', NULL, 'EC1 4SD', 'UK', '(171) 555-2222'),
(2,  'New Orleans Cajun Delights', 'Sarah Burke', 'Order Administrator', 'P.O. Box 78934', 'New Orleans', 'LA', '70117', 'USA', '(100) 555-4822'),
(3,  'Grandma Kelly''s Homestead', 'Rita Murphy', 'Sales Representative', '707 Oxford Rd.', 'Detroit', 'MI', '48104', 'USA', '(313) 555-5735'),
(4,  'Tokyo Traders', 'Ken Nakamura', 'Marketing Manager', '9 Main Street', 'Tokyo', NULL, '100', 'Japan', '(03) 3555-5011'),
(5,  'Cooperativa de Quesos ''Las Cabras''', 'Antonio Valle', 'Export Administrator', '4 Rosal Street', 'Barcelona', NULL, '33007', 'Spain', '(98) 598 76 54'),
(6,  'Mayumi''s', 'Mary Ono', 'Marketing Representative', '92 Chuo Street', 'Osaka', NULL, '545', 'Japan', '(06) 431-7877'),
(7,  'Pavlova, Ltd.', 'Ian Davis', 'Marketing Manager', '74 Rose St.', 'Melbourne', 'Victoria', '3058', 'Australia', '(03) 444-2343'),
(8,  'Specialty Biscuits, Ltd.', 'Peter Wilson', 'Sales Representative', '29 King''s Way', 'Manchester', NULL, 'M14 6SD', 'UK', '(161) 555-4448'),
(9,  'PB Knäckebröd AB', 'Lars Peters', 'Sales Agent', '13 Main Street', 'Stockholm', NULL, '345 67', 'Sweden', '031-987 65 43'),
(10, 'Refrescos Americanas LTDA', 'Carlos Diaz', 'Marketing Manager', '12 Americas Ave.', 'Rio de Janeiro', NULL, '5442', 'Brazil', '(11) 555 4640'),
(11, 'Heli Süßwaren GmbH & Co. KG', 'Paul Winter', 'Sales Manager', '5 Park Street', 'Berlin', NULL, '10785', 'Germany', '(010) 9984510'),
(12, 'Plutzer Lebensmittelgroßmärkte AG', 'Martin Bell', 'International Marketing Mgr.', '51 Garden Street', 'Frankfurt', NULL, '60439', 'Germany', '(069) 992755'),
(13, 'Nord-Ost-Fisch Handelsgesellschaft mbH', 'Sven Olsen', 'Coordinator Foreign Markets', '112 Harbor Street', 'Bremen', NULL, '27478', 'Germany', '(04721) 8713'),
(14, 'Formaggi Fortini s.r.l.', 'Leo Rossi', 'Sales Representative', '75 Dante Street', 'Venice', NULL, '48100', 'Italy', '(0544) 60323'),
(15, 'Norske Meierier', 'Bella Nilsen', 'Marketing Manager', '5 Hill Street', 'Oslo', NULL, '1320', 'Norway', '(0)2-953010'),
(16, 'Bigfoot Breweries', 'Cheryl Taylor', 'Regional Account Rep.', '3400 - 8th Avenue Suite 210', 'Bend', 'OR', '97101', 'USA', '(503) 555-9931'),
(17, 'Ma Maison', 'Jean Lauzon', 'Marketing Manager', '2960 Main Street', 'Montréal', 'Quebec', 'H1J 1C3', 'Canada', '(514) 555-9022'),
(18, 'Aux joyeux ecclésiastiques', 'Guy Noel', 'Sales Manager', '203 Main Street', 'Paris', NULL, '75004', 'France', '(1) 03.83.00.68'),
(19, 'Gai pâturage', 'Ellen Ross', 'Sales Representative', '3 Alpine Road', 'Lyon', NULL, '74000', 'France', '38.76.98.06'),
(20, 'Forêts d''érables', 'Chris Gordon', 'Accounting Manager', '148 Hunter Street', 'Toronto', 'Ontario', 'M5V 2T6', 'Canada', '(514) 555-2955');

-- Products -------------------------------------------------------------
INSERT INTO Products (ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued) VALUES
(1,  'Chai', 1, 1, '10 boxes x 20 bags', 18.00, 39, 0, 10, 0),
(2,  'Chang', 1, 1, '24 - 12 oz bottles', 19.00, 17, 40, 25, 0),
(3,  'Guaraná Fantástica', 7, 1, '12 - 355 ml cans', 4.50, 20, 0, 0, 1),
(4,  'Steeleye Stout', 16, 1, '24 - 12 oz bottles', 18.00, 20, 0, 15, 0),
(5,  'Côte de Blaye', 18, 1, '12 - 75 cl bottles', 263.50, 17, 0, 15, 0),
(6,  'Chartreuse verte', 18, 1, '750 cc per bottle', 18.00, 69, 0, 5, 0),
(7,  'Sasquatch Ale', 16, 1, '24 - 12 oz bottles', 14.00, 111, 0, 15, 0),
(8,  'Ipoh Coffee', 20, 1, '16 - 500 g tins', 46.00, 17, 10, 25, 0),
(9,  'Aniseed Syrup', 1, 2, '12 - 550 ml bottles', 10.00, 13, 70, 25, 0),
(10, 'Chef Anton''s Cajun Seasoning', 2, 2, '48 - 6 oz jars', 22.00, 53, 0, 0, 0),
(11, 'Chef Anton''s Gumbo Mix', 2, 2, '36 boxes', 21.35, 0, 0, 0, 1),
(12, 'Grandma''s Boysenberry Spread', 3, 2, '12 - 8 oz jars', 25.00, 120, 0, 25, 0),
(13, 'Northwoods Cranberry Sauce', 3, 2, '12 - 12 oz jars', 40.00, 6, 0, 0, 0),
(14, 'Louisiana Fiery Hot Pepper Sauce', 2, 2, '32 - 8 oz bottles', 21.05, 76, 0, 0, 0),
(15, 'Genen Shouyu', 6, 2, '24 - 250 ml bottles', 15.50, 39, 0, 5, 0),
(16, 'Pavlova', 7, 3, '32 - 500 g boxes', 17.45, 29, 0, 10, 0),
(17, 'Sir Rodney''s Marmalade', 8, 3, '30 gift boxes', 81.00, 40, 0, 0, 0),
(18, 'Sir Rodney''s Scones', 8, 3, '24 pkgs. x 4 pieces', 10.00, 3, 40, 5, 0),
(19, 'Teatime Chocolate Biscuits', 8, 3, '10 boxes x 12 pieces', 9.20, 25, 0, 5, 0),
(20, 'Gumbär Gummibärchen', 11, 3, '100 - 250 g bags', 31.23, 15, 0, 0, 0),
(21, 'Schoggi Schokolade', 11, 3, '100 - 100 g pieces', 43.90, 49, 0, 30, 0),
(22, 'NuNuCa Nuß-Nougat-Creme', 11, 3, '20 - 450 g glasses', 14.00, 76, 0, 30, 0),
(23, 'Queso Cabrales', 5, 4, '1 kg pkg.', 21.00, 22, 30, 30, 0),
(24, 'Queso Manchego La Pastora', 5, 4, '10 - 500 g pkgs.', 38.00, 86, 0, 0, 0),
(25, 'Gorgonzola Telino', 14, 4, '12 - 100 g pkgs', 12.50, 0, 70, 20, 0),
(26, 'Mascarpone Fabioli', 14, 4, '24 - 200 g pkgs.', 32.00, 9, 40, 25, 0),
(27, 'Geitost', 15, 4, '500 g', 2.50, 112, 0, 20, 0),
(28, 'Raclette Courdavault', 12, 4, '5 kg pkg.', 55.00, 79, 0, 0, 0),
(29, 'Camembert Pierrot', 19, 4, '15 - 300 g rounds', 34.00, 19, 0, 0, 0),
(30, 'Mozzarella di Giovanni', 14, 4, '24 - 200 g pkgs.', 34.80, 14, 0, 0, 0),
(31, 'Gustaf''s Knäckebröd', 9, 5, '24 - 500 g pkgs.', 21.00, 104, 0, 25, 0),
(32, 'Singaporean Hokkien Fried Mee', 20, 5, '32 - 1 kg pkgs.', 14.00, 26, 0, 0, 1),
(33, 'Filo Mix', 9, 5, '16 - 2 kg boxes', 7.00, 38, 0, 25, 0),
(34, 'Wimmers gute Semmelknödel', 12, 5, '20 bags x 4 pieces', 33.25, 22, 80, 30, 0),
(35, 'Alice Mutton', 7, 6, '20 - 1 kg tins', 39.00, 0, 0, 0, 1),
(36, 'Mishi Kobe Niku', 4, 6, '18 - 500 g pkgs.', 97.00, 29, 0, 0, 1),
(37, 'Pâté chinois', 18, 6, '24 boxes x 2 pies', 24.00, 115, 0, 20, 0),
(38, 'Tourtière', 19, 6, '16 pies', 7.45, 21, 0, 10, 0),
(39, 'Thüringer Rostbratwurst', 12, 6, '50 bags x 30 sausgs.', 123.79, 0, 0, 0, 1),
(40, 'Uncle Bob''s Organic Dried Pears', 3, 7, '12 - 1 lb pkgs.', 30.00, 15, 0, 10, 0),
(41, 'Tofu', 4, 7, '40 - 100 g pkgs.', 23.25, 35, 0, 0, 0),
(42, 'Manjimup Dried Apples', 7, 7, '50 - 300 g pkgs.', 53.00, 20, 0, 10, 0),
(43, 'Rössle Sauerkraut', 12, 7, '25 - 825 g cans', 45.60, 26, 0, 0, 1),
(44, 'Longlife Tofu', 4, 7, '5 kg pkg.', 10.00, 4, 20, 5, 0),
(45, 'Ikura', 4, 8, '12 - 200 ml jars', 31.00, 31, 0, 0, 0),
(46, 'Konbu', 6, 8, '2 kg box', 6.00, 24, 0, 5, 0),
(47, 'Carnarvon Tigers', 7, 8, '16 kg pkg.', 62.50, 42, 0, 0, 0),
(48, 'Inlagd Sill', 9, 8, '24 - 250 g jars', 19.00, 112, 0, 20, 0),
(49, 'Gravad lax', 9, 8, '12 - 500 g pkgs.', 26.00, 11, 50, 25, 0),
(50, 'Boston Crab Meat', 2, 8, '24 - 4 oz tins', 18.40, 123, 0, 30, 0);

-- Customers ------------------------------------------------------------
INSERT INTO Customers (CustomerID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax) VALUES
(1,  'Alfreds Futterkiste', 'Anna Miller', 'Sales Representative', '57 Obere Street', 'Berlin', NULL, '12209', 'Germany', '030-0074321', '030-0076545'),
(2,  'Ana Trujillo Emparedados y helados', 'Maria Lopez', 'Owner', '2222 Constitution Ave.', 'Mexico City', NULL, '05021', 'Mexico', '(5) 555-4729', '(5) 555-3745'),
(3,  'Antonio Moreno Taquería', 'Carlos Ruiz', 'Owner', '2312 Mataderos Street', 'Mexico City', NULL, '05023', 'Mexico', '(5) 555-3932', NULL),
(4,  'Around the Horn', 'Tom Harris', 'Sales Representative', '120 Hanover Sq.', 'London', NULL, 'WA1 1DP', 'UK', '(171) 555-7788', '(171) 555-6750'),
(5,  'Berglunds snabbköp', 'Chris Olsen', 'Order Administrator', '8 Main Street', 'Stockholm', NULL, '958 22', 'Sweden', '0921-12 34 65', '0921-12 34 67'),
(6,  'Blauer See Delikatessen', 'Hannah Moore', 'Sales Representative', '57 Forster Street', 'Hamburg', NULL, '68306', 'Germany', '0621-08460', '0621-08924'),
(7,  'Blondel père et fils', 'Fred Cole', 'Marketing Manager', '24 Kleber Place', 'Lyon', NULL, '67000', 'France', '88.60.15.31', '88.60.15.32'),
(8,  'Bólido Comidas preparadas', 'Martin Silva', 'Owner', '67 Araquil Street', 'Madrid', NULL, '28023', 'Spain', '(91) 555 22 82', '(91) 555 91 99'),
(9,  'Bon app''', 'Laura Lewis', 'Owner', '12 Butcher Street', 'Nice', NULL, '13008', 'France', '91.24.45.40', '91.24.45.41'),
(10, 'Bottom-Dollar Markets', 'Emily Brown', 'Accounting Manager', '23 Bay Blvd.', 'Vancouver', 'BC', 'T2F 8M4', 'Canada', '(604) 555-4729', '(604) 555-3745'),
(11, 'B''s Beverages', 'Victoria Ash', 'Sales Representative', '5 Circus Road', 'London', NULL, 'EC2 5NT', 'UK', '(171) 555-1212', NULL),
(12, 'Cactus Comidas para llevar', 'Peter Simpson', 'Sales Agent', '333 Cerrito Street', 'Buenos Aires', NULL, '1010', 'Argentina', '(1) 135-5555', '(1) 135-4892'),
(13, 'Centro comercial Moctezuma', 'Frank Chang', 'Marketing Manager', '9993 Granada Street', 'Mexico City', NULL, '05022', 'Mexico', '(5) 555-3392', '(5) 555-7293'),
(14, 'Chop-suey Chinese', 'Kevin Wang', 'Owner', '29 Main Street', 'Bern', NULL, '3012', 'Switzerland', '0452-076545', NULL),
(15, 'Drachenblut Delikatessen', 'Sam Otto', 'Order Administrator', '21 Walser Road', 'Cologne', NULL, '52066', 'Germany', '0241-039123', '0241-059428'),
(16, 'Eastern Connection', 'Ann Devon', 'Sales Agent', '35 King George', 'London', NULL, 'WX3 6FW', 'UK', '(171) 555-0297', '(171) 555-3373'),
(17, 'Ernst Handel', 'Ronald Mills', 'Sales Manager', '6 Church Street', 'Vienna', NULL, '8010', 'Austria', '7675-3425', '7675-3426'),
(18, 'Familia Arquibaldo', 'Aria Cruz', 'Marketing Assistant', '92 Oros Street', 'Rio de Janeiro', 'RJ', '05442-030', 'Brazil', '(11) 555-9857', NULL),
(19, 'FISSA Fabrica Inter. Salchichas S.A.', 'Diego Rojas', 'Accounting Manager', '86 Moral Street', 'Madrid', NULL, '28034', 'Spain', '(91) 555 94 44', '(91) 555 55 93'),
(20, 'Folies gourmandes', 'Martha Reed', 'Assistant Sales Agent', '184 Tournai Road', 'Nantes', NULL, '59000', 'France', '20.16.10.16', '20.16.10.17'),
(21, 'Folk och fä HB', 'Maria Larson', 'Owner', '24 Aker Street', 'Malmo', NULL, '844 67', 'Sweden', '0695-34 67 21', NULL),
(22, 'Frankenversand', 'Peter Franks', 'Marketing Manager', '43 Berlin Square', 'Munich', NULL, '80805', 'Germany', '089-0877310', '089-0877451'),
(23, 'Great Lakes Food Market', 'Howard Smith', 'Marketing Manager', '2732 Baker Blvd.', 'Eugene', 'OR', '97403', 'USA', '(503) 555-7555', NULL),
(24, 'Hungry Coyote Import Store', 'Jack Turner', 'Sales Representative', '516 Main St.', 'Salem', 'OR', '97827', 'USA', '(503) 555-6874', '(503) 555-2376'),
(25, 'Hungry Owl All-Night Grocers', 'Patricia Kelly', 'Sales Associate', '8 Johnstown Road', 'Cork', 'Co. Cork', NULL, 'Ireland', '2967 542', '2967 3333'),
(26, 'Island Trading', 'Helen Bennett', 'Marketing Manager', '10 Garden House Way', 'Manchester', 'Lancashire', 'PO31 7PJ', 'UK', '(198) 555-8888', NULL),
(27, 'Königlich Essen', 'Philip Carter', 'Sales Associate', '90 Maubel Street', 'Bonn', NULL, '14776', 'Germany', '0555-09876', NULL),
(28, 'La maison d''Asie', 'Annie Rose', 'Sales Manager', '1 Alsace Street', 'Toulouse', NULL, '31000', 'France', '61.77.61.10', '61.77.61.11'),
(29, 'Laughing Bacchus Wine Cellars', 'Lucy Tanner', 'Marketing Assistant', '1900 Oak St.', 'Vancouver', 'BC', 'V3F 2K1', 'Canada', '(604) 555-3392', '(604) 555-7293'),
(30, 'Lazy K Kountry Store', 'John Steel', 'Marketing Manager', '12 Orchestra Terrace', 'Spokane', 'WA', '99362', 'USA', '(509) 555-7969', '(509) 555-6221'),
(31, 'Lehmanns Marktstand', 'Rita Meyer', 'Owner', '7 Magazin Road', 'Frankfurt', NULL, '60528', 'Germany', '069-0245984', '069-0245874'),
(32, 'Mère Paillarde', 'Jean Fraser', 'Marketing Assistant', '43 Laurent Street', 'Montréal', 'Quebec', 'H1J 1C3', 'Canada', '(514) 555-8054', '(514) 555-8055'),
(33, 'Morgenstern Gesundkost', 'Alex Fisher', 'Marketing Assistant', '22 Heer Street', 'Dresden', NULL, '04179', 'Germany', '0342-023176', NULL),
(34, 'Old World Delicatessen', 'Ryan Phillips', 'Sales Representative', '2743 Bering St.', 'Anchorage', 'AK', '99508', 'USA', '(907) 555-7584', '(907) 555-2880'),
(35, 'Rattlesnake Canyon Grocery', 'Paula Wilson', 'Assistant Sales Representative', '2817 Milton Dr.', 'Phoenix', 'AZ', '87110', 'USA', '(505) 555-5939', '(505) 555-3620'),
(36, 'Reggiani Caseifici', 'Mario Conti', 'Sales Associate', '124 Provincial Road', 'Rome', NULL, '42100', 'Italy', '0522-556721', '0522-556722'),
(37, 'Save-a-lot Markets', 'Joe Parker', 'Sales Representative', '187 Suffolk Ln.', 'Boise', 'ID', '83720', 'USA', '(208) 555-8097', NULL),
(38, 'The Big Cheese', 'Liz Nixon', 'Marketing Manager', '89 Jefferson Way Suite 2', 'Portland', 'OR', '97201', 'USA', '(503) 555-3612', NULL),
(39, 'Magazzini Alimentari Riuniti', 'Gino Bianchi', 'Marketing Manager', '22 Moro Street', 'Milan', NULL, '24100', 'Italy', '035-640230', '035-640231'),
(40, 'White Clover Markets', 'Karl Jones', 'Owner', '305 - 14th Ave. S. Suite 3B', 'Seattle', 'WA', '98128', 'USA', '(206) 555-4112', '(206) 555-4115'),
(41, 'Paris spécialités', 'Marie Bell', 'Owner', '265 Charonne Blvd.', 'Paris', NULL, '75012', 'France', '(1) 42.34.22.66', '(1) 42.34.22.77');

-- Employees ------------------------------------------------------------
-- Inserted in three steps so the ReportsTo foreign key is always valid.
INSERT INTO Employees (EmployeeID, LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, ReportsTo) VALUES
(2, 'Fuller', 'Andrew', 'Vice President, Sales', 'Dr.', '1952-02-19', '1992-08-14', '908 W. Capital Way', 'Tacoma', 'WA', '98401', 'USA', '(206) 555-9482', NULL);

INSERT INTO Employees (EmployeeID, LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, ReportsTo) VALUES
(1,  'Davis',  'Nancy',    'Sales Representative',           'Ms.',  '1968-12-08', '1992-05-01', '507 - 20th Ave. E.',  'Seattle',  'WA', '98122',   'USA', '(206) 555-9857', 2),
(3,  'Lee',    'Janet',    'Sales Representative',           'Ms.',  '1963-08-30', '1992-04-01', '722 Moss Bay Blvd.',  'Kirkland', 'WA', '98033',   'USA', '(206) 555-3412', 2),
(4,  'Peters', 'Margaret', 'Sales Representative',           'Mrs.', '1958-09-19', '1993-05-03', '4110 Old Road',       'Redmond',  'WA', '98052',   'USA', '(206) 555-8122', 2),
(5,  'Brown',  'Steven',   'Sales Manager',                  'Mr.',  '1955-03-04', '1993-10-17', '14 Garrett Hill',     'London',   NULL, 'SW1 8JR', 'UK',  '(71) 555-4848',  2),
(8,  'Clark',  'Laura',    'Inside Sales Coordinator',       'Ms.',  '1958-01-09', '1994-03-05', '4726 - 11th Ave. N.E.','Seattle', 'WA', '98105',   'USA', '(206) 555-1189', 2),
(10, 'Ross',   'Emma',     'Assistant Sales Representative', 'Ms.',  '1990-04-12', '1995-02-20', '55 Pine St.',         'Tacoma',   'WA', '98402',   'USA', '(206) 555-7001', 2);

INSERT INTO Employees (EmployeeID, LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, ReportsTo) VALUES
(6,  'Young',  'Michael',  'Sales Representative',           'Mr.',  '1963-07-02', '1993-10-17', '3 Miner Road',        'London',   NULL, 'EC2 7JR', 'UK',  '(71) 555-7773',  5),
(7,  'King',   'Robert',   'Sales Representative',           'Mr.',  '1960-05-29', '1994-01-02', '9 Winchester Way',    'London',   NULL, 'RG1 9SP', 'UK',  '(71) 555-5598',  5),
(9,  'Walker', 'Anne',     'Sales Representative',           'Ms.',  '1966-01-27', '1994-11-15', '7 Hill Road',         'London',   NULL, 'WG2 7LT', 'UK',  '(71) 555-4444',  5);

-- Orders ---------------------------------------------------------------
-- Some orders have a NULL ShippedDate (not yet shipped).
-- Customers 14, 25 and 29 have no orders.
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, RequiredDate, ShippedDate, Freight, ShipCity, ShipCountry) VALUES
(10248, 1,  5, '1996-07-04', '1996-08-01', '1996-07-16', 32.38,  'Berlin',         'Germany'),
(10249, 2,  6, '1996-07-05', '1996-08-16', '1996-07-10', 11.61,  'Mexico City',    'Mexico'),
(10250, 3,  4, '1996-07-08', '1996-08-05', '1996-07-12', 65.83,  'Mexico City',    'Mexico'),
(10251, 4,  3, '1996-07-08', '1996-08-05', '1996-07-15', 41.34,  'London',         'UK'),
(10252, 5,  4, '1996-07-09', '1996-08-06', '1996-07-11', 51.30,  'Stockholm',      'Sweden'),
(10253, 6,  3, '1996-07-10', '1996-07-24', '1996-07-16', 58.17,  'Hamburg',        'Germany'),
(10254, 7,  5, '1996-07-11', '1996-08-08', '1996-07-23', 22.98,  'Lyon',           'France'),
(10255, 8,  9, '1996-07-12', '1996-08-09', '1996-07-15', 148.33, 'Madrid',         'Spain'),
(10256, 9,  3, '1996-07-15', '1996-08-12', '1996-07-17', 13.97,  'Nice',           'France'),
(10257, 10, 4, '1996-07-16', '1996-08-13', '1996-07-22', 81.91,  'Vancouver',      'Canada'),
(10258, 11, 1, '1996-07-17', '1996-08-14', '1996-07-23', 140.51, 'London',         'UK'),
(10259, 12, 4, '1996-07-18', '1996-08-15', NULL,         3.25,   'Buenos Aires',   'Argentina'),
(10260, 13, 4, '1996-07-19', '1996-08-16', '1996-07-29', 55.09,  'Mexico City',    'Mexico'),
(10261, 15, 4, '1996-07-19', '1996-08-16', '1996-07-30', 3.05,   'Cologne',        'Germany'),
(10262, 16, 8, '1996-07-22', '1996-08-19', '1996-07-25', 48.29,  'London',         'UK'),
(10263, 17, 9, '1996-07-23', '1996-08-20', '1996-07-31', 146.06, 'Vienna',         'Austria'),
(10264, 18, 6, '1996-07-24', '1996-08-21', '1996-08-23', 3.67,   'Rio de Janeiro', 'Brazil'),
(10265, 19, 2, '1996-07-25', '1996-08-22', '1996-08-12', 55.28,  'Madrid',         'Spain'),
(10266, 20, 3, '1996-07-26', '1996-09-06', '1996-07-31', 25.73,  'Nantes',         'France'),
(10267, 21, 4, '1996-07-29', '1996-08-26', '1996-08-06', 208.58, 'Malmo',          'Sweden'),
(10268, 22, 8, '1996-07-30', '1996-08-27', '1996-08-02', 66.29,  'Munich',         'Germany'),
(10269, 23, 5, '1996-07-31', '1996-08-14', '1996-08-09', 4.56,   'Eugene',         'USA'),
(10270, 24, 1, '1996-08-01', '1996-08-29', '1996-08-02', 136.54, 'Salem',          'USA'),
(10271, 26, 6, '1996-08-01', '1996-08-29', '1996-08-30', 4.54,   'Manchester',     'UK'),
(10272, 27, 6, '1996-08-02', '1996-08-30', '1996-08-06', 98.03,  'Bonn',           'Germany'),
(10273, 28, 3, '1996-08-05', '1996-09-02', '1996-08-12', 76.07,  'Toulouse',       'France'),
(10274, 30, 6, '1996-08-06', '1996-09-03', '1996-08-16', 6.01,   'Spokane',        'USA'),
(10275, 31, 1, '1996-08-07', '1996-09-04', '1996-08-09', 26.93,  'Frankfurt',      'Germany'),
(10276, 32, 8, '1996-08-08', '1996-08-22', '1996-08-14', 13.84,  'Montréal',       'Canada'),
(10277, 33, 2, '1996-08-09', '1996-09-06', '1996-08-13', 125.77, 'Dresden',        'Germany'),
(10278, 34, 8, '1996-08-12', '1996-09-09', '1996-08-16', 92.69,  'Anchorage',      'USA'),
(10279, 35, 8, '1996-08-13', '1996-09-10', '1996-08-16', 25.83,  'Phoenix',        'USA'),
(10280, 36, 2, '1996-08-14', '1996-09-11', '1996-09-12', 8.98,   'Rome',           'Italy'),
(10281, 37, 4, '1996-08-14', '1996-08-28', '1996-08-21', 2.94,   'Boise',          'USA'),
(10282, 38, 4, '1996-08-15', '1996-09-12', '1996-08-21', 12.69,  'Portland',       'USA'),
(10283, 39, 3, '1996-08-16', '1996-09-13', '1996-08-23', 84.81,  'Milan',          'Italy'),
(10284, 40, 4, '1996-08-19', '1996-09-16', '1996-08-27', 76.56,  'Seattle',        'USA'),
(10285, 41, 1, '1996-08-20', '1996-09-17', '1996-08-26', 76.83,  'Paris',          'France'),
(10286, 1,  8, '1996-08-21', '1996-09-18', '1996-08-30', 229.24, 'Berlin',         'Germany'),
(10287, 1,  8, '1996-08-22', '1996-09-19', '1996-08-28', 12.76,  'Berlin',         'Germany'),
(10288, 2,  4, '1996-08-23', '1996-09-20', '1996-09-03', 7.45,   'Mexico City',    'Mexico'),
(10289, 4,  7, '1996-08-26', '1996-09-23', '1996-08-28', 22.77,  'London',         'UK'),
(10290, 5,  8, '1996-08-27', '1996-09-24', '1996-09-03', 79.70,  'Stockholm',      'Sweden'),
(10291, 7,  6, '1996-08-27', '1996-09-24', '1996-09-04', 6.40,   'Lyon',           'France'),
(10292, 23, 1, '1996-08-28', '1996-09-25', '1996-09-02', 1.35,   'Eugene',         'USA'),
(10293, 23, 1, '1996-08-29', '1996-09-26', '1996-09-11', 21.18,  'Eugene',         'USA'),
(10294, 35, 4, '1996-08-30', '1996-09-27', '1996-09-05', 147.26, 'Phoenix',        'USA'),
(10295, 37, 2, '1996-09-02', '1996-09-30', NULL,         1.15,   'Boise',          'USA'),
(10296, 22, 6, '1996-09-03', '1996-10-01', NULL,         0.12,   'Munich',         'Germany'),
(10297, 28, 5, '1996-09-04', '1996-10-16', NULL,         5.74,   'Toulouse',       'France'),
(10298, 40, 6, '1996-09-05', '1996-10-03', NULL,         168.22, 'Seattle',        'USA'),
(10299, 9,  4, '1996-09-06', '1996-10-04', NULL,         29.76,  'Nice',           'France'),
(10300, 24, 2, '1996-09-09', '1996-10-07', '1996-09-18', 17.68,  'Salem',          'USA');

-- ---------------------------------------------------------------------
-- End of setup script
-- ---------------------------------------------------------------------
