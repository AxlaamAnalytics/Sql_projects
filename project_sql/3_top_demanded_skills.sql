/*
Answer what the are the top skills based on salary?
-look at the average salary assocaited with each skill for data analyst postion 
-focuses on roles with specified salaries, regardles of location
-why? IT reveals how different skills impact salary levels for data analysts and 
help indentfy the most financially rewarding skills to acquire or improve 

 */

 select 
 skills,
 count(*) AS demandeds
 from 
 job_postings_fact
 INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
 inner JOIN  skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
 WHERE
 job_title_short = 'Data Analyst' AND
 job_work_from_home = TRUE
 GROUP BY
 skills
 ORDER BY
 demandeds DESC
 LIMIT 5;