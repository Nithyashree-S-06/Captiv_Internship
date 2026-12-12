<!--
OPTIONAL DOCUMENTATION
This file provides supporting documentation for BR-18.
The actual SQL implementation is available in:
database/performance_reports.sql

This file is not a mandatory internship deliverable.
It is maintained for project clarity and future reference.
-->

# BR-18: Performance Reports

## Objective
Generate client, regional and engine performance reports using SQL queries.

## Reports

### 1. Client Performance Report
- Displays each client's total number of engagements.
- Displays target and actual values for each metric.
- Calculates achievement percentage.
- Displays the total number of incidents.

### 2. Regional Performance Report
- Displays the number of engagements in each region.
- Summarizes target and actual metric values.
- Calculates regional achievement percentage.

### 3. Engine Performance Report
- Displays the engagements associated with each engine.
- Summarizes target and actual metric values.
- Calculates engine-wise achievement percentage.

## Calculation

Achievement Percentage = (Total Actual / Total Target) * 100

If the total target is zero or unavailable, the percentage is returned as NULL.

## Database Tables Used

- clients
- countries
- regions
- engagements
- metrics
- incidents
- engines
- engagement_engines

## Execution
1. Open the Captiv PostgreSQL database in pgAdmin.
2. Open Query Tool.
3. Execute each report query from `database/performance_reports.sql`.
4. Verify the result grid for each report.

## Note
Engine performance is calculated by associating an engagement's metrics with every engine assigned to that engagement through `engagement_engines`.
