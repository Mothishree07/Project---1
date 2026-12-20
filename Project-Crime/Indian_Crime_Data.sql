create database Project;
use Project;

create table Indian_Crime_Data(
State varchar(40),
District varchar(50),
Year int,
Murder int,
Attempt_to_Murder int,
Rape int,
Kidnapping_and_Abduction_of_Women_and_Girls int,
Kidnapping_and_Abduction_of_Others int,
Dacoity int,
Robbery int,
Burglary int,
Theft int,
Riots int,
Criminal_Breach_of_Trust int,
Cheating int,
Counterfieting int,
Arson int,
Hurt int,
Dowry_Deaths int,
Assault_on_Women int,
Cruelty_by_Husband_or_His_Relatives int,
Causing_Death_by_Negligence int,
Other_IPC_Crimes int,
Total_IPC_Crimes int);

create table Region_North_South(
state varchar(30),
region_ns varchar(30));

create table Region_East_West(
state varchar(30),
region_ew varchar(30));

select COUNT(*) from Indian_Crime_Data;

/*Page-1*/
select * from Indian_Crime_Data;
select distinct state from Indian_Crime_Data;

   /*Total Records*/
select sum(total_ipc_crimes) as Total_Crimes from Indian_Crime_Data;   /*Total Crimes*/
select count(distinct state) as Total_states from Indian_Crime_Data;  /*Total States*/
select count(distinct district) as Total_Districts from Indian_Crime_Data;   /*Total Districts*/
select min(year) as Start_Year, max(year) as End_Year from Indian_Crime_Data;  /*Total years*/
select state as Highest_Crime_State from Indian_Crime_Data group by state order by sum(total_ipc_crimes) desc limit 1;  /*Highest crime states*/
select district as Highest_Crime_District from Indian_Crime_Data group by district order by max(total_ipc_crimes) desc limit 1;  /*Highest crime districts*/
select year,max(total_ipc_crimes) as Year_wise_Crime from Indian_Crime_Data group by year order by max(total_ipc_crimes) desc limit 1;    /*Year wise Crime*/

/*Page 2 State/District Analysis*/
select state,sum(total_ipc_crimes) as Safest_State from Indian_Crime_Data group by state order by Safest_State asc limit 1;  /*safest state*/

select district,sum(total_ipc_crimes) as Total_Crimes_Districts,rank() over(order by sum(total_ipc_crimes) desc) as Crime_Rank from Indian_Crime_Data group by district;

/*Page 3 - Crime Category Analysis*/ 
select sum(murder+attempt_to_murder+riots+hurt) as Total_Violent_Crimes from Indian_Crime_Data;       
select sum(dacoity+robbery+burglary+theft) as Total_Property_Crimes from Indian_Crime_Data;
select sum(rape+Kidnapping_and_Abduction_of_Women_and_Girls+Dowry_Deaths+Assault_on_Women+Cruelty_by_Husband_or_His_Relatives) as Crimes_Against_Women from Indian_Crime_Data limit 1;
select sum(Criminal_Breach_of_Trust+cheating+counterfieting) as Total_Financial_Crimes from Indian_Crime_Data;

/*Page 4 - Crime trends & Insights*/
select avg(total_ipc_crimes) as Avg_Crimes from Indian_Crime_Data;
select year,sum(total_ipc_crimes) as Year_with_Highest_Crime from Indian_Crime_Data group by year order by Year_with_Highest_Crime desc;
select year,sum(total_ipc_crimes) as Year_with_Highest_Crime from Indian_Crime_Data group by year order by Year_with_Highest_Crime asc ;

select * from Region_North_South;
select * from Region_East_West;