-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH First_Last AS(
  SELECT
    subject,
    MIN(quiz_date) AS FIRST_record_date,
    MAX(quiz_DATE) AS LAst_record_date
  FROM
    daily_quiz_scores
  GROUP BY subject
) 
  SELECT 
    f.subject,
    d.quiz_date,
    d.score
  FROM
    First_Last f
  JOIN
     daily_quiz_scores d
  ON f.subject = d.subject
  WHERE d.quiz_date = f.FIRST_record_date OR d.quiz_date = f.LAST_record_date
