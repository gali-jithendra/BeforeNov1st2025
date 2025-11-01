SET @MinValue = (SELECT MIN(`Daily Rate`) FROM `hr data project`.`hr data`);
SET @ClassWidth = 100;
with sub as 
(
    SELECT
        *,
        CEIL((`Daily Rate` - @MinValue) / @ClassWidth) AS Class
    FROM `hr data project`.`hr data`
)


SELECT 
 Class
 , avg(`Daily Rate`)
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM sub
group by Class
ORDER BY Class
;