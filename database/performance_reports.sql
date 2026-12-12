
-- BR-18: Client, Regional and Engine Performance Reports
-- Database: PostgreSQL

-- =====================================================
-- REPORT 1: CLIENT PERFORMANCE REPORT
-- Shows engagement count, metric-wise performance,
-- achievement percentage and incident count per client.
-- =====================================================

WITH engagement_counts AS (
    SELECT
        client_id,
        COUNT(*) AS total_engagements
    FROM engagements
    GROUP BY client_id
),
metric_summary AS (
    SELECT
        c.client_id,
        c.client_name,
        m.metric_name,
        SUM(m.target_value) AS total_target,
        SUM(m.actual_value) AS total_actual
    FROM clients c
    JOIN engagements e
        ON c.client_id = e.client_id
    JOIN metrics m
        ON e.engagement_id = m.engagement_id
    GROUP BY
        c.client_id,
        c.client_name,
        m.metric_name
),
incident_counts AS (
    SELECT
        e.client_id,
        COUNT(i.incident_id) AS total_incidents
    FROM engagements e
    LEFT JOIN incidents i
        ON e.engagement_id = i.engagement_id
    GROUP BY e.client_id
)
SELECT
    ms.client_id,
    ms.client_name,
    ec.total_engagements,
    ms.metric_name,
    ms.total_target,
    ms.total_actual,
    CASE
        WHEN ms.total_target IS NULL OR ms.total_target = 0 THEN NULL
        ELSE ROUND(
            (ms.total_actual / ms.total_target) * 100, 2
        )
    END AS achievement_percentage,
    COALESCE(ic.total_incidents, 0) AS total_incidents
FROM metric_summary ms
LEFT JOIN engagement_counts ec
    ON ms.client_id = ec.client_id
LEFT JOIN incident_counts ic
    ON ms.client_id = ic.client_id
ORDER BY ms.client_name, ms.metric_name;


-- =====================================================
-- REPORT 2: REGIONAL PERFORMANCE REPORT
-- Shows engagement count and metric-wise performance
-- for each region.
-- =====================================================

WITH engagement_counts AS (
    SELECT
        r.region_id,
        COUNT(e.engagement_id) AS total_engagements
    FROM regions r
    JOIN countries co
        ON r.region_id = co.region_id
    JOIN clients c
        ON co.country_id = c.country_id
    JOIN engagements e
        ON c.client_id = e.client_id
    GROUP BY r.region_id
),
metric_summary AS (
    SELECT
        r.region_id,
        r.region_name,
        m.metric_name,
        SUM(m.target_value) AS total_target,
        SUM(m.actual_value) AS total_actual
    FROM regions r
    JOIN countries co
        ON r.region_id = co.region_id
    JOIN clients c
        ON co.country_id = c.country_id
    JOIN engagements e
        ON c.client_id = e.client_id
    JOIN metrics m
        ON e.engagement_id = m.engagement_id
    GROUP BY
        r.region_id,
        r.region_name,
        m.metric_name
)
SELECT
    ms.region_id,
    ms.region_name,
    ec.total_engagements,
    ms.metric_name,
    ms.total_target,
    ms.total_actual,
    CASE
        WHEN ms.total_target IS NULL OR ms.total_target = 0 THEN NULL
        ELSE ROUND(
            (ms.total_actual / ms.total_target) * 100, 2
        )
    END AS achievement_percentage
FROM metric_summary ms
LEFT JOIN engagement_counts ec
    ON ms.region_id = ec.region_id
ORDER BY ms.region_name, ms.metric_name;


-- =====================================================
-- REPORT 3: ENGINE PERFORMANCE REPORT
-- Shows how each engine performs across its engagements.
-- =====================================================

WITH metric_summary AS (
    SELECT
        en.engine_id,
        en.engine_name,
        m.metric_name,
        COUNT(DISTINCT ee.engagement_id) AS total_engagements,
        SUM(m.target_value) AS total_target,
        SUM(m.actual_value) AS total_actual
    FROM engines en
    JOIN engagement_engines ee
        ON en.engine_id = ee.engine_id
    JOIN engagements e
        ON ee.engagement_id = e.engagement_id
    JOIN metrics m
        ON e.engagement_id = m.engagement_id
    GROUP BY
        en.engine_id,
        en.engine_name,
        m.metric_name
)
SELECT
    engine_id,
    engine_name,
    total_engagements,
    metric_name,
    total_target,
    total_actual,
    CASE
        WHEN total_target IS NULL OR total_target = 0 THEN NULL
        ELSE ROUND(
            (total_actual / total_target) * 100, 2
        )
    END AS achievement_percentage
FROM metric_summary
ORDER BY engine_name, metric_name;
