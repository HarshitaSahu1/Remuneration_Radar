

----------------------------------------------------------------REMUNERATION_RADAR------------------------------------------------------

select * from Remuneration_Radar


---------Any columns having nulls 

select * from Remuneration_Radar
where Company_Name is null or
Job_Title is null or
Salaries_Reported is null or 
[Location] is null or
Salary is null


------ creating a new salary numeric column

Alter Table Remuneration_Radar
Drop column salary_numeric 

Alter Table Remuneration_Radar
add salary_numeric bigint


Update Remuneration_Radar 
set salary_numeric = cast(floor(convert(float,Salary))as int)

----- avg_salary per job title

Select avg(salary_numeric)as avg_salary,Job_Title,[Location] from Remuneration_Radar
group by Job_Title,[Location]
order by avg_salary

---- which job title having high paying salary 

select max(salary_numeric)as max_salries,rank() over(order by max(salary_numeric) desc) as salaries_rank , job_title from Remuneration_Radar
group by Job_Title

select * from Remuneration_Radar
--- created a new_clean_table
select * 
into clean_Remuneration_Radar
from Remuneration_Radar
where Company_Name != '---'

---- Distinct Job titles

select distinct(Job_title) from Remuneration_Radar

----- count of salary reported as per job tile 

select count(Salaries_Reported) as count_salary_reported,Job_Title
from Remuneration_Radar
group by Job_Title
order by count_salary_reported desc


---- Count of job opening by each location 

select location,
sum(case when job_title = 'Data Science Consultant' then 1 else 0 end) as Data_Science_Consultant,
sum(case when job_title = 'Machine Learning Consultant' then 1 else 0 end) as Machine_Learning_Consultant,
sum(case when job_title = 'Machine Learning Data Analyst' then 1 else 0 end) as Machine_Learning_Data_Analyst,
sum(case when job_title = 'Machine Learning Engineer' then 1 else 0 end) as Machine_Learning_Engineer,
sum(case when job_title = 'Data Engineer' then 1 else 0 end) as Data_Engineer,
sum(case when job_title = 'Lead Data Scientist' then 1 else 0 end) as Lead_Data_Scientist,
sum(case when job_title = 'Machine Learning Associate' then 1 else 0 end) as Machine_Learning_Associate,
sum(case when job_title = 'Software Engineer - Machine Learning' then 1 else 0 end) as Software_Engineer_Machine_Learning,
sum(case when job_title = 'Machine Learning Scientist' then 1 else 0 end) as Machine_Learning_Scientist,
sum(case when job_title = 'Machine Learning Data Associate II' then 1 else 0 end) as Machine_Learning_Data_Associate_II,
sum(case when job_title = 'Senior Machine Learning Engineer' then 1 else 0 end) as Senior_Machine_Learning_Engineer,
sum(case when job_title = 'Junior Data Scientist' then 1 else 0 end) as Junior_Data_Scientist,
sum(case when job_title = 'Data Science Lead' then 1 else 0 end) as Data_Science_Lead,
sum(case when job_title = 'Machine Learning Software Engineer' then 1 else 0 end) as Machin_Learning_Software_Engineer,
sum(case when job_title = 'Data Analyst' then 1 else 0 end) as Data_Analyst,
sum(case when job_title = 'Data Science Manager' then 1 else 0 end) as Data_Science_Manager,
sum(case when job_title = 'Senior Data Scientist' then 1 else 0 end) as Senior_Data_Scientist,
sum(case when job_title = 'Data Science Associate' then 1 else 0 end) as Data_Science_Associate,
sum(case when job_title = 'Data Scientist - Trainee' then 1 else 0 end) as Data_Scientist_Trainee,
sum(case when job_title = 'Data Scientist' then 1 else 0 end) as Data_Scientist,
sum(case when job_title = 'Machine Learning Data Associate' then 1 else 0 end) as Machine_Learning_Data_Associate,
sum(case when job_title = 'Associate Machine Learning Engineer' then 1 else 0 end) as Associate_Machine_Learning_Engineer,
sum(case when job_title = 'Data Science' then 1 else 0 end) as Data_Science,
sum(case when job_title = 'Machine Learning Data Associate I' then 1 else 0 end) as Machine_Learning_Data_Associate_I,
sum(case when job_title = 'Machine Learning Developer' then 1 else 0 end) as Machine_Learning_Developer
from clean_Remuneration_Radar
group by Location


 ----- classifing the comany as small, medium and large or the basis of branches of the company 

 select *,
 case when a.branches = 1 then 'small'
 when branches >1 and branches <= 3 then 'medium'
 when branches >3 then 'large' 
 else 'no_size' end as size_of_the_company
 from (
 select company_name , count( distinct [location]) as branches from clean_Remuneration_Radar
 group by company_name ) as a
 order by branches desc


 -----counts how many branches of which comapny in which location 
 select distinct company_name from clean_remuneration_radar

 select * from Remuneration_Radar

 select company_name , count( distinct [location]) as branches into branches_table from clean_Remuneration_Radar
 group by company_name

 select location, max(branches)as max_branches ,branches_table.Company_Name from Remuneration_Radar 
 right join branches_table 
 on Remuneration_Radar.Company_Name= branches_table.Company_Name
group by location ,branches_table.Company_Name,branches
order by branches desc


 select * from clean_Remuneration_Radar

 -------------- top 5 comany with highest salary reported and there avg_salaries 


 select  Location,Job_Title,avg_salary,ISNULL([Mu Sigma], 0) AS [Mu Sigma],
    ISNULL([IBM], 0) AS [IBM],
    ISNULL([GlobalLogic], 0) AS [GlobalLogic],
    ISNULL([Quantiphi], 0) AS [Quantiphi],
    ISNULL([Tata Consultancy Services], 0) AS [Tata Consultancy Services] 
 from
(
 select top 5  company_name, [location],Job_Title, sum(Salaries_Reported) as sum_salary_reported , avg(salary_numeric)as avg_salary from clean_Remuneration_Radar
 group by company_name, [location],[location],Job_Title,Salaries_Reported
 order by sum_salary_reported desc
) as location__salaries_reported


 pivot(sum(sum_salary_reported) for company_name in([Mu Sigma],[IBM],[GlobalLogic],[Quantiphi],[Tata Consultancy Services])) as p1


 ----- in which state which company having more average_salary its title wise

 select * from Remuneration_Radar

 select distinct location from Remuneration_Radar

 select Company_Name, rank() over(order by average_salary desc) as ranks_salry, Job_Title,
 average_salary,Location
 from (
 select  Company_Name, avg(salary_numeric) as average_salary,Location ,Job_Title from clean_Remuneration_Radar
 group by Company_Name,Location,Job_Title) as a


 




