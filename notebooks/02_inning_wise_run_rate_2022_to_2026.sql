CREATE OR REPLACE TABLE workspace.ipl.ipl_deliveries AS
SELECT * 
FROM read_files("/Volumes/workspace/ipl/ipl_cricket/all_matches.csv",
    format=>"csv",
    header=>true
);

DESCRIBE TABLE workspace.ipl.ipl_deliveries;

SELECT
    match_id,
    start_date,
    innings,
    runs_off_bat,
    extras,
    wides,
    noballs
FROM workspace.ipl.ipl_deliveries
LIMIT 10;


SELECT 
    YEAR(TO_DATE(start_date)) AS season_year,
    COUNT(DISTINCT match_id) as matches,
    MIN(TO_DATE(start_date)) AS first_match_date,
    MAX(TO_DATE(start_date)) AS last_match_date
FROM workspace.ipl.ipl_deliveries
GROUP BY YEAR(TO_DATE(start_date))
ORDER BY season_year;


-- Rn rate according season and innings
WITH cleaned AS (
    SELECT
        match_id,
        YEAR(TO_DATE(start_date)) AS season_year,
        TRY_CAST(innings AS INT) AS innings_no, 
        COALESCE(TRY_CAST(runs_off_bat AS DOUBLE), 0.0) 
            + COALESCE(TRY_CAST(extras AS DOUBLE), 0.0) AS team_runs,
    CASE
        WHEN COALESCE(TRY_CAST(wides AS DOUBLE), 0.0) = 0
            AND COALESCE(TRY_CAST(noballs AS DOUBLE), 0.0) = 0
            THEN 1
            ELSE 0
        END AS legal_ball
    FROM workspace.ipl.ipl_deliveries
),
filtered AS (
    SELECT *
    FROM cleaned
    WHERE season_year BETWEEN 2022 AND 2026
        AND innings_no IN (1, 2)
)

SELECT 
    season_year,
    innings_no,
    CASE
        WHEN innings_no = 1 THEN '1st innings'
        WHEN innings_no = 2 THEN '2nd innings'
    END AS innings_label,
    COUNT(DISTINCT match_id) AS matches,
    SUM(team_runs) AS total_runs,
    SUM(legal_ball) AS total_balls,
    ROUND(6.0 * SUm(team_runs) / SUM(legal_ball), 2) AS run_rate
FROM filtered
GROUP BY season_year, innings_no
HAVING SUM(legal_ball) > 0
ORDER BY season_year, innings_no;


-- side by side comparison
WITH cleaned AS (
    SELECT
        match_id,
        YEAR(TO_DATE(start_date)) AS season_year,
        TRY_CAST(innings AS INT) AS innings_no,
        COALESCE(TRY_CAST(runs_off_bat AS DOUBLE), 0.0)
            + COALESCE(TRY_CAST(extras AS DOUBLE), 0.0) AS team_runs,
        CASE
            WHEN COALESCE(TRY_CAST(wides AS DOUBLE), 0.0) = 0
                AND COALESCE(TRY_CAST(noballs AS DOUBLE), 0.0) = 0
            THEN 1 ELSE 0
        END AS legal_ball
    FROM workspace.ipl.ipl_deliveries
),

filtered AS (
    SELECT *
    FROM cleaned
    WHERE season_year BETWEEN 2022 AND 2026
),

season_totals AS (
    SELECT
        season_year,
        SUM(CASE WHEN innings_no = 1 THEN team_runs ELSE 0 END) AS first_runs,
        SUM(CASE WHEN innings_no = 1 THEN legal_ball ELSE 0 END) AS first_legal_balls,
        COUNT(DISTINCT CASE WHEN innings_no = 1 THEN match_id END) AS first_innings_matches,
        SUM(CASE WHEN innings_no = 2 THEN team_runs ELSE 0 END) AS second_runs,
        SUM(CASE WHEN innings_no = 2 THEN legal_ball ELSE 0 END) AS second_legal_balls,
        COUNT(DISTINCT CASE WHEN innings_no = 2 THEN match_id END) AS second_innings_matches
    FROM filtered
    GROUP BY season_year
),

rates AS (
    SELECT
        season_year,
        first_innings_matches,
        second_innings_matches,
        first_runs,
        first_legal_balls,
        second_runs,
        second_legal_balls,
        CASE WHEN first_legal_balls > 0
            THEN ROUND(6.0 * first_runs / first_legal_balls, 2)
        END AS first_innings_run_rate,
        CASE WHEN second_legal_balls > 0
            THEN ROUND(6.0 * second_runs / second_legal_balls, 2)
        END AS second_innings_run_rate
        
    FROM season_totals
)

SELECT
    season_year,
    first_innings_matches,
    second_innings_matches,
    first_innings_run_rate,
    second_innings_run_rate,
    ROUND(second_innings_run_rate -  first_innings_run_rate, 2) AS second_minus_first
FROM rates
ORDER BY season_year;
 























