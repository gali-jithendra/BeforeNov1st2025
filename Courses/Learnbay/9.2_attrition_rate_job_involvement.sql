SELECT 
`Job Involvement`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Job Involvement`
ORDER BY `Job Involvement`
;