-- 1-mashq
WITH exam_scores AS (
    SELECT 
        student_id,
        exam_id,
        score,
        MAX(score) OVER (PARTITION BY exam_id) AS max_score,
        MIN(score) OVER (PARTITION BY exam_id) AS min_score
    FROM exam
)
SELECT DISTINCT s.student_id, s.student_name
FROM student s
JOIN exam_scores e ON s.student_id = e.student_id
WHERE e.score < e.max_score 
  AND e.score > e.min_score
GROUP BY s.student_id, s.student_name
HAVING COUNT(DISTINCT e.exam_id) = (SELECT COUNT(DISTINCT exam_id) FROM exam);
-- 2-mashq
CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
    DECLARE result INT;
    SET N = N - 1;
    SELECT DISTINCT salary INTO result
    FROM employees
    ORDER BY salary DESC
    LIMIT N, 1;
    RETURN result;
END;
-- 3-mashq
WITH RECURSIVE employee_hierarchy AS (
    SELECT id, name, manager_id, 0 AS level
    FROM employees
    WHERE manager_id IS NULL
    UNION ALL
    SELECT e.id, e.name, e.manager_id, eh.level + 1
    FROM employees e
    JOIN employee_hierarchy eh ON e.manager_id = eh.id
)
SELECT id, name, manager_id, level
FROM employee_hierarchy
ORDER BY level, id;
