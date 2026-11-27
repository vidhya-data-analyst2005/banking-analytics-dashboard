use banking_db;

show tables;

select database();


create table branches(
     branch_id int primary key,
     branch_name varchar(100),
     city varchar (50));

drop table branches;
select * from branches;
select count(*) from branches;




create table customers(
     customer_id int primary key,
     customer_name varchar(50),
     age int,
     gender varchar(10),
     city varchar(50));

drop table customers;
select * from customers;
select count(*) from customers;





create table accounts(
     account_id int primary key,
     customer_id int,
     branch_id int,
     account_type varchar(20),
     balance decimal(12,2),
     opening_date date);

drop table accounts;
describe accounts;
select * from accounts;
select count(*) from accounts;

alter table accounts 
add foreign key (customer_id) references 
     customers(customer_id);

alter table accounts
add foreign key (branch_id) references 
     branches(branch_id);





create table transactions (
     transaction_id int primary key,
     account_id int,
     transaction_date date,
     transaction_type varchar(30),
     amount decimal(15,2));

drop table transactions;
select * from transactions;

select count(*) from transactions;

alter table transactions 
add foreign key (account_id) references 
     accounts (account_id);
      


create table loans(
     loan_id int primary key,
     customer_id int,
     loan_type varchar(30),
     loan_amount decimal(15,2),
     loan_status varchar(20),
     loan_date date);

drop table loans;
select * from loans;

select count(*) from loans;

alter table loans 
add foreign key (customer_id) references 
     customers(customer_id);


-- select/where:

-- find all customers who are from chennai.

select customer_name 
from customers 
where city='chennai';

-- find customers whose age is greater than 40.

select customer_name, age
from customers 
where age >40;

-- find all customers who are from either chennai or salem.

select customer_name,city 
from customers 
where city='chennai' or 'salem';

-- find female customers whose age is greater than 30.

select customer_name, age, gender
from customers 
where gender ='female' and age>30;

-- find customers who are from chennai, madurai, or salem.

select customer_name, city
from customers 
where city in ('chennai', 'madurai', 'salem');

-- find all customers who are not from chennai, madurai, or salem.

select customer_name, city
from customers 
where city not in ('chennai', 'madurai', 'salem');


-- like/not like:

-- find all customers whose name starts with the letter A.

select customer_name
from customers 
where customer_name like 'a%';

-- find all customers whose name ends with the letter A.

select customer_name
from customers 
where customer_name like '%a';

-- find customers whose name contains an.

select customer_name
from customers 
where customer_name like '%an%';

-- find all customers whose name has exactly 8 characters.

select customer_name
from customers 
where customer_name like '________';

-- find customers whose name does not start with a.

select customer_name
from customers 
where customer_name not like 'a%';


-- order by:

-- display customers ordered by age from youngest to oldest.

select customer_name, age
from customers 
order by age asc;

-- display accounts ordered by balance from highest to lowest.

select balance 
from accounts 
order by balance desc;


-- limit:

-- Find the top 5 customers based on age.

select age 
from customers 
order by age desc
limit 5;

-- Find the top 10 accounts with the highest balance.

select balance
from accounts 
order by balance desc
limit 10;


-- Find the 5 accounts with the lowest balance.

select balance
from accounts 
order by balance asc
limit 5;


-- Aggregate Functions

-- Find the total number of customers.

select count(*) as total_customer
from customers;

-- Find the average age of customers.

select avg(age) as average_age
from customers;

-- Find the maximum account balance.

select max(balance) as account_balance
from accounts;

-- Find the minimum account balance.

select min(balance) as account_balance
from accounts;

-- Find the total balance of all accounts.

select sum(balance) as total_balance
from accounts;

-- Find the total transaction amount.

select sum(amount) 
from transactions;

-- Find the average transaction amount.

select avg(amount)
from transactions;

-- Find the highest loan amount.

