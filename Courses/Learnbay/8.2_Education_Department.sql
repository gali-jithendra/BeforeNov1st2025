SELECT 
Department
, Education
, COUNT(*)
FROM `hr data project`.`hr data`
GROUP BY Department, Education
ORDER BY Department, Education