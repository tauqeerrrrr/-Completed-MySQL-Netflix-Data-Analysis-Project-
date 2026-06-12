Netflix Data Analysis Using MySQL
📌 Project Overview

This project focuses on analyzing the Netflix Titles dataset using MySQL to uncover valuable business insights related to content growth, genres, directors, countries, release patterns, and TV show trends.

The goal of this project is to demonstrate practical SQL skills used by Data Analysts, including data cleaning, exploratory data analysis (EDA), aggregation, subqueries, Common Table Expressions (CTEs), and Window Functions.

📊 Dataset Information

The dataset contains information about Netflix Movies and TV Shows, including:

Show ID
Title
Type (Movie / TV Show)
Director
Cast
Country
Date Added
Release Year
Rating
Duration
Listed In (Genres)
Description

Dataset Size: 8,800+ Netflix Titles

🎯 Project Objectives

The analysis was designed to answer key business questions such as:

What is the distribution of Movies and TV Shows on Netflix?
Which countries produce the most Netflix content?
Who are the top content-producing directors?
What genres are most common on Netflix?
Which TV Shows have the highest number of seasons?
How has Netflix content grown over time?
How long does it take for content to appear on Netflix after its release?
What are the average movie duration trends across decades?
🛠 SQL Concepts Used
Data Cleaning
Handling NULL values
Date format conversion using STR_TO_DATE()
String manipulation
Data type conversion
SQL Techniques
Aggregate Functions
GROUP BY
HAVING
ORDER BY
CASE Statements
Subqueries
Common Table Expressions (CTEs)
Window Functions
String Functions
Date Functions
📈 Key Analyses Performed
1. Content Distribution Analysis
Total Movies vs TV Shows
Percentage contribution of each content type
2. Country Analysis
Top content-producing countries
Country-wise content distribution
3. Director Analysis
Top 20 most prolific directors
Director genre breakdown
Director cumulative content growth over time
4. Genre Analysis
Most popular genres on Netflix
Genre-wise content trends
5. TV Show Analysis
Longest-running TV Shows
Multi-season content analysis
Season distribution across TV Shows
6. Movie Analysis
Average movie duration
Duration trends by decade
7. Release Lag Analysis
Years between original release and Netflix addition
Average release lag by content type
8. Trend Analysis
Year-wise content growth
Cumulative content growth using Window Functions
🔍 Sample SQL Query
Top 10 Longest Running TV Shows
SELECT
    title,
    CAST(
        SUBSTRING_INDEX(duration,' ',1)
        AS UNSIGNED
    ) AS seasons
FROM netflix_titles
WHERE type='TV Show'
ORDER BY seasons DESC
LIMIT 10;
Output
Title	Seasons
Example Show	15
Example Show	12
Example Show	10
📊 Key Insights
Movies dominate the Netflix catalog compared to TV Shows.
Content additions increased significantly after 2016.
A small number of directors contribute a large portion of Netflix content.
Most TV Shows on Netflix have only one or two seasons.
Netflix often acquires content several years after its original release.
Drama and International content are among the most common genres.
🚀 Skills Demonstrated
SQL Query Writing
Data Cleaning
Exploratory Data Analysis (EDA)
Business Problem Solving
Trend Analysis
Data Transformation
Window Functions
Analytical Thinking
💻 Tools Used
MySQL 8.0
MySQL Workbench
GitHub
📂 Repository Structure
Netflix-MySQL-Project/
│
├── Dataset/
│   └── netflix_titles.csv
│
├── SQL Queries/
│   ├── Data_Cleaning.sql
│   ├── EDA.sql
│   ├── Director_Analysis.sql
│   ├── Genre_Analysis.sql
│   ├── TV_Show_Analysis.sql
│   └── Window_Functions.sql
│
├── Results/
│   └── Screenshots
│
└── README.md
👨‍💻 Author

Touqeer Hasan

Aspiring Data Analyst with hands-on experience in SQL, Excel, Python, Pandas, Power BI, and Business Analytics.

📫 Connect with me on LinkedIn and feel free to share feedback or suggestions on this project.
