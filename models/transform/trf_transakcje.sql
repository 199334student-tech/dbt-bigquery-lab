
SELECT *
FROM {{ source('raw_parquet', 'raw_transakcje') }}
