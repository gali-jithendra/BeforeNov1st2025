SELECT 
`Attrition`
, `Gender`
, COUNT('Gender') 
FROM `hr data project`.`hr data`
GROUP BY `Attrition`, `Gender`
ORDER BY `Attrition`, `Gender`
;