select max(loan_amount)
from loans;


-- 🔹 GROUP BY

-- Find the number of customers in each city.

select city,count(*) 
from customers 
group by city;

-- Find the number of customers by gender.

select gender, count(*)
from customers 
group by gender;

-- Find the number of accounts for each account type.

select account_type, count(*)
from accounts 
group by account_type;

-- Find the total balance for each account type.

select account_type, sum(balance)
from accounts 
group by account_type;

-- Find the average balance for each account type.

select account_type, avg(balance)
from accounts 
group by account_type;

-- Find the number of transactions for each transaction type.

select transaction_type, count(*)
from transactions
group by transaction_type;

-- Find the total transaction amount for each transaction type.

select transaction_type, sum(amount)
from transactions
group by transaction_type;

-- Find the number of loans for each loan type.

select loan_type, count(*)
from loans 
group by loan_type;

-- Find the total loan amount for each loan type.

select loan_type, sum(loan_amount)
from loans 
group by loan_type;

-- Find the number of loans for each loan status.

select loan_status, count(*)
from loans
group by loan_status;

-- 🔹 HAVING

-- Find cities having more than 5 customers.

select city, count(customer_id) 
from customers 
group by city 
having count(customer_id)>5;

-- Find account types having more than 30 accounts.

select account_type, count(account_id)
from accounts 
group by account_type 
having count(account_id) >30;

-- Find transaction types whose total amount is greater than 1,000,000.

select transaction_type, sum(amount)
from transactions 
group by transaction_type
having sum(amount)>1000000;

-- Find loan types whose total loan amount is greater than 10,000,000.

select loan_type, sum(loan_amount)
from loans
group by loan_type
having sum(loan_amount)>10000000;

-- 🔹 String Functions

-- Display customer names in uppercase.

select customer_name, upper(customer_name) as upper_name
from customers;

-- Display customer names in lowercase.

select customer_name, lower(customer_name) as lower_name
from customers;

-- Display the length of each customer name.

select customer_name, length(customer_name) as length_name
from customers;

-- Display the first 3 characters of each customer name.

select customer_name
from customers
limit 3;

-- Combine customer name and city into one column.

select concat(customer_name,', ',city) as customer_and_city
from customers;

select concat(customer_name,' - ',city) as customer_and_city
from customers;


-- 🔹 Date Functions

-- Display the year in which each account was opened.

select account_id, year(opening_date) as open_account
from accounts;

-- Display the month in which each account was opened.

select account_id, monthname(opening_date) as open_account
from accounts;

-- Find accounts opened after January 1, 2024.

select *
from accounts 
where opening_date > '2024-01-01';

-- Find transactions made in the year 2025.

select *
from transactions 
where transaction_date between '2025-01-01' and '2025-12-31';

-- Find the latest transaction date.

select max(transaction_date)
from transactions;
-- or
select *
from transactions 
order by transaction_date desc
limit 1;

-- Find the earliest account opening date.

select min(opening_date)
from accounts;
-- or
select *
from accounts
order by opening_date desc
limit 1;


-- 🔹 JOIN — Important 


-- Display customer names along with their account types.

select customers.customer_name,accounts.account_type
from customers join accounts 
on customers.customer_id = accounts.customer_id;

-- Display customer names along with their account balances.

select customers.customer_name,accounts.balance
from customers join accounts 
on customers.customer_id = accounts.customer_id;

-- Display customer names and their transaction details.

select customers.customer_name, transactions.transaction_id, transactions.transaction_date,
transactions.transaction_type, transactions.amount
from customers join accounts 
on customers.customer_id = accounts.customer_id 
join transactions 
on accounts.account_id = transactions.account_id;

-- Display account details along with branch names.

select accounts.account_id, accounts.customer_id, accounts.branch_id, accounts.account_type, accounts.balance,
accounts.opening_date, branches.branch_name
from accounts join branches 
on accounts.branch_id = branches.branch_id;

