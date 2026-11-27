-- ====================================================================
-- HR Database - SQL Practice
-- Write your query in the blank space under each question.
-- Select your HR database before running (for example: USE hr;)
-- ====================================================================
use hr;

-- ====================================================================
-- 2. SQL Operators - 10 Questions
-- ====================================================================

-- Q1. Display employees whose salary is greater than 10,000.

select *  from employees where salary > 10000;


-- Q2. Display employees whose salary is less than or equal to 5,000.

select *  from employees where salary <= 10000;


-- Q3. Display employees whose department_id is equal to 60.

select * from employees where department_id = 60;


-- Q4. Display employees whose department_id is NOT equal to 60.

select * from employees where not department_id = 60;



-- Q5. Display employees whose salary is BETWEEN 5,000 and 10,000.

select* from employees where salary between 5000 and 10000;


-- Q6. Display employees whose salary is NOT BETWEEN 5,000 and 10,000.

select * from employees where salary not between 5000 and 10000;


-- Q7. Display employees whose first name starts with the letter 'S'.

select First_name from employees where first_name like "S%";


-- Q8. Display employees whose last name ends with the letter 'n'.

select * from employees where last_name like "%n";


-- Q9. Display employees whose salary is greater than 8,000 AND whose department_id is 60.

select * from employees where salary > 8000 and department_id = 60;


-- Q10. Display employees who belong to department 60 OR department 80.

select * from employees where department_id = 60 or department_id = 80;



-- ====================================================================
-- 3. Operators - Intermediate Challenge
-- ====================================================================

-- Q11. Display employees whose salary is greater than 7,000 AND whose job_id is 'IT_PROG'.

select * from employees where salary>7000 and job_id = "IT_PROG";


-- Q12. Display employees whose commission_pct IS NULL.

select * from employees where commission_pct IS NULL;


-- Q13. Display employees whose commission_pct IS NOT NULL.

select * from employees where commission_pct IS NOT NULL;


-- Q14. Display employees whose department_id is IN (20, 50, 60, 80).

select * from employees where department_id IN (20, 50, 60, 80);


-- Q15. Display employees whose department_id is NOT IN (20, 50, 60, 80).

select * from employees where department_id not IN (20, 50, 60, 80);



-- ====================================================================
-- 4. GROUP BY + HAVING - 8 Questions
-- ====================================================================

-- Q16. Find the number of employees in each department and display only departments having more than 5 employees.

select count(employee_id),department_id from employees group by department_id having count(department_id) > 5;


-- Q17. Find the average salary for each department and display only departments whose average salary is greater than 7,000.

select avg(salary), department_id from employees group by department_id having avg(salary) > 7000;



-- Q18. Find the maximum salary in each department and display only departments whose maximum salary is greater than 10,000.

select max(salary), department_id from employees group by department_id having max(salary) > 10000;



-- Q19. Find the minimum salary in each department and display only departments whose minimum salary is less than 3,000.

select min(salary), department_id from employees group by department_id having min(salary) < 3000;



-- Q20. Find the total salary paid by each department and display only departments whose total salary is greater than 30,000.

select sum(salary), department_id from employees group by department_id having sum(salary) > 30000;



-- Q21. Find the number of employees for each job_id and display only jobs having more than 3 employees.

SELECT job_id, COUNT(*) AS total_employees
FROM employees
GROUP BY job_id
HAVING COUNT(*) > 3;


-- Q22. Find the average salary for each job_id and display only jobs whose average salary is greater than 6,000.

select avg(salary), job_id from employees group by job_id having avg(salary) > 6000;  


-- Q23. Find departments where the number of employees is between 5 and 10 using HAVING.

select department_id from employees group by department_id having (count(employee_id) >=5 and count(employee_id) <=10);



-- ====================================================================
-- 5. Subqueries - 12 Questions
-- ====================================================================

-- Q24. Find employees whose salary is greater than the average salary of all employees.

select employee_id, salary from employees where salary > (
select  avg(salary) from employees ); 


-- Q25. Find the employee(s) who receive the maximum salary.

select employee_id, salary from employees where salary = (
select max(salary) from employees);


-- Q26. Find the employee(s) who receive the minimum salary.

select employee_id, salary from employees where salary = (
select min(salary) from employees);



-- Q27. Find employees whose salary is equal to the average salary of all employees.

select employee_id, salary from employees where salary = (
select avg(salary) from employees);


-- Q28. Find employees who work in the same department as employee 103 using a subquery.

select employee_id from employees where employee_id <>103 and department_id = (select department_id from employees where employee_id = 103);


-- Q29. Find employees who work in the same department as employee 201 using a subquery.

select employee_id from employees where employee_id <>201 and department_id = (select department_id from employees where employee_id = 201);


-- Q30. Find employees whose salary is greater than ANY salary of employees in department 60.

select employee_id from employees where salary > any( select salary from employees where department_id = 60);


-- Q31. Find employees whose salary is greater than ALL salaries of employees in department 60.

select employee_id from employees where salary > all( select salary from employees where department_id = 60);



-- Q32. Find employees whose department_id belongs to departments located at location_id 1700.

select employee_id from employees where department_id in (select department_id from departments where location_id = 1700);


-- Q33. Find employees whose salary is greater than the average salary of their own department using a correlated subquery.

select employee_id from employees e where salary > ( select avg(salary) from employees where department_id = e.department_id);



-- Q34. Find departments whose average salary is greater than the overall company average salary.

