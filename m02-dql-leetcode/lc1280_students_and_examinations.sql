-- LeetCode 1280: Students and Examinations
-- Core Pattern: CROSS JOIN 生成全量笛卡尔积骨架 + LEFT JOIN 挂接明细 + COUNT(右表列)
-- Key Pitfall: 必须用 COUNT(Examinations.student_id) 而非 COUNT(*)，否则未参加考试的 NULL 行会被错算为 1

SELECT
    Students.student_id,
    Students.student_name,
    Subjects.subject_name,
    COUNT(Examinations.student_id) AS attended_exams
FROM Students
CROSS JOIN Subjects
LEFT JOIN Examinations
    ON Students.student_id = Examinations.student_id
    AND Subjects.subject_name = Examinations.subject_name
GROUP BY
    Students.student_id,
    Students.student_name,
    Subjects.subject_name
ORDER BY
    Students.student_id,
    Subjects.subject_name;
