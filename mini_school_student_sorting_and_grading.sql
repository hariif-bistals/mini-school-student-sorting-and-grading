CREATE DATABASE Student1

GO

DROP TABLE IF EXISTS student_info

GO

CREATE TABLE student_info
(
student_id INT PRIMARY KEY,
first_name VARCHAR(20),
last_name VARCHAR(20),
dob_date DATE ,
dept_name CHAR(20),
exam_score INT NOT NULL
)

GO


INSERT INTO student_info(student_id, first_name, last_name, dob_date, dept_name, exam_score) VALUES
	( 001, 'ALANI', 'ADELEYE', '2010-01-01', 'Commrcial', 81),
	( 002, 'AJANI', 'AKINTOLA', '2008-07-20', 'Commrcial', 78),
	( 003, 'JAMES', 'TAIWO', '2010-10-30', 'Arts', 69),
	( 004, 'AKANNI', 'AKINLEYE', '2010-07-01', 'Science', 54),
	( 005, 'ALEXIS', 'ARNOLD', '2010-09-13', 'Science',91),
	( 006, 'LEXIS', 'CHRIST', '2010-9-04', 'Arts', 48),
	( 007, 'ETHAN', 'ASHFIELD', '2010-02-28', 'Commrcial', 50)
	GO

SELECT
	*
FROM student_info

GO

DROP TABLE IF EXISTS school_fees

GO
CREATE TABLE school_fees
	(
	payment_id INT PRIMARY KEY  NOT NULL,
	student_id INT FOREIGN KEY 
	REFERENCES student_info(student_id) NOT NULL,
	first_name VARCHAR(20) NOT NULL,
	last_name VARCHAR(20) NOT NULL,
	dob_date DATE NOT NULL,
	dept_name CHAR(20) NOT NULL,
	payment_category VARCHAR(20) NOT NULL
	)
GO



INSERT INTO school_fees (student_id, first_name, last_name, dob_date, dept_name, payment_category, payment_id) VALUES
	( 001, 'ALANI', 'ADELEYE', '2010-01-01', 'Commrcial', 'Paid', '011'),
	( 002, 'AJANI', 'AKINTOLA', '2008-07-20', 'Commrcial', 'Unpaid', '012'),
	( 003, 'JAMES', 'TAIWO', '2010-10-30', 'Arts', 'Paid', '013'),
	( 004, 'AKANNI', 'AKINLEYE', '2010-07-01', 'Science', 'Unpaid', '014'),
	( 005, 'ALEXIS', 'ARNOLD', '2010-09-13', 'Science', 'Unpaid', '015'),
	( 006, 'LEXIS', 'CHRIST', '2010-9-04', 'Arts', 'Unpaid', '016'),
	( 007, 'ETHAN', 'ASHFIELD', '2010-02-28', 'Commrcial', 'Paid', '017')
GO


--====================================================
--THE WRONG WAY EVERYONE WILL WANNA TRY
--====================================================

SELECT
	sf.student_id,
	sf.payment_id,
	si.first_name,
	si.last_name,
	sf.payment_category,
	si.exam_score,
CASE
	WHEN sf.payment_category = 'Paid'
	THEN 'Cleared' 
	ELSE 'Debtor'
END AS student_fees_status_category,

CASE 

	WHEN si.exam_score >=80 
	THEN 'A1'
	WHEN si.exam_score >=70 AND si.exam_score < 80 
	THEN 'B2'
	WHEN  si.exam_score >= 60 AND si.exam_score < 70 
	THEN 'B3'
	WHEN si.exam_score >= 50  AND si.exam_score < 60
	THEN 'C4'
	ELSE 'D7'
END AS exam_score_grade,

CASE 
	WHEN exam_score_grade = 'A1'
	THEN 'Excellent'
	WHEN exam_score_grade = 'B2'
	THEN 'Very Good'
	WHEN exam_score_grade = 'B3'
	THEN 'Good'
	WHEN exam_score_grade = 'C4'
	THEN 'Mediocre'
	ELSE 'Fail'
END exam_grading
FROM school_fees sf
INNER JOIN student_info si
ON sf.student_id = si.student_id;

GO

SELECT
*
FROM school_fees



SELECT
	*
FROM student_info

