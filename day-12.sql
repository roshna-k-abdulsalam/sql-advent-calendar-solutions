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

with c1 as (select message_id, user_name, date(sent_at) as sent_at
from npn_users u, npn_messages m
WHERE u.user_id = m.sender_id),
c2 as (select user_name, sent_at, count(message_id) message_count from c1
GROUP by user_name, sent_at),
c3 as (select user_name, sent_at, 
dense_rank() over (PARTITION by sent_at order by  message_count desc) as rank
from c2) 
select sent_at, 
STRING_AGG(user_name, ' , ') as active_user
from c3 WHERE rank = 1 group by sent_at
