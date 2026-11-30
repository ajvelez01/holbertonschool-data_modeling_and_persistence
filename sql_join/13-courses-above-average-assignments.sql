SELECT c.title AS course_title
FROM courses AS c
LEFT JOIN assignments AS a ON a.course_id = c.id
GROUP BY c.id, c.title
HAVING COUNT(a.id) > (
    SELECT AVG(total)
    FROM (
        SELECT COUNT(a2.id) AS total
        FROM courses AS c2
        INNER JOIN assignments AS a2 ON a2.course_id = c2.id
        GROUP BY c2.id
    )
)
ORDER BY c.title ASC;
