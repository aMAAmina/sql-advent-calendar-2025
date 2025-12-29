-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_messages AS(
  SELECT 
    sender_id,
    DATE(sent_at) AS day,
    COUNT(message_id) AS daily_mess
  FROM
    npn_messages
  GROUP BY sender_id, DATE(sent_at)
),
daily_high_scores AS (
  SELECT
    day,
    MAX(daily_mess) AS max_daily_mess
  FROM 
    daily_messages
  GROUP BY day
)
SELECT 
  u.user_name,
  d.daily_mess,
  d.day
FROM 
  daily_messages d
JOIN daily_high_scores dh
  ON d.day = dh.day
  AND d.daily_mess = dh.max_daily_mess
JOIN npn_users u
  ON u.user_id = d.sender_id
