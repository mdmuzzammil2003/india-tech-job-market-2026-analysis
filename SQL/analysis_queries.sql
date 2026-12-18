-- data base creation
CREATE DATABASE Job_market_project;
use Job_market_project;

select * from jobs_data;

SET autocommit = 1;

-- Q1 — Role category demand
SELECT role_category, COUNT(*) AS total_jobs
FROM jobs_data
GROUP BY role_category
ORDER BY total_jobs DESC;

-- Q2 — City concentration: number of jobs city wise
SELECT primary_city, COUNT(*) AS jobs
FROM jobs_data
GROUP BY primary_city
ORDER BY jobs DESC
LIMIT 10;

-- Q3 — Salary by experience tier (using salary_midpoint_lpa > 0)
SELECT experience_tier,
       COUNT(*) AS jobs,
       ROUND(AVG(salary_midpoint_lpa), 1) AS avg_salary,
       ROUND(MIN(salary_midpoint_lpa), 1) AS min_salary,
       ROUND(MAX(salary_midpoint_lpa), 1) AS max_salary
FROM jobs_data
WHERE salary_midpoint_lpa BETWEEN 1 AND 100
GROUP BY experience_tier
ORDER BY avg_salary DESC;

-- Q3: in this question we have one inconsistency that is solved by the below query
SELECT job_id, job_title, company_name, salary_raw, salary_min_lpa, salary_max_lpa, salary_midpoint_lpa
FROM jobs_data
WHERE experience_tier = 'Junior (0-2 Yrs)' AND salary_midpoint_lpa > 100;

-- Q4 — Salary by role category
SELECT role_category,
       COUNT(*) AS jobs_with_salary,
       ROUND(AVG(salary_midpoint_lpa), 1) AS avg_salary
FROM jobs_data
WHERE salary_midpoint_lpa BETWEEN 1 AND 100
GROUP BY role_category
ORDER BY avg_salary DESC;

-- Q5 — Remote vs onsite salary

SELECT work_mode,
       COUNT(*) AS jobs,
       ROUND(AVG(salary_midpoint_lpa), 1) AS avg_salary
FROM jobs_data
WHERE salary_midpoint_lpa BETWEEN 1 AND 100
GROUP BY work_mode;

-- Q5: more specific 
SELECT work_mode, experience_tier, COUNT(*) AS jobs, ROUND(AVG(salary_midpoint_lpa), 1) AS avg_salary
FROM jobs_data
WHERE salary_midpoint_lpa BETWEEN 1 AND 100
GROUP BY work_mode, experience_tier
ORDER BY work_mode, avg_salary DESC;

-- Q6 — Skill disclosure rate by role (uses your 547 blank skills) (might be not accurate)
SELECT role_category,
       COUNT(*) AS total_jobs,
       COUNT(skills_required) AS jobs_with_skills,
       ROUND(100.0 * COUNT(skills_required) / COUNT(*), 1) AS disclosure_pct
FROM jobs_data
GROUP BY role_category
ORDER BY disclosure_pct ASC;



-- Q7 — Fresher-friendly salary
SELECT is_fresher_friendly,
       COUNT(*) AS jobs,
       ROUND(AVG(salary_midpoint_lpa), 1) AS avg_salary
FROM jobs_data
WHERE salary_midpoint_lpa BETWEEN 1 AND 100
GROUP BY is_fresher_friendly;



-- Q8 — Unpaid roles by category
SELECT role_category, COUNT(*) AS unpaid_jobs
FROM jobs_data
WHERE is_unpaid = 1
GROUP BY role_category
ORDER BY unpaid_jobs DESC;

-- Q9 — Company size vs salary
SELECT company_size_bucket,
       COUNT(*) AS jobs,
       ROUND(AVG(salary_midpoint_lpa), 1) AS avg_salary
FROM jobs_data
WHERE salary_midpoint_lpa BETWEEN 1 AND 100
GROUP BY company_size_bucket
ORDER BY avg_salary DESC;

-- Q10 — Recent mass hiring companies
SELECT company_name, COUNT(*) AS recent_postings
FROM jobs_data
WHERE days_since_posted <= 30
GROUP BY company_name
HAVING COUNT(*) >= 5
ORDER BY recent_postings DESC
LIMIT 15;

-- tell how many rows have usable salary
SELECT 
  COUNT(*) AS total_rows,
  SUM(salary_midpoint_lpa > 0) AS rows_with_salary,
  SUM(salary_midpoint_lpa = 0) AS rows_zero_salary,
  SUM(salary_midpoint_lpa IS NULL) AS rows_null_salary,
  SUM(skills_required IS NULL) AS skills_null,
  SUM(experience_min_yrs IS NULL) AS exp_null
FROM jobs_data;

-- check Check the 455 exp_null vs 373 expected
SELECT COUNT(*) FROM jobs_data WHERE experience_min_yrs IS NULL;









