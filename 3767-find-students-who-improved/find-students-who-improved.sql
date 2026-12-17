
WITH RankedScores AS (
    SELECT
        student_id,
        subject,
        score,
        exam_date,

        ROW_NUMBER() OVER (
            PARTITION BY student_id, subject
            ORDER BY exam_date ASC
        ) AS first_rank,

        ROW_NUMBER() OVER (
            PARTITION BY student_id, subject
            ORDER BY exam_date DESC
        ) AS last_rank

    FROM Scores
),

StudentScores AS (
    SELECT
        student_id,
        subject,

        MAX(CASE
            WHEN first_rank = 1 THEN score
        END) AS first_score,

        MAX(CASE
            WHEN last_rank = 1 THEN score
        END) AS latest_score,

        COUNT(*) AS total_exams

    FROM RankedScores
    GROUP BY student_id, subject
)

SELECT
    student_id,
    subject,
    first_score,
    latest_score
FROM StudentScores
WHERE total_exams >= 2
AND latest_score > first_score
ORDER BY student_id ASC, subject ASC;
