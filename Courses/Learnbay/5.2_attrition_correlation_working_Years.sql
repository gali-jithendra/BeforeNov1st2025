WITH correlation_table as 
(
SELECT 
`Total Working Years`
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as `attrition_rate`

FROM `hr data project`.`hr data`
group by `Total Working Years`
ORDER BY `attrition_rate`
)

SELECT
    (SUM(`Total Working Years` * `attrition_rate`) - COUNT(`Total Working Years`) * AVG(`Total Working Years`) * AVG(`attrition_rate`)) /
    (SQRT((SUM(`Total Working Years` * `Total Working Years`) - COUNT(`Total Working Years`) * AVG(`Total Working Years`) * AVG(`Total Working Years`)) *
          (SUM(`attrition_rate` * `attrition_rate`) - COUNT(`attrition_rate`) * AVG(`attrition_rate`) * AVG(`attrition_rate`)))) AS correlation
FROM correlation_table;

