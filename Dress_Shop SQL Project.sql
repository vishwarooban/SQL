create database dress_shop;
use dress_shop;
                                               -- customers   section
                                           
create table customers( customer_id int auto_increment primary key ,
                        first_name varchar(100) not null , 
                        last_name varchar(100) not null  ,
                        email varchar (100) not null , phone_number bigint ,
                        address text);

insert into customers (first_name, last_name, email, phone_number, address) values
             ("Rorono", "zoro", "roronozoro@email.com", 1234567890, "03 sword road,salem"),
			 ('Vinsmoke', 'sanji', 'vinsmokesanji@email.com',2345678901, '04 blackfoot road, chennai'),
             ('Chris', 'Hemsworth', 'hemsworth@email.com', 3334445555, '12 gandhi road, madurai'),
			 ('Keisuke', 'Baji', 'keisukebaji@email.com',1115558888, '09 west road, salem'),
             ('James', 'smith', 'jamesmith@email.com', 2221235678, '414 church street,goa'),
             ('Yoichi', 'Isagi', 'yoichiisagi@email.com',9996663333, '90 bluelock road, UK'),
             ('Meguru', 'Bachira', 'megurubachira@email.com',2346783465, '08 demon road, tokyo'),
			 ('Itosi', 'Rin', 'itosirin@email.com', 9234567890, '88 cross road, londan'),
             ('Anil', 'kumar', 'anilkumar@email.com', 9629299581, 'new street, kerala'),
             ('James', 'Bond', 'james123@email.com', 1739567590, 'angel road, UK');

                      
				
                     
                                               -- products section 
	
    create table products(Product_id int primary key  auto_increment, DressName varchar (250) not null,
						Category varchar(100), Size varchar(10),Color varchar(50),Price decimal(10,2) not null,
                        Stockquantity int not null );
                          
	insert into products  values  (101, 'Formal Shirt', 'Shirts','L','White',1100.00,50),
                                  (102, 'Slim Fit Jeans', 'Pants','32','Blue',800.00,25),
                                  (103, 'Gaphic T-shirt', 'T-shirts','M','Black',400.00,100),
                                  (104, 'Leather Jacket', 'Jackets','XL','Black',5000.00,20),
                                  (105, 'Wool Suit', 'Suits','42','Charcoal',8999.00,17),
                                  (106, 'Polo T-shirt', 'T-shirts','L','Brown',650.00,60),
                                  (107, 'Cargo Pants', 'Pants','34','Olive Green',1500.00,40),
                                  (108, 'Striped Formal Shirts', 'Shirt','M','Light Blue',1100.00,45),
                                  (109, 'Denim Jacket', 'Jackets','L','Denim Blue',2800.00,30),
                                  (110, 'Linen Suit', 'Suits','44','Beige',9500.00,10);
                     
			
                                                    
										-- orders section
                                                    
                      
   create table  orders( order_id int primary key  ,product_id int not null,customer_id int not null , order_date date not null,
                       quantity int,  total_amount decimal(10,2) not null, 
                       foreign key (customer_id) references customers(customer_id),  
                       foreign key (product_id) references products(product_id));
					
    insert into orders values(1,102, 8, '2025-10-03',  2 , 1600.00),
                             (2,105, 3, '2025-10-07',  1 , 8999.00), 
							 (3,107,10, '2025-09-13',  1 , 1500.00),
                             (4,109, 9, '2025-09-08',  2 , 5600.00),
                             (5,101, 5, '2025-08-05',  1 , 1100.00), 
                             (6,104, 1, '2025-10-25',  1 , 5000.00), 
                             (7,110, 2, '2025-07-20',  1 , 9500.00), 
                             (8,103, 4, '2025-09-03',  2 ,  800.00), 
                             (9,106, 7, '2025-08-03',  1 ,  650.00), 
                             (10,108,6, '2025-09-05',  1 , 1100.00);
                             
			
                
                
                                     -- payment section

