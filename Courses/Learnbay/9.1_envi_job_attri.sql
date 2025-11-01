SELECT 
`Environment Satisfaction`
, `Job Satisfaction`
, count(*)
, stddev(`Job Satisfaction`)
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Environment Satisfaction`, `Job Satisfaction`
ORDER BY `Environment Satisfaction`
;