# **Global Human Development & Economic Analysis** 

Project Overview:
An end-to-end data analytics project investigating the relationship between national income and human development across countries and regions.

## Research Question: Does higher national income necessarily translate into better human development?

The project combines economic and social development indicators to explore differences in human development, income, education, life expectancy, and unemployment across countries over time.

## Objectives
- Examine the relationship between national income and HDI.
- Compare human development across world regions.
- Analyze changes in HDI, education, and life expectancy over time.
- Investigate the relationship between economic growth and human development.
- Identify countries where income rankings differ from HDI rankings.

## Tools & Technologies
- MySQL: Data integration, SQL queries, aggregations, correlation analysis, and window functions.
- Tableau Public: Interactive dashboard development and data visualization.
- Microsoft Excel: Data inspection and preparation.
- GitHub: Project documentation and version control.

## Dataset & Methodology

The project uses publicly available indicators from:
- United Nations Development Programme (UNDP) — Human Development Index and related development indicators.
- World Bank — GDP per capita, GDP growth, unemployment, and population.

The datasets were cleaned and integrated using country codes and year as matching keys.

The final joined dataset contains:
- 5,816 matched country-year observations
- 179 countries
- Coverage from 1991 to 2025
- 13 analytical fields

## Key Analysis & Findings

### 1. Income and Human Development
- GDP per capita and HDI show a positive correlation of 0.682.
- GNI per capita and HDI show a positive correlation of 0.761.
- GNI per capita has a stronger pooled correlation with HDI than GDP per capita in this dataset.

### 2. Education and Life Expectancy
- Mean years of schooling and HDI have a correlation of 0.912.
- Life expectancy and HDI have a correlation of 0.919.

### 3. Regional Development
- Europe and Central Asia recorded the highest average HDI among the regions analyzed.
- Sub-Saharan Africa recorded the lowest average HDI and life expectancy.
- Regional comparisons exclude observations with missing region classifications.

### 4. Development Trends

Between 1991 and 2025, the available country-year observations show:
- Average HDI increased from 0.611 to 0.754.
- Average life expectancy increased from 65.81 to 73.65 years.
- Average mean years of schooling increased from 6.12 to 9.35 years.
  

### 5. Income–HDI Ranking Differences

A common-period ranking analysis (2000–2020) identified countries whose relative income and HDI positions differed substantially.

Examples include Equatorial Guinea and Kuwait, where income rankings exceeded HDI rankings, and Cuba and Tonga, where HDI rankings exceeded income rankings.

## Tableau Dashboard

The interactive dashboard presents:
- GDP per capita versus HDI
- Global HDI trends
- Global unemployment distribution
- Regional GDP per capita
- Regional life expectancy
- Education trends over time

See the dashboard screenshot in this repository and open the packaged Tableau workbook (".twbx") in Tableau Desktop or Tableau Public where supported.

## Project Files

File| Description
"global human development 1.sql"| SQL queries and analysis
"Global Development analysis1.png"| Tableau dashboard screenshot
"Global human dev analysis1.twbx"| Packaged Tableau workbook

## Important Notes & Limitations
- Correlation does not establish causation.
- Correlations are calculated across pooled country-year observations.
- Annual and regional averages are unweighted averages of available observations, not population-weighted global estimates.
- Country coverage varies across years.
- GDP per capita is measured in current US dollars and is not adjusted for inflation.
- Regional comparisons exclude records with missing region classifications.

## Conclusion

The analysis suggests that higher national income is positively associated with human development, but income alone does not fully explain differences in development outcomes. Education, life expectancy, and regional variation provide additional perspectives on how economic resources relate to people's quality of life.

---

Author: Dipak Nagwanshi
Project: Global Human Development & Economic Analysis
