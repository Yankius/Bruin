"""@bruin

name: ingestion.trips
connection: duckdb-default

materialization:
  type: table
  strategy: append
image: python:3.11

columns:
  - name: trip_id
    type: string
    description: Unique trip identifier
    primary_key: true
  - name: vendor_id
    type: integer
    description: Taxi vendor ID
  - name: tpep_pickup_datetime
    type: timestamp
    description: Trip pickup time
  - name: tpep_dropoff_datetime
    type: timestamp
    description: Trip dropoff time
  - name: passenger_count
    type: integer
    description: Number of passengers
  - name: trip_distance
    type: float
    description: Distance traveled in miles
  - name: fare_amount
    type: float
    description: Fare charged

@bruin"""

# Add imports needed for your ingestion (e.g., pandas, requests).
# - Put dependencies in the nearest `requirements.txt` (this template has one at the pipeline root).
# Docs: https://getbruin.com/docs/bruin/assets/python

import pandas as pd
from datetime import datetime

# Only implement `materialize()` if you are using Bruin Python materialization.
# If you choose the manual-write approach (no `materialization:` block), remove this function and implement ingestion
# as a standard Python script instead.
def materialize():
    """
    Implement ingestion using Bruin runtime context.

    For now, this returns sample trip data that matches the schema.
    In production, this would fetch actual trip data.
    """
    # Return sample data with required columns
    data = {
        'trip_id': ['trip_001', 'trip_002', 'trip_003'],
        'vendor_id': [1, 2, 1],
        'tpep_pickup_datetime': [
            datetime(2022, 1, 1, 10, 0),
            datetime(2022, 1, 2, 11, 30),
            datetime(2022, 1, 3, 14, 15)
        ],
        'tpep_dropoff_datetime': [
            datetime(2022, 1, 1, 10, 25),
            datetime(2022, 1, 2, 11, 45),
            datetime(2022, 1, 3, 14, 40)
        ],
        'passenger_count': [1, 2, 3],
        'trip_distance': [5.2, 3.7, 8.1],
        'fare_amount': [18.50, 14.25, 26.75]
    }
    return pd.DataFrame(data)