-- Display customer names along with their loan details.

select customers.customer_name, loans.loan_id, loans.customer_id, loans.loan_type, loans.loan_amount, loans.loan_status, loans.loan_date 
from customers join loans 
on customers.customer_id = loans.customer_id;

-- Display customer name, account type, and balance.

select customers.customer_name, accounts.account_type, accounts.balance
from customers join accounts
on customers.customer_id = accounts.customer_id;

-- Display customer name, branch name, and account type.

select customers.customer_name, branches.branch_name, accounts.account_type
from customers join accounts 
on customers.customer_id = accounts.customer_id 
join branches 
on branches.branch_id = accounts.branch_id;

-- Display customer name, transaction type, and transaction amount.

select customers.customer_name, transactions.transaction_type, transactions.amount
from customers join accounts 
on customers.customer_id = accounts.customer_id 
join transactions 
on transactions.account_id = accounts.account_id;

-- Display customer name, loan type, and loan amount.

select customers.customer_name, loans.loan_type, loans.loan_amount
from customers join loans
on customers.customer_id = loans.customer_id;


-- 🔹 JOIN + GROUP BY


-- Find the total balance held by customers in each city.

select customers.city, sum(accounts.balance) as total_balance
from customers join accounts 
on customers.customer_id = accounts.customer_id 
group by customers.city;

-- Find the number of accounts in each branch.

select branches.branch_name, count(accounts.account_type) as total_account
from branches join accounts
on branches.branch_id = accounts.branch_id
group by branch_name;

-- Find the total transaction amount for each customer.

select customers.customer_id, sum(transactions.amount) as total_amount
from customers join accounts 
on customers.customer_id = accounts.customer_id
join transactions 
on accounts.account_id = transactions.account_id
group by customer_id;

-- Find the number of transactions made by each customer.

select customers.customer_id, count(transactions.amount) as total_amount
from customers join accounts 
on customers.customer_id = accounts.customer_id
join transactions 
on accounts.account_id = transactions.account_id
group by customer_id;

-- Find the total loan amount taken by each customer.

select customers.customer_id, sum(loans.loan_amount) as total_loan_amount
from customers join loans 
on customers.customer_id = loans.customer_id 
group by customer_id;

-- Find the number of loans taken by each customer.

select customers.customer_id, count(loans.loan_amount) as loan_amount
from customers join loans 
on customers.customer_id = loans.customer_id 
group by customer_id;


-- 🔹 Subquery 


-- Find customers whose age is greater than the average customer age.

select * 
from customers 
where age > (select avg(age)from customers);

-- Find accounts whose balance is greater than the average account balance.

select *
from accounts 
where balance > (select avg(balance)from accounts);

-- Find the customer who has the highest account balance.

select customers.customer_name, accounts.balance
from customers join accounts
on customers.customer_id = accounts.customer_id 
where accounts.balance =(select max(balance) from accounts);

-- Find the account with the lowest balance.

select *
from accounts 
where balance = (select min(balance)from accounts);

-- Find customers who have taken a loan greater than the average loan amount.

select customers.customer_id,customers.customer_name, loans.loan_amount
from customers join loans 
on customers.customer_id = loans.customer_id
where loans.loan_amount >(select avg(loan_amount) from loans);

-- 🔹 CASE / Decision Making


-- Categorize customers as Young if age < 30, otherwise Adult.

select customer_name, age,
if(age<30, "Young", "Adult")
from customers;

-- Categorize accounts as High Balance if balance > 100000, otherwise Low Balance.
 
select account_id, account_type, balance,
if(balance > 100000, "High Balance", "Low Balance") as account_status 
from accounts;

-- Categorize loans based on loan amount as High, Medium, or Low.

select loan_id, loan_amount,
case
	when loan_amount > 100000 then "High" 
	when loan_amount > 50000 then "Medium"
	else "low"
