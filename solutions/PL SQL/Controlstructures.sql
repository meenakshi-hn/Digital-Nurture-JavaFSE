SET SERVEROUTPUT ON;
SET SERVEROUTPUT ON;

DECLARE
    CURSOR c_customers IS
        SELECT c.CustomerID, c.DOB, l.LoanID, l.InterestRate
        FROM Customers c
        JOIN Loans l
        ON c.CustomerID = l.CustomerID;

    v_age NUMBER;
BEGIN
    FOR rec IN c_customers LOOP

        v_age := FLOOR(MONTHS_BETWEEN(SYSDATE, rec.DOB) / 12);

        IF v_age > 60 THEN
            UPDATE Loans
            SET InterestRate = InterestRate - 1
            WHERE LoanID = rec.LoanID;

            DBMS_OUTPUT.PUT_LINE(
                'Loan updated for Customer ID: ' || rec.CustomerID
            );
        END IF;

    END LOOP;

    COMMIT;
END;
/



SET SERVEROUTPUT ON;

BEGIN

    FOR rec IN (
        SELECT CustomerID, Balance
        FROM Customers
    ) LOOP

        IF rec.Balance > 10000 THEN

            UPDATE Customers
            SET IsVIP = TRUE
            WHERE CustomerID = rec.CustomerID;

            DBMS_OUTPUT.PUT_LINE(
                'Customer ' || rec.CustomerID || ' promoted to VIP.'
            );

        END IF;

    END LOOP;

    COMMIT;

END;
/

SET SERVEROUTPUT ON;

BEGIN

    FOR rec IN (

        SELECT c.Name,
               l.LoanID,
               l.DueDate
        FROM Customers c
        JOIN Loans l
        ON c.CustomerID = l.CustomerID
        WHERE l.DueDate BETWEEN SYSDATE AND SYSDATE + 30

    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Reminder: Loan ' || rec.LoanID ||
            ' for customer ' || rec.Name ||
            ' is due on ' || rec.DueDate
        );

    END LOOP;

END;
/