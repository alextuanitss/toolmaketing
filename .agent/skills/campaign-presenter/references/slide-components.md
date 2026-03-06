# Slide Components Library

Reusable HTML components for presentation slides. Copy and insert into slides.

---

## KPI Card Row

```html
<div class="kpi-row">
  <div class="kpi-card">
    <div class="label">[KPI NAME]</div>
    <div class="value">[VALUE]</div>
    <div class="change up">▲ [X]%</div>
  </div>
  <div class="kpi-card">
    <div class="label">[KPI NAME]</div>
    <div class="value">[VALUE]</div>
    <div class="change down">▼ [X]%</div>
  </div>
</div>
```

---

## Big Number Highlight

```html
<div class="highlight-box">
  <div class="big-number">[NUMBER]</div>
  <p>[Context explanation]</p>
</div>
```

---

## Two-Column Layout

```html
<div class="two-col">
  <div>
    <h3>[Left Title]</h3>
    <ul>
      <li>[Point 1]</li>
      <li>[Point 2]</li>
    </ul>
  </div>
  <div>
    <h3>[Right Title]</h3>
    <ul>
      <li>[Point 1]</li>
      <li>[Point 2]</li>
    </ul>
  </div>
</div>
```

---

## SWOT Grid

```html
<div class="swot-grid">
  <div class="swot-card s">
    <h4>Strengths</h4>
    <ul><li>[Item]</li></ul>
  </div>
  <div class="swot-card w">
    <h4>Weaknesses</h4>
    <ul><li>[Item]</li></ul>
  </div>
  <div class="swot-card o">
    <h4>Opportunities</h4>
    <ul><li>[Item]</li></ul>
  </div>
  <div class="swot-card t">
    <h4>Threats</h4>
    <ul><li>[Item]</li></ul>
  </div>
</div>
```

**Required CSS:**
```css
.swot-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-top: 16px; }
.swot-card { background: #1A1A2E; border-radius: 12px; padding: 16px; border: 1px solid rgba(168,85,247,0.15); }
.swot-card h4 { font-size: 13px; font-weight: 700; margin-bottom: 10px; text-transform: uppercase; letter-spacing: 1px; }
.swot-card.s h4 { color: #22C55E; }
.swot-card.w h4 { color: #EF4444; }
.swot-card.o h4 { color: #22D3EE; }
.swot-card.t h4 { color: #FBBF24; }
```

---

## Numbered Priority List

```html
<ol class="priority-list">
  <li><strong>[Title]</strong> — [Description]</li>
  <li><strong>[Title]</strong> — [Description]</li>
</ol>
```

**Required CSS:**
```css
.priority-list { counter-reset: priority; list-style: none; margin-top: 16px; }
.priority-list li {
  counter-increment: priority; font-size: 16px; line-height: 2;
  padding-left: 36px; position: relative;
}
.priority-list li::before {
  content: counter(priority); position: absolute; left: 0; top: 4px;
  width: 24px; height: 24px; border-radius: 50%; background: #A855F7;
  color: #FFF; font-size: 12px; font-weight: 700;
  display: flex; align-items: center; justify-content: center;
}
```

---

## Data Table

```html
<table class="data-table">
  <thead>
    <tr><th>Column A</th><th>Column B</th><th>Column C</th></tr>
  </thead>
  <tbody>
    <tr><td>[Data]</td><td>[Data]</td><td><span class="badge green">Label</span></td></tr>
  </tbody>
</table>
```

---

## Chart Container (Chart.js)

```html
<div class="chart-container">
  <canvas id="[chartId]" height="[height]"></canvas>
</div>
<script>
new Chart(document.getElementById('[chartId]'), {
  type: '[bar|line|doughnut|radar|bubble]',
  data: { /* ... */ },
  options: { responsive: true }
});
</script>
```

---

## Timeline (Horizontal)

```html
<div class="timeline">
  <div class="timeline-item">
    <div class="timeline-label">[Month/Phase]</div>
    <div class="timeline-content">[Description]</div>
  </div>
</div>
```

**Required CSS:**
```css
.timeline { display: flex; gap: 2px; margin: 20px 0; }
.timeline-item {
  flex: 1; background: #1A1A2E; padding: 16px; border-radius: 8px;
  border-top: 3px solid #A855F7; text-align: center;
}
.timeline-label { font-size: 12px; color: #A855F7; font-weight: 700; text-transform: uppercase; margin-bottom: 8px; }
.timeline-content { font-size: 13px; color: #A0A0B0; line-height: 1.5; }
```

---

## Comparison Row (Us vs Them)

```html
<div class="comparison">
  <div class="comp-item ours">
    <h4>Us</h4>
    <ul><li>✅ [Feature]</li></ul>
  </div>
  <div class="comp-vs">VS</div>
  <div class="comp-item theirs">
    <h4>Competitor</h4>
    <ul><li>❌ [Missing]</li></ul>
  </div>
</div>
```

**Required CSS:**
```css
.comparison { display: grid; grid-template-columns: 1fr auto 1fr; gap: 16px; align-items: start; margin: 20px 0; }
.comp-item { background: #1A1A2E; border-radius: 12px; padding: 20px; }
.comp-item.ours { border-top: 3px solid #22C55E; }
.comp-item.theirs { border-top: 3px solid #EF4444; }
.comp-vs { font-size: 24px; font-weight: 800; color: #A855F7; align-self: center; }
```