end from loans;


-- Display transaction amounts as Large if amount > 30000, otherwise Small.

select amount,
if(amount > 30000, "Large", "Small")
from transactions;


-- 🔹 VIEW

-- Create a view showing customer name, city, and age.

create view v1 as 
select customer_name, city, age 
from customers;

select * from v1;

-- Create a view showing account ID, account type, and balance.

create view v2 as
select account_id, account_type, balance
from accounts;

select* from v2;

-- Create a view showing customer name, loan type, loan amount, and loan status.

create view v3 as
select customers.customer_name, loans.loan_type, loans.loan_amount, loans.loan_status
from customers join loans 
on customers.customer_id = loans.customer_id;

select * from v3;


--  Project-Level Questions


-- Find the top 5 customers based on total account balance.

select customers.customer_name, sum(accounts.balance) as total_balance
from customers join accounts 
on customers.customer_id = accounts.customer_id 
group by customer_name 
order by total_balance desc
limit 5;

-- Find the city with the highest number of customers.

select city, count(*) as customer_count
from customers
group by city 
order by customer_count desc
limit 1;

-- Find the account type with the highest total balance.

select account_type, sum(balance) as total_balance
from accounts
group by account_type 
order by total_balance 
limit 1;

-- Find the customer who made the highest total transaction amount.

select customers.customer_id, customers.customer_name, sum(transactions.amount) as total_spent
from customers join accounts 
on customers.customer_id = accounts.customer_id
join transactions 
on accounts.account_id = transactions.account_id 
group by customer_id, customer_name
order by total_spent desc
limit 1;

-- Find the branch with the highest number of accounts.

select branches.branch_id, branches.branch_name, count(account_type) as number_of_accounts
from branches join accounts 
on branches.branch_id = accounts.branch_id 
group by branch_id, branch_name
order by number_of_accounts desc
limit 1;

-- Find the most common transaction type.

select transaction_type, count(*) as total_count
from transactions
group by transaction_type
order by total_count desc
limit 1;

-- Find the most common loan type.

select loan_type, count(*) as total
from loans 
group by loan_type 
order by total desc
limit 1;

-- Find customers who have both an account and a loan.

select distinct customers.customer_id, customers.customer_name
from customers join accounts
on customers.customer_id = accounts.customer_id 
join loans 
on accounts.customer_id  = loans.customer_id;


Q1.Find the top 5 customers based on their total transaction amount.

select customers.customer_id, customers.customer_name, sum(transactions.amount) as transaction_amount
from customers join accounts 
on customers.customer_id = accounts.customer_id 
join transactions 
on accounts.account_id = transactions.account_id 
group by customers.customer_id, customers.customer_name
order by transaction_amount desc 
limit 5;


Q2. Find customers who have never taken a loan.

select 

Q3. Find customers who have an account with a balance greater than ₹1,00,000.

select 

Q4. Find the total balance of accounts in each branch.

select 

Q5. Find the branch that has the highest total account balance.

select branches.branch_name, sum(accounts.balance) as total_balance
from branches join accounts
on branches.branch_id = accounts.branch_id 
group by branch_name 
order by total_balance desc
limit 1;

Q6. Find the customer who has made the highest number of transactions.

select 

Q7. Find the average transaction amount for each transaction type.

select 

Q8. Find customers who have more than one account.

Q9. Find the second-highest account balance.

Q10. Find customers whose total loan amount is greater than ₹10,00,000.

Q11. Find the most recent transaction made by each customer.

Q12. Find customers who have both a Savings account and a Current account.

Q13. Find the branch-wise number of customers.

Q14. Find customers whose account balance is greater than the average account balance.

Q15. Find the top 3 loan types based on total loan amount.



-- Which branch has the highest number of accounts?

select branches.branch_name, count(account_id) as total_accounts
from branches join accounts 
on branches.branch_id = accounts.branch_id
group by branch_name 
order by total_accounts desc
limit 1;

