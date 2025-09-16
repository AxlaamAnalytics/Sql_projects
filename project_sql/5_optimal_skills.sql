/*
Answer: what are the most optimal skills to learn(aka it's high demand and a high-paying  skills)
-identify the skills in high demand and assiciated with high average salaries for data analyst roles?
-concentrate the on remote postion with specification salaries?
-why? targets skills that after job secureties (high demand) and high salaries
after strateging the insights for career development in data analyst
*/

with skills_demanded as (
 select 
  skills_dim.skill_id,
  skills_dim.skills,
 count(skills_job_dim.job_id) AS demandeds
 from 
 job_postings_fact
 INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
 inner JOIN  skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
 WHERE
 job_title_short = 'Data Analyst' AND
 job_work_from_home = TRUE
  and salary_year_avg is NOT NULL
 GROUP BY
 skills_dim.skill_id

), average_salaries as (
    
 select 
 skills_job_dim.skill_id,
 round(avg(job_postings_fact.salary_year_avg), 0) as avg_salary
 from 
 job_postings_fact
 INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
 inner JOIN  skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
 WHERE
 salary_year_avg is NOT NULL
 and job_work_from_home = TRUE
 and job_title_short = 'Data Analyst'
 GROUP BY
 skills_job_dim.skill_id
)

select
skills_demanded.skill_id,
skills_demanded.skills,
demandeds,
avg_salary
from
skills_demanded
inner JOIN average_salaries on skills_demanded.skill_id = average_salaries.skill_id
ORDER BY
 avg_salary DESC,
 demandeds DESC
 LIMIT 5 