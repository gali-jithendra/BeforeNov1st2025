WITH environment as 
(
SELECT 
`Environment Satisfaction`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Environment Satisfaction`
ORDER BY `Environment Satisfaction`
),

job as 
(
SELECT 
`Job Satisfaction`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Job Satisfaction`
ORDER BY `Job Satisfaction`

),

relationship as 
(
SELECT 
`Relationship Satisfaction`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Relationship Satisfaction`
ORDER BY `Relationship Satisfaction`

)

SELECT 
e.`Environment Satisfaction` as employee_satisfaction
, e.attrition_rate as environment_attrition_rate
, j.attrition_rate as job_attrition_rate
, r.attrition_rate as relationship_attrition_rate
, (e.attrition_rate+j.attrition_rate+r.attrition_rate)/3 as avg_attrition_rate
FROM environment e
LEFT JOIN job j
ON e.`Environment Satisfaction` = j.`Job Satisfaction`
LEFT JOIN relationship r
ON e.`Environment Satisfaction` = r.`Relationship Satisfaction`