create table payments( payment_id int primary key , customer_id int  , order_id int ,payment_date date, 
                      payment_method varchar(20)  , Amount_paid decimal (10,2),
                      foreign key (customer_id) references customers (customer_id),
					  foreign key (order_id) references orders (order_id));
                      
 insert into payments  values  
					( 1101 ,1,1, '2025-10-25' ,  'Debit  Card' , 5000),
                    ( 1102 ,2,2, '2025-07-20' ,  'Credit Card' , 9500), 
                    ( 1103 ,3,3, '2025-10-07' ,  'Credit Card' , 8999), 
                    ( 1104 ,4,4, '2025-09-03' ,  'UPI'         ,  800), 
                    ( 1105 ,5,5, '2025-08-05' ,  'Debit  Card' , 1100),                 
                    ( 1106 ,6,6, '2025-09-05' ,  'UPI'         , 1100), 
                    ( 1107 ,7,7, '2025-08-03' ,  'UPI'         ,  600),																																
                    ( 1108 ,8,8, '2025-10-03' ,  'Debit Card'  , 1600),
                    ( 1109 ,9,9, '2025-09-08' ,  'Credit Card' , 5600), 
                    ( 1110 ,10,10,'2025-09-13',  'UPI'         , 1500);
                    
                    
                    
                    
                    
                    
                    
                    select*from customers;
                    
                    select*from products;
                    
					select*from orders;
                    
                    select*from payments;
                    
                                                  
	select first_name , last_name,  address from customers;
	show  tables;
	describe customers;  describe products;    describe orders;
    alter table customers  rename  column email TO Email;
    drop table payments;
    truncate table payments;
    alter table customers add column city varchar(30);
                
                                                       
    select DressName , price from products order by price desc;
	select DressName , price from products order by price ;
    SELECT  category , AVG(price) as avg_price from products group by category;
    select customer_id , sum(total_amount) as total_spent from orders group by customer_id having sum(total_amount) > 3000;
    select c.first_name , c.last_name , o.order_date , o.total_amount from customers c join orders o  on c.customer_id =o.customer_id;
    select * from products where price between 2500 and 6000;
    select * from products where DressName like 'S%';
    select distinct payment_method from payments;
    select * from products order by product_id desc limit 6;
    select * from customers where customer_id not in (1,3,5,7);
    
    set sql_safe_updates=0;
    update products set Dressname="leatherjacket" where product_id=103;  
    update products set Dressname="Gaphic T-shirt" where product_id=103;
    begin;
    delete from payments where payment_id=1103;
    rollback;
    begin;
    alter table customers drop column city;
    commit;
											--  ARITHEMETIC operators 
                                                           
    select product_id , DressName, price +100 as new_price from products;
    select product_id , DressName, price -100 as original_price from products;
    select product_id , DressName , Price , Stockquantity , Price* Stockquantity as total_stock_value from products;
    select order_id , total_amount , Quantity , total_amount / Quantity as avg_price_per_unit from orders;
    select DressName , price from products where price % 500 =0;
    
                              --  ADDING GST
    select order_id ,  total_amount , total_amount * 0.18 as GST , total_amount + (total_amount * 0.18) as grand_total from orders;
    
										--  COMPARISON operators
                                                     
	select * from payments where payment_method='UPI';
    select * from products where size<>'M';
    select * from orders where total_amount > 5000;
    select * from orders where total_amount < 5000;
    select * from products where price >=2000;
    select * from products where price <=3000;
    
											-- BITWISE operators
                                                    
    select customer_id , first_name , last_name , (customer_id & 5) as result from customers where (customer_id & 5) =1;
    select product_id , DressName ,  StockQuantity , (product_id | StockQuantity) as temp from products;
    
											-- MATH FUNCTION 
                                            
    select COUNT(order_id) as total_orders from orders;
    select SUM(total_amount) as total_sales from orders;
    select AVG(price) as Average_price from products;
    select MAX(price) as Highest_price from products;
	select MIN(price) as Lowest_price from products;
    
    
												--  STRING FUNCTION
                                          
    select UPPER(last_name) as Uppercase_Name from customers;
    select LOWER(DressName) as Lower_Name from products;
    select char_length(email) as char_count from  customers;
    select CONCAT(first_name,last_name) as Full_Name from customers;
    select REVERSE(address) as Reversed_Name from customers;
    select LEFT( DressName,4) AS Last3Letters FROM PRODUCTS;
    select RIGHT( DressName,4) AS First3Letters from PRODUCTS;
    
    
												-- DATE FUNCTION 
                                              
    select order_id  YEAR,(order_date) AS ORDER_YEAR, MONTHNAME(order_date) as ORDER_MONTH from orders;
    select * from orders where month(order_date)=10;
    select payment_id , payment_date ,DATE_ADD(payment_date, INTERVAL 5 DAY) as Delay_Payment_Date from payments;
    
													-- JOINS
                                             
                                             -- INNER JOIN 
    select c.customer_id , c.first_name , c.last_name , o.order_id , o.total_amount from customers c 
               INNER JOIN orders o On c.customer_id=o.customer_id;
               
               
                                              -- RIGHT JOIN
	 select c.customer_id , c.address,o.order_id , o.order_date  from customers c 
               RIGHT JOIN orders o On c.customer_id=o.customer_id;
               
               
	                                        -- LEFT JOIN   
     select c.customer_id , p.payment_method ,p.amount_paid from customers c 
               LEFT JOIN payments p On c.customer_id=p.customer_id;
               
               
                                             -- multiple tables using left join and order ny 
    select c.first_name,p.DressName, py.payment_method,p.price, o.order_date from customers c 
          LEFT JOIN orders o on c.customer_id=o.customer_id
          LEFT JOIN products p on o.product_id=p.product_id
          LEFT JOIN payments py on o.order_id=py.order_id
          ORDER BY c.customer_id,p.DressName ;
          
          
                                           
														-- FULL JOIN 
     select  concat (c.first_name, c.last_name) as Customer_Name,c.phone_number,
                    o.order_id ,o.total_amount from customers c
	  LEFT JOIN orders o on c.customer_id=o.customer_id
	  UNION
	 select  concat (c.first_name, c.last_name) as Customer_Name,c.phone_number,
                     o.order_id ,o.total_amount from customers c
	  RIGHT JOIN orders o on c.customer_id=o.customer_id;
          
          
          
                                                        -- CROSS JOIN 
	 select concat(c.first_name,c.last_name) as Customer_Name , p.DressName from customers c
		CROSS JOIN products p;
        
        
                                                        -- SELF JOIN 
	  select c.first_name AS Refferd_By1 ,
             r.first_name AS Referred_By2
	   from customers as c
       JOIN customers as r 
       on c.customer_id=r.customer_id;
                                     
                                     
                                                         -- UNON 
	 
		 select product_id from products
		 union
		 select order_id from orders;
                                                       --  UNION ALL
                                                       
                                                       
         select * from customers
         UNION ALL
         select * from payments;