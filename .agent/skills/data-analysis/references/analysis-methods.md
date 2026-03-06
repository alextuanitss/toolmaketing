# Analysis Methods Reference

Select methods based on the data type and the user's goal.

---

## Descriptive Statistics

**When:** First pass on any dataset — always start here.

| Metric | What It Tells You |
|---|---|
| Count | How many records |
| Mean / Median | Central tendency |
| Min / Max | Range |
| Std. Deviation | Spread/variability |
| Percentiles (P25, P75) | Distribution shape |

**Output:** Summary stats table + distribution histogram.

---

## Time Series Analysis

**When:** Data has timestamps — track changes over time.

| Technique | Use Case |
|---|---|
| Line chart | Visualize trends |
| Moving average (7d, 30d) | Smooth noise, show direction |
| Period-over-period (MoM, YoY) | Compare growth rates |
| Seasonality detection | Identify recurring patterns |

**Output:** Time series line chart with trend line + growth rate callouts.

---

## Comparative Analysis

**When:** Comparing segments, categories, or groups.

| Technique | Use Case |
|---|---|
| Bar chart (grouped) | Side-by-side comparison |
| Stacked bar | Share of total by group |
| Radar chart | Multi-dimension comparison |
| Heatmap | Cross-tabulation density |

**Output:** Comparison chart + key differences highlighted.

---

## Ranking & Pareto

**When:** Finding the top/bottom performers.

| Technique | Use Case |
|---|---|
| Sorted bar chart | Rank items by value |
| Pareto chart | 80/20 analysis |
| Top N table | Quick leaderboard |

**Output:** Ranked list + Pareto insight (e.g., "Top 3 campaigns drive 78% of revenue").

---

## Correlation Analysis

**When:** Exploring relationships between variables.

| Technique | Use Case |
|---|---|
| Scatter plot | Variable relationship |
| Correlation matrix | Multiple variable pairs |
| Bubble chart | 3-variable relationship |

**Output:** Scatter plot + correlation coefficient + insight.

---

## Funnel Analysis

**When:** Tracking conversion through stages.

| Stage Example | Metric |
|---|---|
| Visit → Sign-up | Conversion rate |
| Sign-up → First Deposit | Activation rate |
| First Deposit → Second Deposit | Retention rate |
| Active → Churned | Churn rate |

**Output:** Funnel visualization + drop-off percentages per stage.

---

## Cohort Analysis

**When:** Comparing groups of users over time.

| Dimension | Examples |
|---|---|
| Time cohort | Users who signed up in Jan vs Feb |
| Channel cohort | Users from influencer vs organic |
| Behavior cohort | Users who opened 10+ cases vs <10 |

**Output:** Cohort retention heatmap + key cohort insights.

---

## Method Selection Cheat Sheet

| User Says | Analysis Method | Chart Type |
|---|---|---|
| "How are we doing?" | Descriptive stats | KPI cards + bar charts |
| "Show me the trend" | Time series | Line chart |
| "Compare X vs Y" | Comparative | Grouped bar / radar |
| "What's our best performing?" | Ranking / Pareto | Sorted bar |
| "Is X related to Y?" | Correlation | Scatter plot |
| "Where are we losing users?" | Funnel | Funnel chart |
| "How do different groups behave?" | Cohort | Heatmap |
