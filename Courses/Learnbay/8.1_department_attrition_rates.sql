SELECT
    `Department`,
    COUNT(*) AS TotalEmployees,
    SUM(`Attrition` = 'Yes') AS AttritionCount,
    AVG(`Attrition` = 'Yes') * 100 AS AttritionRate
FROM
    `hr data project`.`hr data`
GROUP BY
    `Department`
ORDER BY
    AttritionRate DESC;
