USE cyber_shield;

-- Q1. Complaint volume by status.
SELECT status, COUNT(*) AS complaint_count
FROM complaints
GROUP BY status
ORDER BY complaint_count DESC, status;

-- Q2. Complaint volume by cybercrime category.
SELECT crime_type, COUNT(*) AS complaint_count
FROM complaints
GROUP BY crime_type
ORDER BY complaint_count DESC, crime_type;

-- Q3. Reports received each month.
SELECT DATE_FORMAT(reported_at, '%Y-%m') AS report_month,
       COUNT(*) AS complaint_count
FROM complaints
GROUP BY DATE_FORMAT(reported_at, '%Y-%m')
ORDER BY report_month;

-- Q4. Assigned and unassigned case totals.
SELECT
    COUNT(*) AS total_complaints,
    SUM(investigator_id IS NOT NULL) AS assigned_complaints,
    SUM(investigator_id IS NULL) AS unassigned_complaints
FROM complaints;

-- Q5. Investigator workload, including investigators with no assigned cases.
SELECT
    i.investigator_id,
    i.full_name,
    COUNT(c.complaint_id) AS total_cases,
    SUM(CASE
        WHEN c.status IN ('Submitted', 'Under Review', 'In Progress') THEN 1
        ELSE 0
    END) AS open_cases
FROM investigators AS i
LEFT JOIN complaints AS c ON c.investigator_id = i.investigator_id
GROUP BY i.investigator_id, i.full_name
ORDER BY open_cases DESC, total_cases DESC, i.full_name;

-- Q6. Average elapsed days for resolved or closed complaints.
SELECT ROUND(AVG(DATEDIFF(resolved_at, reported_at)), 2) AS average_resolution_days
FROM complaints
WHERE status IN ('Resolved', 'Closed')
  AND resolved_at IS NOT NULL;

-- Q7. Ten most recently reported complaints with reporter and investigator names.
SELECT
    c.complaint_id,
    c.title,
    c.crime_type,
    c.status,
    c.reported_at,
    u.full_name AS reporter,
    i.full_name AS investigator
FROM complaints AS c
JOIN users AS u ON u.user_id = c.user_id
LEFT JOIN investigators AS i ON i.investigator_id = c.investigator_id
ORDER BY c.reported_at DESC
LIMIT 10;

-- Q8. Recent feedback with the associated reporter and complaint.
SELECT
    f.feedback_id,
    f.rating,
    f.comment,
    f.submitted_at,
    u.full_name AS reporter,
    c.complaint_id,
    c.title
FROM feedback AS f
JOIN users AS u ON u.user_id = f.user_id
JOIN complaints AS c ON c.complaint_id = f.complaint_id
ORDER BY f.submitted_at DESC;

-- Q9. Feedback response count by score.
SELECT rating, COUNT(*) AS response_count
FROM feedback
GROUP BY rating
ORDER BY rating DESC;

-- Q10. Reporters with more than one complaint.
SELECT
    u.user_id,
    u.full_name,
    COUNT(c.complaint_id) AS complaint_count
FROM users AS u
JOIN complaints AS c ON c.user_id = u.user_id
GROUP BY u.user_id, u.full_name
HAVING COUNT(c.complaint_id) > 1
ORDER BY complaint_count DESC, u.full_name;

-- Q11. Case details using joins rather than per-row nested lookups.
SELECT
    c.complaint_id,
    c.title,
    c.crime_type,
    c.status,
    c.reported_at,
    u.full_name AS reporter,
    i.full_name AS investigator
FROM complaints AS c
JOIN users AS u ON u.user_id = c.user_id
LEFT JOIN investigators AS i ON i.investigator_id = c.investigator_id
ORDER BY c.complaint_id;

-- Q12. Average resolution time by cybercrime category.
SELECT
    crime_type,
    COUNT(*) AS resolved_complaints,
    ROUND(AVG(DATEDIFF(resolved_at, reported_at)), 2) AS average_resolution_days
FROM complaints
WHERE status IN ('Resolved', 'Closed')
  AND resolved_at IS NOT NULL
GROUP BY crime_type
ORDER BY average_resolution_days, crime_type;

-- Q13. Investigators who have not been assigned any complaints.
SELECT i.investigator_id, i.full_name
FROM investigators AS i
LEFT JOIN complaints AS c ON c.investigator_id = i.investigator_id
GROUP BY i.investigator_id, i.full_name
HAVING COUNT(c.complaint_id) = 0
ORDER BY i.full_name;

-- Q14. Investigators with an average feedback rating of at least four.
SELECT
    i.investigator_id,
    i.full_name,
    COUNT(f.feedback_id) AS feedback_count,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM investigators AS i
JOIN complaints AS c ON c.investigator_id = i.investigator_id
JOIN feedback AS f ON f.complaint_id = c.complaint_id
GROUP BY i.investigator_id, i.full_name
HAVING AVG(f.rating) >= 4
ORDER BY average_rating DESC, i.full_name;
