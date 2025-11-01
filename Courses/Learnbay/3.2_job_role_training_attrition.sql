SELECT 
`Job Role`
, SUM(`Training Times Last Year`) as trained_freq
, COUNT(`Job Role`) as employees
, SUM(`Training Times Last Year`)/COUNT(`Job Role`) as avg_training_period
, (COUNT(`Attrition`) - SUM(`Attrition`='No'))/((COUNT(`Attrition`)+SUM(`Attrition`='No'))/2) as attrition_rate

FROM `hr data project`.`hr data`
group by `Job Role`
ORDER BY `attrition_rate`
;
