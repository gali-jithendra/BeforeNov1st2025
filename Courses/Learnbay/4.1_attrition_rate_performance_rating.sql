SELECT 
`Performance Rating`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Performance Rating`
ORDER BY `Performance Rating`
;