-- Which branch has the highest total account balance?

select branches.branch_name, sum(balance) as total_account_balance
from branches join accounts 
on branches.branch_id = accounts.branch_id 
group by  branch_name 
order by total_account_balance desc
limit 1;

-- Which account type generates the highest total balance?

select account_type, sum(balance) as total_balance
from accounts 
group by account_type 
order by total_balance desc
limit 1;

-- Which city has the highest number of customers?

select city, count(customer_id) as total_customers
from customers 
group by city
order by total_customers desc 
limit 1;

-- Which city has the highest total customer account balance?

select customers.customer_id, customers.customer_name, customers.city, sum(accounts.balance) as total_balance
from customers join accounts 
on customers.customer_id = accounts.customer_id 
group by customers.customer_id, customers.customer_name, customers.city
order by total_balance desc
limit 1;

-- Which customers have a high account balance but have never taken a loan?

select customers.customer_id, customers.customer_name, accounts.balance
from customers join accounts 
on customers.customer_id = accounts.customer_id 
where accounts.balance>100000
and customers.customer_id not in(
     select customer_id
     from loans);

-- Which customers have both an account and a loan?

select distinct customers.customer_id, customers.customer_name
from customers join accounts
on customers.customer_id = accounts.customer_id 
join loans 
on accounts.customer_id  = loans.customer_id;


-- Which loan type has the highest total loan amount?

select loan_type, sum(loan_amount) as total_loan_Amount
from loans 
group by loan_type 
order by total_loan_amount desc
limit 1;

-- What percentage/count of loans are approved, rejected, and pending?

select loan_status, count(*) as loan_count,
round(count(*)* 100.0/(select COUNT(*) from loans),2) as percentage
from loans
group by loan_status;

-- Which customers have taken the highest total loan amount?

select customers.customer_id, customers.customer_name, sum(loan_amount) as total_loan
from customers join loans 
on customers.customer_id = loans.customer_id 
group by customers.customer_id, customers.customer_name
order by total_loan desc
limit 1;

-- Which transaction type contributes the highest transaction amount?

select transaction_type, sum(amount) as transaction_amount
from transactions       
group by transaction_type 
order by transaction_amount desc
limit 1;

-- Which customers have the highest total transaction value?

select customers.customer_id, customers.customer_name, sum(transactions.amount) as total_transaction_value
from customers join accounts 
on customers.customer_id = accounts.customer_id 
join transactions
on accounts.account_id = transactions.account_id
group by customer_id
order by total_transaction_value
limit 1;

-- Which month has the highest transaction amount?

select monthname(transaction_date) as month_name, amount
from transactions 
order by amount desc
limit 1;

-- Which branches have low account activity based on transaction volume?

select branches.branch_name, count(transactions.transaction_id) as transaction_volume
from branches join accounts 
on branches.branch_id = accounts.branch_id 
join transactions 
on accounts.account_id = transactions.account_id 
group by branches.branch_id, branches.branch_name 
having count(transactions.transaction_id) < 100;

-- Which customers could be considered high-value customers based on their account balance and transaction activity?

select customers.customer_id, customers.customer_name, sum(accounts.balance) as total_balance, sum(transactions.amount) as total_transaction_amount
from customers join accounts 
on customers.customer_id = accounts.customer_id 
join transactions 
on accounts. account_id = transactions.account_id 
group by customers.customer_id, customers.customer_name 
having sum(accounts.balance) > 10000
   and sum(transactions.amount) > 20000;


create or replace view branch_balance as
select
      branches.branch_id,
      branches.branch_name,
      branches.city,
      sum(accounts.balance) as total_balance,
      count(accounts.account_id) as Total_accounts
from branches
join accounts
on branches.branch_id = accounts.branch_id
group by 
   branches.branch_id ,
   branches.branch_name,
   branches.city;


select * from branch_balance;









