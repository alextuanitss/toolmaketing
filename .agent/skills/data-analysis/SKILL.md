---
name: data-analysis
description: Gather data input, analyze datasets, and generate interactive dashboards. Use this skill whenever the user asks to analyze data, create charts, build dashboards, visualize metrics, generate reports from data, or explore datasets. Triggers on mentions of CSV analysis, data visualization, KPI dashboards, performance reports, analytics, or metric tracking. Supports CSV, JSON, spreadsheet data, and manual input. Outputs interactive HTML dashboards with Chart.js.
---

# Data Analysis Skill

Gather data from any source, perform analysis, and generate interactive HTML dashboards. Handles the full pipeline from raw data to visual insight.

## Read Context First

If available, read brand-context for dashboard styling:
- `/context/brand-context.md` — Color palette for dashboard theme
- If unavailable → use default dark neutral theme

## Data Input Methods

### Method 1: File-Based Input
- **CSV** — `view_file` to read, then parse
- **JSON** — `view_file` to read structured data
- **XLSX** — Use the `xlsx` skill if available
- **Markdown tables** — Parse tables from `.md` files

### Method 2: Web-Based Input
- **`search_web`** — Find public datasets, benchmarks, market data
- **`read_url_content`** — Scrape data from URLs, APIs, reports

### Method 3: User-Provided Input
- Paste raw data into chat
- Describe metrics and values verbally
- Point to a file path or URL

### Method 4: Generated/Simulated Data
When real data isn't available:
- Generate realistic sample data based on context
- Use industry benchmarks as proxy values
- Always label simulated data clearly

## Analysis Process

### Step 1: Data Gathering
1. Identify data sources (files, URLs, user input)
2. Read and parse all data
3. Validate data quality
4. Summarize: rows, columns, data types, date ranges

### Step 2: Data Cleaning
1. Handle missing values
2. Normalize formats (dates, currencies, percentages)
3. Identify outliers
4. Create calculated fields (growth rates, ratios)

### Step 3: Analysis

| Goal | Method |
|---|---|
| Current state | Descriptive statistics, distributions |
| Track over time | Time series, trend analysis |
| Compare segments | Group-by, cross-tabulation |
| Find relationships | Correlation analysis |
| Top/bottom | Ranking, Pareto analysis |
| Forecast | Moving averages, growth rates |

### Step 4: Dashboard Generation
Generate interactive HTML dashboard with Chart.js:
1. Select right chart types for each insight
2. Build dashboard HTML with embedded data
3. Apply theme from brand-context (or default dark neutral)
4. Save as standalone `.html` file

## Dashboard Tech Stack

All dashboards are **standalone HTML files**.

| Library | Purpose | CDN |
|---|---|---|
| **Chart.js** | Charts and graphs | `https://cdn.jsdelivr.net/npm/chart.js` |
| **CSS Grid/Flexbox** | Layout | Built-in |
| **Vanilla JS** | Interactivity | Built-in |

## Dashboard Visual Theme

**Dynamic — reads from brand-context:**

| Element | Default (when no brand-context) |
|---|---|
| Background | `#0F0F14` |
| Cards/Panels | `#1C1C28` |
| Primary Accent | From brand or `#6366F1` |
| Secondary Accent | From brand or `#22D3EE` |
| Positive | `#22C55E` |
| Negative | `#EF4444` |
| Text | `#FFFFFF` |
| Subtext | `#A0A0B0` |
| Font | `'Inter', 'Segoe UI', sans-serif` |
| Border Radius | `12px` |

## File Output

```
/outputs/[project]-analytics/[topic]-dashboard.html
/outputs/[project]-analytics/[topic]-analysis.md
```

## Quality Standards

- **Label everything** — Every chart needs title, axis labels, units
- **Show context** — Benchmarks, targets, or period comparisons
- **Mobile-responsive** — Dashboard must work on smaller screens
- **Standalone** — Single HTML file, CDN-loaded libraries, no build step
- **Brand-consistent** — Use project's color palette
- **Data source cited** — Note where each data point came from
- **Interactive** — Hover tooltips, clickable legends at minimum
