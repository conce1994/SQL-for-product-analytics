-- Explanation:
-- In real data, "missing" text can show up in different ways.
-- Sometimes the value is NULL (nothing was saved).
-- Other times the value exists but is just empty or full of spaces.
-- TRIM() removes spaces, so values like '   ' turn into ''.
-- Checking for '' lets us catch those space-only values.

SELECT *
FROM users
WHERE email IS NULL
   OR TRIM(email) = '';
