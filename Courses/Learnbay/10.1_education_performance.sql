SELECT 
`Education`
, avg(`Performance Rating`)

FROM `hr data project`.`hr data`
group by `Education`
ORDER BY `Education`
;