create table SmartPhoneStore;

use SmartPhoneStore;


create table Product (
    ProductID int primary key auto_increment,
    ProductName varchar(100) not null,
    ProductType varchar(100) not null,
    UnitPrice decimal(10,2) not null,
    StockQuantity int not null
);


create table Customer (
    CustomerID int primary key auto_increment,
    FullName varchar(100) not null,
    Email varchar(100) not null unique,
    PhoneNumber varchar(15) not null,
    MembershipLevel enum('Gold', 'Silver', 'Bronze') not null
);
create table Orders (
    OrderID int primary key auto_increment,
    OrderDate date not null,
    TotalAmount decimal(12,2) not null
);

create table Order_Detail (
    OrderID int not null,
    ProductID int not null,
    QuantityPurchased int not null,
    ActualSalePrice decimal(10,2) not null,
    primary key (OrderID, ProductID),
    foreign key (OrderID) references Orders(OrderID),
    foreign key (ProductID) references Product(ProductID)
);


alter table Product
add WarrantyPeriod int;


alter table Customer
change MembershipLevel MemberLevel enum('Gold', 'Silver', 'Bronze') not null;


drop table Order_Detail;
drop table Orders;

INSERT INTO Product (ProductName, ProductType, UnitPrice, StockQuantity, WarrantyPeriod)
VALUES
('iPhone 15', 'SmartPhone', 25000000, 10, 12),
('Samsung Galaxy S24', 'SmartPhone', 22000000, 8, 12),
('AirPods Pro', 'Accessories', 5500000, 20, 6),
('Ốp lưng iPhone', 'Accessories', 300000, 50, 3),
('Sạc nhanh 20W', 'Accessories', 500000, 30, 6);


INSERT INTO Customer (FullName, Email, PhoneNumber, MemberLevel)
VALUES
('Nguyen Van A', 'a@gmail.com', '0901111111', 'Gold'),
('Tran Thi B', 'b@gmail.com', '0902222222', 'Silver'),
('Le Van C', 'c@gmail.com', '0903333333', 'Bronze'),
('Pham Thi D', 'd@gmail.com', '0904444444', 'Gold'),
('Hoang Van E', 'e@gmail.com', '0905555555', 'Silver');

INSERT INTO Orders (OrderDate, TotalAmount)
VALUES
('2026-05-01', 25000000),
('2026-05-02', 5500000),
('2026-05-03', 800000),
('2026-05-04', 0),
('2026-05-05', 22500000);


INSERT INTO Order_Detail (OrderID, ProductID, QuantityPurchased, ActualSalePrice)
VALUES
(1, 1, 1, 25000000),
(2, 3, 1, 5500000),
(3, 4, 1, 300000),
(3, 5, 1, 500000),
(5, 2, 1, 22000000);

UPDATE Product
SET UnitPrice = UnitPrice * 0.9
WHERE ProductType = 'Accessories';


DELETE FROM Orders
WHERE TotalAmount = 0;