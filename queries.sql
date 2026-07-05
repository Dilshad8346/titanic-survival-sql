-- Titanic Survival Analysis - SQL Queries
-- Dataset: train.csv (891 passengers) imported into table `titanic`
-- Note: Survived is a 0/1 column, so AVG(Survived)*100 gives the survival rate directly.

-- Overall survival rate
SELECT AVG(Survived) * 100 AS overall_survival_rate
FROM titanic;

-- 1. Survival rate by gender
SELECT Sex, AVG(Survived) * 100 AS survival_rate, COUNT(*) AS total
FROM titanic
GROUP BY Sex;

-- 2a. Survival rate by class
SELECT Pclass, AVG(Survived) * 100 AS survival_rate, COUNT(*) AS total
FROM titanic
GROUP BY Pclass;

-- 2b. Survival rate by class AND gender (shows gender beats class)
SELECT Pclass, Sex, AVG(Survived) * 100 AS survival_rate, COUNT(*) AS total
FROM titanic
GROUP BY Pclass, Sex;

-- 3. Survival rate by age group (Age is a number, so CASE WHEN buckets it)
SELECT
    CASE
        WHEN Age < 16 THEN 'Child'
        WHEN Age < 60 THEN 'Adult'
        ELSE 'Senior'
    END AS age_group,
    AVG(Survived) * 100 AS survival_rate,
    COUNT(*) AS total
FROM titanic
WHERE Age IS NOT NULL
GROUP BY age_group;

-- 4. Survival rate by number of siblings/spouses aboard (family size)
SELECT SibSp, AVG(Survived) * 100 AS survival_rate, COUNT(*) AS total
FROM titanic
GROUP BY SibSp
ORDER BY SibSp;
