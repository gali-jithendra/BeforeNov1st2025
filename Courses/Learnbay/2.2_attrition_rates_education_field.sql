SELECT 
`Education Field`
, COUNT(`Attrition`) as employees_at_start
, SUM(`Attrition`='No') as employees_at_end
, COUNT(`Attrition`) - SUM(`Attrition`='No') as employees_left
, ((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as average_employees
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Education Field`
ORDER BY `attrition_rate`
;
