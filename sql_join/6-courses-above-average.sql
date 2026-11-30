SELECT c.title AS course_title
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.id
GROUP BY c.id, c.title
HAVING COUNT(e.student_id) > (
    SELECT AVG(total)
    FROM (
        SELECT COUNT(e2.student_id) AS total
        FROM courses AS c2
        INNER JOIN enrollments AS e2 ON e2.course_id = c2.id
        GROUP BY c2.id
    )
)
ORDER BY c.title ASC;
