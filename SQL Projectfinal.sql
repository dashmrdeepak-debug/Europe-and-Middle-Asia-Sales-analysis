create database capstone1;
use capstone1;
select * from `sale order`;
rename table `2017 budget` to budget;
rename table `sale order` to sale_order;
alter table product change `Index` product_id int primary key;
alter table product change `Product Name` product_name varchar(20);
alter table budget add column budget_id int auto_increment primary key;
select * from product;
select * from budget;
delete from budget where `Product Name`="Product Name";
alter table budget drop column budget_id;
alter table budget add column budget_id int auto_increment primary key;
alter table budget change `2017 Budgets` budget_amount varchar(50);
alter table budget change `Product Name` product_name varchar(20);
alter table sale_order change `OrderNumber` ordernumber varchar(20);
update sale_order set OrderDate=str_to_date(OrderDate,'%d-%m-%Y');
alter table sale_order change `OrderDate` orderdate date;

alter table sale_order change `Customer Name Index` customer_index varchar(20);
alter table sale_order change `Currency code` currency_code varchar(20);
alter table sale_order change `Warehouse Code` warehouse_code varchar(20);
alter table sale_order change `Delivery Region Index` region_index int;
alter table sale_order change `Product Description Index` product_index int;
alter table sale_order change `Order Quantity` order_quantity int;
alter table sale_order change `Unit Price` unit_price varchar(50);
alter table sale_order change `Line Total` line_total varchar(50);
alter table sale_order change `Total Unit Cost` unit_cost varchar(50);
select * from sale_order;
alter table sale_order add column order_id int auto_increment primary key;
alter table customer change `Customer Index` customer_index int;
alter table customer change `Customer Names` customer_name varchar(20);

alter table product add column id int auto_increment primary key;
select * from customer;
select * from sale_order;
alter table sale_order modify customer_index int;
update budget set budget_amount=replace(budget_amount,',','');
select * from budget;
alter table budget modify budget_amount decimal(30,2);
select * from budget;

update sale_order set unit_price=replace(unit_price,',','');
select * from sale_order;
alter table sale_order modify unit_price decimal(30,2);
select * from sale_order;

update sale_order set line_total=replace(line_total,',','');
alter table sale_order modify line_total decimal(30,2);
select * from sale_order;

update sale_order set unit_cost=replace(unit_cost,',','');
alter table sale_order modify unit_cost decimal(30,2);
select * from sale_order;