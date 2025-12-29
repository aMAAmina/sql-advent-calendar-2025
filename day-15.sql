-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

WITH previous_day_log AS (
  SELECT
    log_date,
    mischief_score
  FROM
    grinch_mischief_log
)
SELECT
  t.log_date,
  t.mischief_score,
  (t.mischief_score - p.mischief_score) AS score_var
FROM 
  previous_day_log p
JOIN
  grinch_mischief_log t
WHERE 
  DATE(t.log_date) = DATE(p.log_date, '+1 day')
