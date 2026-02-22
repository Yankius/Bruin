/* @bruin

# Docs:
# - SQL assets: https://getbruin.com/docs/bruin/assets/sql
# - Materialization: https://getbruin.com/docs/bruin/assets/materialization
# - Quality checks: https://getbruin.com/docs/bruin/quality/available_checks

# Set the asset name (recommended: reports.trips_report).
name: reports.trips_report

# Set platform type.
# Docs: https://getbruin.com/docs/bruin/assets/sql
# suggested type: duckdb.sql
type: duckdb.sql

# Declare dependency on the staging asset(s) this report reads from.
depends:
  - staging.trips

# Choose materialization strategy.
# For reports, `time_interval` is a good choice to rebuild only the relevant time window.
# Important: Use the same `incremental_key` as staging (e.g., pickup_datetime) for consistency.
materialization:
  type: table
  # suggested strategy: time_interval
  strategy: create+replace

# Define report columns + primary key(s) at your chosen level of aggregation.
columns:
  - name: pickup_date
    type: date
    description: Date of the trip (for aggregation)
    primary_key: true
  - name: payment_type
    type: string
    description: Payment type (dimension)
    primary_key: true
  - name: trip_count
    type: bigint
    description: Number of trips on this date/payment type
    checks:
      - name: non_negative
  - name: avg_trip_distance
    type: float
    description: Average distance traveled
  - name: total_fare
    type: float
    description: Total fare amount
    checks:
      - name: non_negative

@bruin */

-- Purpose of reports:
-- - Aggregate staging data for dashboards and analytics
-- Required Bruin concepts:
-- - Filter using `{{ start_datetime }}` / `{{ end_datetime }}` for incremental runs
-- - GROUP BY your dimension + date columns

SELECT 
    CAST(pickup_datetime AS DATE) AS pickup_date,
    payment_type,
    COUNT(*) AS trip_count,
    AVG(trip_distance) AS avg_trip_distance,
    SUM(fare_amount) AS total_fare
FROM staging.trips
WHERE pickup_datetime >= '{{ start_datetime }}'
  AND pickup_datetime < '{{ end_datetime }}'
GROUP BY pickup_date, payment_type
