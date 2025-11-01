SELECT 
`Work Life Balance`
, SUM(`Years At Company`)/count(`Work Life Balance`) as years_in_company

FROM `hr data project`.`hr data`
group by `Work Life Balance`
ORDER BY `Work Life Balance`