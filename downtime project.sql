USE manufacturing_db;

-- ==========================================================
-- QUERY 1: Pareto Analysis of Downtime Drivers (80/20 Rule)
-- ==========================================================
WITH reason_totals AS (
    SELECT 
        downtime_reason,
        COUNT(*) AS incident_count,
        ROUND(SUM(downtime_hours), 2) AS total_downtime_hours,
        SUM(lost_units) AS total_lost_units
    FROM production_downtime
    WHERE downtime_reason <> 'None'
    GROUP BY downtime_reason
)
SELECT 
    downtime_reason,
    incident_count,
    total_downtime_hours,
    total_lost_units,
    ROUND(100.0 * total_downtime_hours / SUM(total_downtime_hours) OVER (), 2) AS share_of_downtime_pct,
    ROUND(
        100.0 * SUM(total_downtime_hours) OVER (ORDER BY total_downtime_hours DESC)
        / SUM(total_downtime_hours) OVER (), 2
    ) AS cumulative_downtime_pct
FROM reason_totals
ORDER BY total_downtime_hours DESC;


-- ==========================================================
-- QUERY 2: Line x Shift Vulnerability Matrix
-- ==========================================================
SELECT 
    line_no,
    shift,
    COUNT(*) AS total_shifts,
    SUM(has_downtime) AS disrupted_shifts,
    ROUND(100.0 * SUM(has_downtime) / COUNT(*), 1) AS disruption_rate_pct,
    ROUND(SUM(downtime_hours), 1) AS total_downtime_hrs,
    ROUND(AVG(target_achievement_pct), 2) AS avg_target_achievement_pct,
    ROUND(AVG(defect_rate_pct), 2) AS avg_defect_rate_pct
FROM production_downtime
GROUP BY line_no, shift
ORDER BY total_downtime_hrs DESC;


-- ==========================================================
-- QUERY 3: 7-Day Rolling Downtime Trend
-- ==========================================================
WITH daily_downtime AS (
    SELECT 
        prod_date,
        line_no,
        SUM(downtime_hours) AS daily_downtime_hrs
    FROM production_downtime
    GROUP BY prod_date, line_no
)
SELECT 
    prod_date,
    line_no,
    ROUND(daily_downtime_hrs, 2) AS daily_downtime_hrs,
    ROUND(AVG(daily_downtime_hrs) OVER (
        PARTITION BY line_no 
        ORDER BY prod_date 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2) AS rolling_7d_avg_hrs
FROM daily_downtime
ORDER BY line_no, prod_date;