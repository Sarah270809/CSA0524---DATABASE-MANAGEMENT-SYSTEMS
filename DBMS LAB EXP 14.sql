USE dbms_lab;

-- Remove old functions if they exist
DROP FUNCTION IF EXISTS While_Program;
DROP FUNCTION IF EXISTS Repeat_Program;

DELIMITER //

-- Q1. WHILE loop: Build a string until x becomes greater than 5
CREATE FUNCTION While_Program()
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    DECLARE x INT DEFAULT 1;
    DECLARE result_string VARCHAR(100) DEFAULT '';

    WHILE x <= 5 DO
        SET result_string = CONCAT(result_string, x, ' ');
        SET x = x + 1;
    END WHILE;

    RETURN result_string;
END //

-- Q2. REPEAT loop: Repeat until income is at least 4000
CREATE FUNCTION Repeat_Program()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE income INT DEFAULT 1000;

    REPEAT
        SET income = income + 1000;
    UNTIL income >= 4000
    END REPEAT;

    RETURN income;
END //

DELIMITER ;

-- Display WHILE loop result
SELECT While_Program() AS While_Result;

-- Display REPEAT loop result
SELECT Repeat_Program() AS Repeat_Result;