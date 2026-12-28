USE fmcg_sales_analysis;

-- MT PJP Compliance Analysis 2025

WITH Planned_Data AS (

    SELECT
        employee_id,
        COUNT(DISTINCT plan_id) AS planned_visits

    FROM pjp

    WHERE YEAR(visit_date) = 2025

    GROUP BY employee_id

),

Actual_Data AS (

    SELECT
        v.employee_id,

        COUNT(DISTINCT v.visit_id)
            AS actual_visits,

        COUNT(DISTINCT p.plan_id)
            AS completed_planned_visits

    FROM visits v

    LEFT JOIN pjp p
        ON v.plan_id = p.plan_id
        AND v.employee_id = p.employee_id
        AND YEAR(p.visit_date) = 2025

    WHERE YEAR(v.visit_date) = 2025

    GROUP BY v.employee_id

),

Employee_Data AS (

    SELECT
        e.region,
        e.employee_name,

        p.planned_visits,

        COALESCE(a.actual_visits, 0)
            AS actual_visits,

        COALESCE(a.completed_planned_visits, 0)
            AS completed_planned_visits

    FROM employees e

    JOIN Planned_Data p
        ON e.employee_id = p.employee_id

    LEFT JOIN Actual_Data a
        ON e.employee_id = a.employee_id

    WHERE e.channel = 'MT'

)

SELECT

    CASE
        WHEN GROUPING(region) = 1 THEN 'Grand Total'
        ELSE region
    END AS Region,

    CASE
        WHEN GROUPING(region) = 1 THEN 'All Employees'
        WHEN GROUPING(employee_name) = 1 THEN 'Regional Total'
        ELSE employee_name
    END AS Employee,

    SUM(planned_visits) AS Planned_Visits,

    SUM(actual_visits) AS Actual_Visits,

    SUM(completed_planned_visits)
        AS Completed_Planned_Visits,

    SUM(planned_visits) -
    SUM(completed_planned_visits)
        AS Missed_Planned_Visits,

    ROUND(
        SUM(completed_planned_visits) /
        NULLIF(SUM(planned_visits), 0) * 100,
        2
    ) AS PJP_Compliance_Pct

FROM Employee_Data

GROUP BY region, employee_name WITH ROLLUP;