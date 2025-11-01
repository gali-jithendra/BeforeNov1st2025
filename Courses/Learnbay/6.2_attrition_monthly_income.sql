SET @MinValue = (SELECT MIN(`Monthly Income`) FROM `hr data project`.`hr data`);
SET @ClassWidth = 2000;
with sub as 
(
    SELECT
        *,
        CEIL((`Monthly Income` - @MinValue) / @ClassWidth) AS Class
    FROM `hr data project`.`hr data`
)


SELECT 
 Class
 , avg(`Monthly Income`)
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM sub
group by Class
ORDER BY Class
;