select department_id from employees group by department_id having avg(salary) > ( select avg(salary) from employees);



-- Q35. Find the department(s) having the highest average employee salary using a subquery.

SELECT department_id FROM employees GROUP BY department_id HAVING AVG(salary) >= ALL (
    SELECT AVG(salary) FROM employees GROUP BY department_id ); 



-- ====================================================================
-- 6. UNION - 6 Questions
-- ====================================================================

-- Combine compatible SELECT results and remove duplicates.

-- Q36. Display a combined list of employee first names from department 60 and department 80 using UNION.

select first_name from employees where department_id = 60
union
select first_name from employees where department_id = 80 ;


-- Q37. Display a combined list of employee first names from department 20 and department 50 using UNION.

select first_name from employees where department_id = 50
union
select first_name from employees where department_id = 20 ;




-- Q38. Display a combined list of department IDs from employees and department IDs from job_history using UNION.


select department_id from job_history 
union
select department_id from employees ;



-- Q39. Display a combined list of employee IDs from employees and employee IDs from job_history using UNION.

select employee_id from employees
union
select employee_id from job_history;


-- Q40. Display a combined list of country IDs that appear in locations and country IDs from countries using UNION.

select Country_id from locations 
union
select country_id from countries;


-- Q41. Create one combined list of employee last names for employees earning more than 10,000 and employees working in department 60 using UNION.

select last_name from employees where salary>10000
union
select last_name from employees where department_id = 60;



-- ====================================================================
-- 7. UNION ALL - 6 Questions
-- ====================================================================

-- Combine compatible SELECT results and retain duplicates.

-- Q42. Display employee first names from department 60 and department 80 using UNION ALL.


select first_name from employees where department_id = 60
union all
select first_name from employees where department_id = 80 ;


-- Q43. Display employee first names from department 20 and department 50 using UNION ALL.


select first_name from employees where department_id = 50
union all
select first_name from employees where department_id = 20 ;


-- Q44. Display employee IDs from employees and employee IDs from job_history using UNION ALL.

select employee_id from employees
union all
select employee_id from job_history;


-- Q45. Display department IDs from employees and department IDs from job_history using UNION ALL.

select department_id from employees
union all
select department_id from job_history;


-- Q46. Display job IDs from employees and job IDs from job_history using UNION ALL.

select job_id from employees
union all
select job_id from job_history;



-- Q47. Create a combined list of employee IDs for employees in department 50 and employees in department 60 using UNION ALL.

select employee_id from employees where department_id=60
UNION ALL
select employee_id from employees where department_id=50;




-- ====================================================================
-- 8. Combined Intermediate SQL - 8 Questions
-- ====================================================================

-- Q48. Find departments whose average salary is greater than the overall company average salary using GROUP BY, HAVING and a subquery.

select department_id from employees group by department_id having avg(salary) > ( select avg(salary) from employees);


-- Q49. Find employees whose salary is greater than the average salary of their own department and whose salary is above 5,000.

select employee_id from employees e where salary > (select avg(salary) from employees where department_id = e.department_id) and salary > 5000;



-- Q50. Find departments having more than 5 employees and an average salary greater than 6,000.

select department_id from employees group by department_id having count(employee_id) >5 and avg(salary) > 6000;


-- Q51. Find employees whose salary is greater than the maximum salary of department 60.

select employee_id from employees where salary > (select max(salary) from employees where department_id = 60);


-- Q52. Find employees belonging to departments whose average salary is greater than 7,000.

select employee_id from employees where department_id IN (select  department_id from employees group by department_id having avg(salary) > 7000);


-- Q53. Create a combined list using UNION of employee IDs from department 60 and employee IDs found in job_history.

select employee_id from employees where department_id = 60
UNION
select employee_id from job_history;


-- Q54. Create a combined list using UNION ALL of job IDs from employees and job_history, then identify why duplicates may appear.

select job_id from employees
union
select job_id from job_history;


-- Q55. Find the department with the highest total salary using GROUP BY, HAVING and a subquery.


select department_id from employees group by department_id having sum(salary) >= all(select sum(salary) from employees group by department_id) ;


-- ====================================================================
-- 9. No Hints
-- ====================================================================

-- Q56. HR wants employees who earn more than the company average but are not in department 60.

select employee_id from employees where department_id not in (60) and salary > (select avg(salary) from employees) ;


-- Q57. HR wants departments whose average salary is higher than the average salary of department 60.

select department_id from employees group by department_id having
avg(salary) > (select avg(salary) from employees where department_id = 60 );



-- Q58. Management wants employees who earn more than every employee in department 50.

select employee_id from employees where salary > all(select salary from employees where department_id = 50);


-- Q59. Management wants employees who earn more than at least one employee in department 50.

select employee_id from employees where salary > any(select salary from employees where department_id = 50);

-- Q60. Find the department IDs that occur in both employees and job_history without using JOIN.

select distinct(department_id) from employees where department_id
in (
select department_id from job_history);


-- Q61. Find employees who have a job history record for a department different from their current department.

select employee_id from employees e where  Exists (select 1 from job_history j where j.employee_id= e.employee_id and j.department_id != e.department_id);


-- Q62. Find departments with at least one employee whose salary is above 10,000.

select distinct(department_id) from employees where salary>10000;


-- Q63. Find the highest-paid employee(s) in each department using a correlated subquery.

select employee_id from employees e where e.salary = (
select max(salary) from employees g where e.department_id = g.department_id
) ;


