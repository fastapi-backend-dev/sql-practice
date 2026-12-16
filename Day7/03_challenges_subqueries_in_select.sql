-- Challenge 1
-- Show all the payments together with how much the payment amount is below
-- the maximum payment amount.
SELECT
	amount AS actual_payment,
	(SELECT MAX(amount) FROM payment) AS max_payment_amount,
	(SELECT MAX(amount) FROM payment) - amount AS difference
FROM
	payment;