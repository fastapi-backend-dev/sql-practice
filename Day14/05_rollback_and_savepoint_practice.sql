SELECT * FROM acc_balance;



BEGIN;

UPDATE acc_balance
SET amount = amount - 100
WHERE id = 2;

SAVEPOINT s1;

DELETE FROM acc_balance
WHERE id = 1;

ROLLBACK TO SAVEPOINT s1;

COMMIT;