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

select distinct subject, FIRST_VALUE(score) over w first_score, 
LAST_VALUE(score) over w last_score
FROM daily_quiz_scores WINDOW w as (partition by subject order by quiz_date
range between unbounded preceding and unbounded FOLLOWING)


-- select subject, max(score), min(score) from daily_quiz_scores
-- group by subject
