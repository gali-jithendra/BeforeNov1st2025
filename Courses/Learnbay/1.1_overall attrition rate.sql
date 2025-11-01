-- Calculate attrition rate

-- Count total employees at the start
SET @employees_at_start = (SELECT COUNT(*) FROM `hr data project`.`hr data`);

-- Count employees at the end (where Attrition = 'No')
SET @employees_at_end = (SELECT COUNT(*) FROM `hr data project`.`hr data` WHERE Attrition = 'No');

-- Calculate employees who left
SET @employees_left = @employees_at_start - @employees_at_end;

-- Calculate average number of employees
SET @average_employees = (@employees_at_start + @employees_at_end) / 2;

-- Calculate attrition rate
SET @attrition_rate = (@employees_left / @average_employees) * 100;

-- Display the result
SELECT CONCAT('Attrition Rate: ', FORMAT(@attrition_rate, 2), '%') AS Result;
