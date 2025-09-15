select * from borrow;

select * from employee;

select employee.id, employee.name, borrow.book
from employee, borrow
where employee.id = borrow.id
order by employee.id;

select employee.id, employee.name, borrow.book
from employee inner join borrow ON employee.id = borrow.id
order by employee.id;