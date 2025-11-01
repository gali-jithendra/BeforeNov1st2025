SELECT 
`Years In Current Role`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Years In Current Role`
ORDER BY `Years In Current Role`
;