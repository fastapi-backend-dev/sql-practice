SELECT * FROM acc_balance;


CREATE PROCEDURE sp_transfer(transfer_amt INT, sender_id INT, recipient_id INT)
LANGUAGE plpgsql
AS
$$
BEGIN
-- Add balance
UPDATE acc_balance
SET amount = amount + transfer_amt
WHERE id = recipient_id;
-- Subtract balance
UPDATE acc_balance
SET amount = amount - transfer_amt
WHERE id = sender_id;
COMMIT;
END;
$$


CALL sp_transfer(500, 1, 2);