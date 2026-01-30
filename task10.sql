use internship
-- Create a complex query joining employees and departments.
select e.emp_id,e.emp_name,d.dept_id,d.dept_name from employee e 
join department d on d.dept_id=e.dept_id

select * from employee
select * from department


-- 2.Convert this query into a SQL VIEW.
create view myview as select e.emp_id,e.emp_name,d.dept_id,d.dept_name from employee e 
join department d on d.dept_id=e.dept_id

-- view
select * from myview

-- 3.Query data directly from the created view.
select * from myview where dept_name='Finance'
select * from myview where emp_id > 103
select * from myview where dept_id= 3

-- 4.Apply filtering and sorting on views.
select * from myview where dept_name='Finance' and emp_id > 103
select * from myview where dept_name='Finance' order by emp_id Desc  
select * from myview where emp_id > 3 order by dept_id 

-- 5.Understand why views improve security and simplicity.
CREATE VIEW emp_public_view AS
SELECT emp_id, emp_name, dept_name
FROM myview;

CREATE USER 'report_user'@'%' IDENTIFIED BY 'password';
GRANT SELECT ON emp_public_view TO report_user;
FLUSH PRIVILEGES;


-- 6.Attempt inserting data through views and analyze limitations.
-- view not allow to insert data when view is created on 2 or more tables 
-- view allow to insert or update view when view is created only on one table
-- 7.Drop and recreate views safely.
-- 1st way
start transaction
drop view if exists myview
rollback

-- 2nd way 
drop view if exists myview

CREATE OR REPLACE VIEW myview AS
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employee e
JOIN department d
    ON e.dept_id = d.dept_id;

-- 8.Map views to reporting dashboards.
select
    dept_name,
    COUNT(emp_id) as employee_count
from myview
group by dept_name;
