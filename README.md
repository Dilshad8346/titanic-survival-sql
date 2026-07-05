# Titanic Survival Analysis (SQL)


Analyzed **who survived the Titanic disaster and why**, using SQL on 891 passenger records.

**Tools:** MySQL, Python (for charts)
**Dataset:** Titanic - Machine Learning from Disaster (Kaggle, `train.csv`)
**Business question:** Which passengers survived, and what factors decided survival?

**Overall survival rate: 38.4%** — most passengers did not survive.

---

## Survival Overview

![Titanic Survival Charts](images_titanic_charts.png)

*The charts show survival rates by gender, class, class+gender, and age group. The clearest pattern: gender mattered more than money — women in every class out-survived men, even 3rd-class women beat 1st-class men.*

---

## Key Insights

### 1. Gender was the single biggest survival factor
- **Finding:** Women survived at 74%, men at only 19%.
- **Meaning:** The "women and children first" rule drove survival more than any other factor. Being female was the strongest predictor of living.

### 2. Class mattered — but gender mattered more
- **Finding:** 1st class survived at 63%, 2nd at 47%, 3rd at 24%. But 3rd-class women (50%) still survived more than 1st-class men (37%).
- **Meaning:** Money helped (upper decks were closer to lifeboats), but gender outweighed class. A poor woman had a better chance than a rich man.

### 3. Children were prioritized
- **Finding:** Children (under 16) survived at 59%, adults at 39%, seniors at 27%.
- **Meaning:** The "children first" part of the rule shows clearly — the young were saved first, the old last.

### 4. Travelling with one companion helped most
- **Finding:** Passengers with 1 sibling/spouse aboard survived best (54%). Solo travellers survived at 35%. Large families (4+) survived far less (~17%).
- **Meaning:** Having one companion likely helped (mutual support), while being alone gave no such advantage.
- **Caveat:** The large-family groups are small (16-18 people), so their low rates are not statistically reliable. They may also have been concentrated in 3rd class - this needs further checking before drawing firm conclusions.

---

## Overall conclusion

Survival on the Titanic was **not random and not based on merit**. It was decided mostly by **gender**, then **class**, then **age**. The safest passenger was a 1st-class woman (97% survived); the least safe was a 3rd-class man (14% survived). The data shows how social factors - not individual effort - determined who lived.

---

## What I would analyze next
- Combine family size with class to test whether large families died more because they were poor, not because of size.
- Check if fare (ticket price) predicts survival independently of class.
- Handle the missing Age values (177 passengers) more carefully instead of grouping them as "Unknown".

## Files in this repo
- README.md - this file (insights and summary)
- queries.sql - all SQL queries used, with comments
- titanic_charts.png - survival rate charts
- train.csv - the dataset
