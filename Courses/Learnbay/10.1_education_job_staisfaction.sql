SELECT 
`Education`
, avg(`Job Satisfaction`)

FROM `hr data project`.`hr data`
group by `Education`
ORDER BY `Education`
;