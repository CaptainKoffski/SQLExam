-- Task 4: Fix the broken JOIN
--
-- The query below is supposed to show:
--   - user name
--   - total amount of orders that were successfully paid
--
-- But the query is broken. Fix it.
--
-- Hints:
--   - The JOIN on payments is incomplete.
--   - You need to filter by payments.status = 'success'.

-- Broken query:
-- SELECT u.name, SUM(o.amount) AS total_amount
-- FROM users u
-- JOIN orders o ON o.user_id = u.id
-- JOIN payments p
-- WHERE p.status = 'success';

-- TODO: rewrite this query so that it works correctly