--===========================================================
--THE TRUE SOLUTIONS 
--===========================================================
-- SOLVING CASE PROBLEM USING CTE 
--===========================================================
;WITH student_grades AS
(
    SELECT
        sf.student_id,
        sf.payment_id,
        si.first_name,
        si.last_name,
        sf.payment_category,
        si.exam_score,

        CASE
            WHEN sf.payment_category = 'Paid'
            THEN 'Cleared'
            ELSE 'Debtor'
        END AS student_fees_status_category,

        CASE
            WHEN si.exam_score >= 80
            THEN 'A1'

            WHEN si.exam_score >= 70 AND si.exam_score < 80
            THEN 'B2'

            WHEN si.exam_score >= 60 AND si.exam_score < 70
            THEN 'B3'

            WHEN si.exam_score >= 50 AND si.exam_score < 60
            THEN 'C4'

            ELSE 'D7'
        END AS exam_score_grade

    FROM school_fees sf

    INNER JOIN student_info si
        ON sf.student_id = si.student_id
)

SELECT
    *,
    CASE
        WHEN exam_score_grade = 'A1'
        THEN 'Excellent'

        WHEN exam_score_grade = 'B2'
        THEN 'Very good'

        WHEN exam_score_grade = 'B3'
        THEN 'Good'

        WHEN exam_score_grade = 'C4'
        THEN 'Mediocre'

        ELSE 'Fail'
    END AS exam_grading

FROM student_grades;

GO


--========================================================
--  SOLVING CASE PROBLEM USING SUBQUERY
--========================================================

SELECT
    student_grades.*,

    CASE
        WHEN exam_score_grade = 'A1'
        THEN 'Excellent'

        WHEN exam_score_grade = 'B2'
        THEN 'Very good'

        WHEN exam_score_grade = 'B3'
        THEN 'Good'

        WHEN exam_score_grade = 'C4'
        THEN 'Mediocre'

        ELSE 'Fail'
    END AS exam_grading

FROM
(
    SELECT
        sf.student_id,
        sf.payment_id,
        si.first_name,
        si.last_name,
        sf.payment_category,
        si.exam_score,

        CASE
            WHEN sf.payment_category = 'Paid'
            THEN 'Cleared'
            ELSE 'Debtor'
        END AS student_fees_status_category,

        CASE
            WHEN si.exam_score >= 80 THEN 'A1'
            WHEN si.exam_score >= 70 AND si.exam_score < 80 THEN 'B2'
            WHEN si.exam_score >= 60 AND si.exam_score < 70 THEN 'B3'
            WHEN si.exam_score >= 50 AND si.exam_score < 60 THEN 'C4'
            ELSE 'D7'
        END AS exam_score_grade

    FROM school_fees sf

    INNER JOIN student_info si
        ON sf.student_id = si.student_id

) AS student_grades;

GO



--============================================================
--SORTING OF RESULT THE NORMAL WAY EVERYONE WILL WANNA TRY
--=============================================================


SELECT
    student_grades.*,

    CASE
        WHEN exam_score_grade = 'A1'
        THEN 'Excellent'

        WHEN exam_score_grade = 'B2'
        THEN 'Very good'

        WHEN exam_score_grade = 'B3'
        THEN 'Good'

        WHEN exam_score_grade = 'C4'
        THEN 'Mediocre'

        ELSE 'Fail'
    END AS exam_grading,

    CASE
        WHEN exam_score_grade IN ('A1', 'B2', 'B3')
        THEN 'Promoted'
        ELSE 'Repeated'
    END AS student_academic_status

FROM
(
    SELECT
        sf.student_id,
        sf.payment_id,
        si.first_name,
        si.last_name,
        sf.payment_category,
        si.exam_score,

        CASE
            WHEN sf.payment_category = 'Paid'
            THEN 'Cleared'
            ELSE 'Debtor'
        END AS student_fees_status_category,

        CASE
            WHEN si.exam_score >= 80 THEN 'A1'
            WHEN si.exam_score >= 70 AND si.exam_score < 80 THEN 'B2'
            WHEN si.exam_score >= 60 AND si.exam_score < 70 THEN 'B3'
            WHEN si.exam_score >= 50 AND si.exam_score < 60 THEN 'C4'
            ELSE 'D7'
        END AS exam_score_grade

    FROM school_fees sf

    INNER JOIN student_info si
        ON sf.student_id = si.student_id

) AS student_grades;

GO

