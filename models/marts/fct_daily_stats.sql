WITH repositories AS (
    SELECT * FROM {{ ref('stg_repositories') }}
),

daily_stats AS (
    SELECT
        COUNT(*) AS repo_count,
        SUM(forks) AS total_forks,
    FROM repositories
)

SELECT * FROM daily_stats