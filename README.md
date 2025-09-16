# Itroduction
📊 Data Analyst Job Market Project

🔍SQL queries you can check it here : [project_sql folder](project_sql)

# 📚Background 

The aim of this project is to explore the job market for Data Analyst roles, with a particular focus on remote opportunities. Using SQL queries, I analyzed job postings data to answer questions such as:

- What are the top-paying Data Analyst jobs?

- Which skills are required for these high-paying roles?

- What are the most in-demand skills in the market?

- Which skills have the strongest connection to higher salaries?

- And finally, which are the optimal skills that are both highly demanded and highly rewarding?

# 🛠️ Tools I used
- postgreSQL: Used as the primary database to store and manage the job posting data.

- Visual Studio Code (VS Code): The main development environment for writing and managing SQL queries and project files.

- Git & GitHub: Applied for version control, allowing for a structured and collaborative workflow by tracking changes and pushing updates to a remote repository.

## 🧠 Key Skills
- SQL: Wrote complex queries, including JOINs, CTEs (Common Table Expressions), filtering, and aggregation, to extract specific insights from the relational datasets.

- Data Analysis & Critical Thinking: Broke down high-level questions (e.g., “What skills are in high demand?”) into precise, measurable queries to derive meaningful conclusions.

- Data Storytelling: Translated technical query outputs into clear, narrative insights that directly answer practical career questions, making the findings accessible and useful for a non-technical audience.

# What I learned
## 1 What skills are required for the top-paying Data Analyst jobs?
This type of analysis provides a detailed look at which high-paying roles demand certain skills, helping job seekers understand which skills to develop to align with top salaries.

```
with top_paying_jobs AS (
SELECT 
job_id,
job_title,
job_title_short,
salary_year_avg,
name as company_name
FROM
job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
job_title_short = 'Data Analyst' AND 
job_location = 'Anywhere' and 
salary_year_avg is NOT NULL
)

SELECT 
top_paying_jobs.*,
skills
from top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
salary_year_avg DESC
```
## 2 What specific skills are required for the highest-paying Data Analyst jobs?
The query's purpose is to join job listings with skills data to provide a detailed look at which high-paying roles demand certain skills, helping job seekers understand which skills to develop that align with top salaries.
```

with top_paying_jobs AS (
SELECT 
job_id,
job_title,
job_title_short,
salary_year_avg,
name as company_name
FROM
job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
job_title_short = 'Data Analyst' AND 
job_location = 'Anywhere' and 
salary_year_avg is NOT NULL
)

SELECT 
top_paying_jobs.*,
skills
from top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
salary_year_avg DESC
```
## 3 What are the most in-demand skills for a remote Data Analyst?
The query focuses on demand (by counting the number of job postings with a specific skill), not salary. It filters for remote roles (job_work_from_home = TRUE) and then ranks the skills based on how often they appear in those job descriptions.

```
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
 ```
 ## 4 What skills are associated with the highest average salaries for remote Data Analyst jobs?
 This type of analysis is crucial because it goes beyond simple demand and directly connects specific skills to financial value. It helps job seekers understand which skills have the greatest impact on earning potential.

 ```
 select 
 skills,
 round(avg(salary_year_avg), 0) as avg_salary
 from 
 job_postings_fact
 INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
 inner JOIN  skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
 WHERE
 salary_year_avg is NOT NULL
 and job_work_from_home = TRUE
 and job_title_short = 'Data Analyst'
 GROUP BY
 skills
 ORDER BY
 avg_salary DESC
 LIMIT 25;
 ```

 ## 5  What are the most optimal skills to learn for remote Data Analyst roles, balancing both high demand and high average salary?

 This query is effective because it targets skills that offer the best combination of job security (high demand) and financial reward (high salary). The ORDER BY clause, which sorts by avg_salary first and then by demandeds, directly reflects this goal of finding the most valuable skills to acquire.

 ```
 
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
 ```
#  🔹Conculstions
✅ The top-paying Data Analyst jobs are concentrated in remote positions, offering flexibility and strong salaries.  
✅ SQL, Python, and Tableau/Power BI stand out as must-have skills across both high pay and high demand categories.
✅ Some specialized skills (e.g., advanced Python libraries, cloud tools) command higher salaries, even if they appear in fewer job postings.   
✅ To be most competitive, aspiring analysts should:

Learn SQL deeply (data wrangling & queries).

Gain strong data visualization skills (Power BI/Tableau).

Strengthen Python for data analysis & automation.

Explore cloud platforms (AWS, Azure, GCP) for an edge.

In short: The optimal career strategy is mastering a mix of high-demand foundational skills (SQL, Excel, visualization) and high-paying advanced skills (Python, Cloud, Machine Learning basics).

✨ This project is a step towards understanding the real job market for Data Analysts through data. It not only helps me grow my SQL skills but also provides practical insights for anyone interested in the field.

### Closing thoughts
This project was a valuable journey that went beyond just writing SQL code. It taught me how to use data to answer real-world questions and provided me with a clear roadmap for my own career as a data analyst.

What I Learned
Translating Questions into Queries: The most important lesson was learning to break down a broad question like "What skills are most valuable?" into specific, measurable SQL queries. This process of critical thinking and problem-solving is fundamental to data analysis.

Advanced SQL Techniques: I gained hands-on experience with complex SQL concepts like Common Table Expressions (CTEs) and multiple JOIN statements to combine data from different tables.

Project Management with Git: Using Git and GitHub taught me the importance of version control and maintaining a clean, well-documented project.

The Power of Data Storytelling: I learned that raw data is only useful when you can turn it into a compelling story. The project's final conclusion demonstrates how to translate technical results into actionable insights for a clear audience.