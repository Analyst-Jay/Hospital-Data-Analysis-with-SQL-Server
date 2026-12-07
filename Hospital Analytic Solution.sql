-- A. How many total encounters occurred each year?

SELECT *
FROM encounters

SELECT YEAR(START) AS Encounter_Year, COUNT(Id) AS Total_Encounter
FROM encounters
GROUP BY YEAR(START)
ORDER BY Encounter_Year


-- B. For each year, what percentage of all encounters belonged to each encounter class
-- ambulatory, outpatient, wellness, urgent care, emergency, and inpatient) 

WITH EncounterCount AS (
SELECT	ENCOUNTERCLASS,
		YEAR(START) EncounterYear,
		COUNT(*) AS ClassCount
FROM encounters
GROUP BY ENCOUNTERCLASS, YEAR(START)
)
SELECT	ENCOUNTERCLASS,
		EncounterYear,
		ClassCount,
		FORMAT(ClassCount * 1.0 / SUM(ClassCount) OVER (PARTITION BY EncounterYear),'P') AS Percentage_Total
FROM EncounterCount
ORDER BY EncounterYear, Percentage_Total DESC

-- c. What percentage of encounters were over 24 hours versus under 24 hours?
 
WITH EncounterDuration AS (
SELECT Id, DATEDIFF(HOUR, START, STOP) AS TotalHrs
FROM encounters
),
DurationCategory AS (
SELECT CASE 
	WHEN TotalHrs >= 24 THEN 'OVER 24 HOURS'
	WHEN TotalHrs < 24 THEN 'UNDER 24 HOURS'
	END AS Duration_Category,
	COUNT(*) AS Encounter_Cnt
FROM EncounterDuration
GROUP BY  CASE 
	WHEN TotalHrs >= 24 THEN 'OVER 24 HOURS'
	WHEN TotalHrs < 24 THEN 'UNDER 24 HOURS'
	END
)
SELECT 
Duration_Category, FORMAT(Encounter_Cnt * 1.0/ SUM(Encounter_Cnt) OVER(), 'P') Duration_percent
FROM DurationCategory


-- OBJECTIVE 2: COST & COVERAGE INSIGHTS

-- a. How many encounters had zero payer coverage, and what percentage of total encounters does this represent?

SELECT *
FROM encounters;

WITH Coverage_Group AS (
    SELECT
        CASE
            WHEN PAYER_COVERAGE = 0 THEN 'Zero_Payers'
            WHEN PAYER_COVERAGE > 0 THEN 'Paid_Payers'
            ELSE 'Unknown'
        END AS Coverage_Grps
    FROM encounters
),
Coverage_Count AS (
    SELECT
        Coverage_Grps,
        COUNT(*) AS Group_Cnt
    FROM Coverage_Group
    GROUP BY Coverage_Grps
)

SELECT
    Coverage_Grps,
    Group_Cnt,
    FORMAT(
        Group_Cnt * 1.0 / SUM(Group_Cnt) OVER(),
        'P'
    ) AS Coverage_Percentage
FROM Coverage_Count;



-- b. What are the top 10 most frequent procedures performed and the average base cost for each?

SELECT TOP 10 DESCRIPTION,
        COUNT(*) Procedure_Count,
        AVG(BASE_ENCOUNTER_COST) AS Avg_Base_Cost
FROM encounters
GROUP BY DESCRIPTION
ORDER BY Procedure_Count DESC



-- c. What are the top 10 procedures with the highest average base cost and the number of times they were performed?

SELECT TOP 10 DESCRIPTION,
        AVG(BASE_ENCOUNTER_COST) AS Avg_Base_Cost,
        COUNT(*) No_of_times_performed
FROM encounters
GROUP BY DESCRIPTION
ORDER BY Avg_Base_Cost DESC


-- d. What is the average total claim cost for encounters, broken down by payer?

SELECT  PAYER,
        AVG(TOTAL_CLAIM_COST) AS Avg_Total_Claim

FROM encounters
GROUP BY PAYER
ORDER BY Avg_Total_Claim DESC



-- OBJECTIVE 3: PATIENT BEHAVIOR ANALYSIS

-- a. How many unique patients were admitted each quarter over time?

SELECT DATEPART(QUARTER, START) AS Quarter_Date,
        COUNT(DISTINCT PATIENT) AS Unique_patient

FROM encounters
GROUP BY DATEPART(QUARTER, START)
ORDER BY Quarter_Date 

-- b. How many patients were readmitted within 30 days of a previous encounter?

WITH Previous_Encounter AS (
SELECT PATIENT, START AS Current_Admission, LAG(START) OVER (PARTITION BY PATIENT ORDER BY START) AS Previous_Admission
FROM encounters
),
Re_Admission AS (
SELECT PATIENT,   
       DATEDIFF(DAY, Previous_Admission, Current_Admission) AS Readmission_Duration
FROM Previous_Encounter
)
SELECT COUNT(DISTINCT PATIENT) AS Patient_Count
FROM Re_Admission
WHERE Readmission_Duration BETWEEN 1 AND 30;


-- c. Which patients had the most readmissions?

WITH Previous_Encounter AS (
SELECT PATIENT, START AS Current_Admission, LAG(START) OVER (PARTITION BY PATIENT ORDER BY START) AS Previous_Admission
FROM encounters
)
SELECT TOP 1 PATIENT, COUNT(Previous_Admission) - 1 AS ReAdmission
FROM Previous_Encounter
GROUP BY PATIENT
ORDER BY ReAdmission DESC


--Extra questions: What is the average length of stay for patients, broken down by encounter class?

WITH Len_of_stay AS (
SELECT ENCOUNTERCLASS,DATEDIFF(HOUR, START, STOP) AS Len_of_Stay
FROM encounters
)
SELECT ENCOUNTERCLASS, AVG(Len_of_Stay) AverageLengthOfStay
FROM Len_of_stay
GROUP BY ENCOUNTERCLASS

-- Which months experience the highest number of hospital encounters?

SELECT MONTH(START) AS MonthNum, DATENAME(MONTH, START) AS Encounter_Month, COUNT(Id) AS Hospital_Encounter
FROM encounters
GROUP BY MONTH(START), DATENAME(MONTH, START)
ORDER BY MonthNum


-- What percentage of encounters have missing Sor invalid discharge dates?

SELECT *
FROM encounters
