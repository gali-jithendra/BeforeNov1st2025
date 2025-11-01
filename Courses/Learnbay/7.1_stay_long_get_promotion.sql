SELECT
    `Years At Company`,
    AVG(`Years Since Last Promotion`) AS AvgYearsSinceLastPromotion,
    AVG(`Total Working Years`) AS AvgTotalWorkingYears,
    AVG(`Years in Current Role`) AS AvgYearsInCurrentRole,
    AVG(`Years With Curr Manager`) AS AvgYearsWithCurrentManager
FROM
    `hr data project`.`hr data`
GROUP BY
    `Years At Company`
ORDER BY
    `Years At Company`;
