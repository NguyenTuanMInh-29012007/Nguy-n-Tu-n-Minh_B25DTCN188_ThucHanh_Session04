create database ShopManager;
use ShopManager;

create table CATEGORIES(
	Category_ID int primary key auto_increment,
    Category_Name varchar(50) not null
);


create table PRODUCTS(
	Product_ID int primary key auto_increment,
    Product_Name varchar(50) not null,
    Price DECIMAL(18,0) not null check(Price > 0),
    Stock int check(stock > 0),
    Category_ID int,
    foreign key (Category_ID) references CATEGORIES(Category_ID)
);


INSERT INTO CATEGORIES
VALUES
(1, 'Điện tử'),
(2, 'Thời trang');

select * from CATEGORIES;

INSERT INTO PRODUCTS
VALUES
(1, 'iPhone 15', 25000000, 10 , 1),
(2, 'Samsung S23', 20000000, 5 , 1),
(3, 'Áo sơ mi nam', 500000, 50 , 2),
(4, 'Giày thể thao', 1200000, 20 , 2);

drop table PRODUCTS;

-- Cập nhật
UPDATE PRODUCTS
SET Price = 26000000
WHERE Product_Name = 'iPhone 15';

UPDATE PRODUCTS 
SET Stock = Stock + 10;

-- Xóa 
DELETE FROM PRODUCTS
WHERE Product_ID = 4;

DELETE FROM PRODUCTS
WHERE Price < 1000000;


-- Select 
select * from PRODUCTS;

Select * from PRODUCTS
WHERE Stock > 15;

SELECT * FROM PRODUCTS
WHERE price > 1000000 and price < 25000000;

SELECT * FROM PRODUCTS
WHERE Product_Name <> 'iPhone 15' and stock > 0;

SELECT * FROM PRODUCTS
WHERE Category_ID = 1 and price > 500000;