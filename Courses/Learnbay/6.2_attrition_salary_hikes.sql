SELECT 
`Percent Salary Hike`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Percent Salary Hike`
ORDER BY `Percent Salary Hike`
;