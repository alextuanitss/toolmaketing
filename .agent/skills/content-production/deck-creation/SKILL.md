---
name: deck-creation
description: Create data-driven slide decks from analysis results. Use when creating slide reports from data, weekly report decks, monthly review slides, campaign post-mortems, or A/B test results decks. Triggers on mentions of "data report deck", "performance slides", "weekly report slides", "dashboard presentation", "data deck", "analytics deck", "report slides". Different from campaign-presenter in that it focuses on data visualization rather than marketing pitch.
---

# Deck Creation Skill

Create HTML slide decks specialized in presenting data. Automatically converts analysis results into charts and narrative insights.

> **Different from `campaign-presenter`:** This skill focuses on **data-driven decks** (weekly/monthly reports, post-mortems, A/B tests). `campaign-presenter` specializes in marketing pitches & landing pages.

## Read Context First

1. `/context/brand-context.md` — Get color palette for slide theming
2. Output from `data-analysis` skill — Analyzed data to present

## Deck Structures by Type

### 📅 Weekly Report (5-7 slides)
```
1. Title — Week X, Month Y
2. Key Metrics — KPI cards vs previous week
3. Channel Performance — Bar/line chart per channel
4. Top Content — Top performers table
5. Issues & Highlights — Wins vs Problems
6. Actions Next Week — Action plan
```

### 📊 Monthly Review (8-10 slides)
```
1. Title
2. Executive Summary — KPIs vs targets
3. Trend Analysis — Line charts over time
4. Channel Breakdown — Stacked bar per channel
5. Campaign Performance — Campaign comparison
6. Audience Insights — Demographics, behavior
7. Budget vs Results — CPA, ROAS
8. Learnings + Recommendations
```

### 🔍 Campaign Post-Mortem (6-8 slides)
```
1. Title — Campaign name, period
2. Overview — Goals, channels, budget
3. Results vs Goals — KPI comparison
4. Performance Timeline — Daily/weekly metrics
5. Cost Analysis — CPA, ROAS, efficiency
6. Key Learnings + Recommendations
```

### 🧪 A/B Test Results (5-6 slides)
```
1. Title — Test name, hypothesis
2. Test Setup — Variants, audience, duration
3. Results — Conversion rates, significance
4. Visual Comparison — Side-by-side charts
5. Winner & Implementation plan
```

See detailed structures at `references/deck-structures.md`.

## Data → Chart Mapping

| Data Type | Chart Type |
|---|---|
| Metric over time | Line Chart |
| Compare categories | Bar Chart |
| Distribution | Doughnut / Pie |
| Actual vs Target | KPI Card + Progress Bar |
| Before vs After | Grouped Bar |

## Visual Theme

**Dynamic — reads from brand-context:**
- If `/context/brand-context.md` exists → use brand palette
- If not → use default dark neutral theme:

| Element | Default |
|---|---|
| Background | `#0F0F14` |
| Surface | `#1C1C28` |
| Primary | From brand-context or `#6366F1` |
| Text | `#FFFFFF` |
| Positive | `#22C55E` |
| Negative | `#EF4444` |
| Font | `'Inter', 'Segoe UI', sans-serif` |

## HTML Slide Requirements

Each deck is a **standalone HTML file** with:
- Chart.js CDN: `https://cdn.jsdelivr.net/npm/chart.js`
- Arrow key navigation (← →)
- Progress bar
- Responsive
- `@media print` styles for PDF export

See components at `references/chart-components.md`.

## Data Storytelling Pattern

Each slide follows:
```
1. WHAT — What does the data say? (chart/card)
2. SO WHAT — What does it mean? (insight)
3. NOW WHAT — What should we do? (action)
```

## File Output

```
/outputs/[project]-reports/[type]-[period]-deck.html
```

## Quality Checklist

- [ ] One key insight per slide
- [ ] Every chart has title, axis labels, legend
- [ ] Brand colors consistent
- [ ] Navigation works (← → arrows)
- [ ] Standalone HTML
- [ ] Print-friendly

## References

| File | Purpose |
|---|---|
| `references/deck-structures.md` | Detailed structure per deck type |
| `references/chart-components.md` | Ready-to-use Chart.js components |
