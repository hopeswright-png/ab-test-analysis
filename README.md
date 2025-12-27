# A/B Test Analysis: Email Campaign Click-Through Rate

## Project Overview
This project demonstrates A/B testing methodology by analyzing the effectiveness of two different email subject lines on click-through rates.

## Business Question
Does the new email subject line (Treatment) increase click-through rate compared to the standard subject line (Control)?

## Dataset
- Simulated data representing 10,000 email recipients
- 5,000 in Control group, 5,000 in Treatment group
- Binary outcome: clicked (1) or did not click (0)

## Methodology
- Two-sample proportion test
- 95% confidence intervals
- Effect size calculation

## Key Findings
- **Control group:** 9.78% click-through rate
- **Treatment group:** 14.88% click-through rate
- **Effect size:** 5.1 percentage point increase
- **Statistical significance:** p < 0.001 (highly significant)
- **Recommendation:** Implement the new email subject line - it increases clicks by approximately 50% relative to the baseline.

## Files
- `scripts/01_generate_data.R` - Data simulation
- `scripts/02_analysis.R` - Statistical analysis
- `scripts/03_visualizations.R` - Data visualization
- `data/ab_test_data.csv` - Simulated dataset
- `outputs/` - Charts and results

## Tools Used
- R 
- tidyverse (dplyr, ggplot2)
- Statistical testing (proportion test)