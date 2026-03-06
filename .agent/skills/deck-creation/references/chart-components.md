# Chart.js Components for Slide Decks

Ready-to-use Chart.js components. Colors are dynamic — read from brand-context.

## Color Setup

Read `/context/brand-context.md` for brand colors, then apply:

```javascript
// Dynamic — replace with brand colors from context
const COLORS = {
  primary: '{{primary-color}}',    // from brand-context
  secondary: '{{secondary-color}}',
  accent: '{{accent-color}}',
  bg: '{{bg-color}}',
  surface: '{{surface-color}}',
  text: '#FFFFFF',
  subtext: '#A0A0B0',
  positive: '#22C55E',
  negative: '#EF4444'
};

// Default fallback when no brand-context exists
const DEFAULT_COLORS = {
  primary: '#6366F1',
  secondary: '#22D3EE',
  accent: '#F59E0B',
  bg: '#0F0F14',
  surface: '#1C1C28',
  text: '#FFFFFF',
  subtext: '#A0A0B0',
  positive: '#22C55E',
  negative: '#EF4444'
};

const CHART_PALETTE = [COLORS.primary, COLORS.secondary, COLORS.accent, '#EC4899', '#22C55E'];

// Default chart options
const defaultOptions = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: {
    legend: {
      labels: { color: COLORS.text, font: { family: "'Inter', sans-serif", size: 12 } }
    },
    tooltip: {
      backgroundColor: COLORS.surface,
      titleColor: COLORS.text,
      bodyColor: COLORS.subtext,
      borderColor: COLORS.primary,
      borderWidth: 1
    }
  },
  scales: {
    x: { ticks: { color: COLORS.subtext }, grid: { color: 'rgba(160,160,176,0.1)' } },
    y: { ticks: { color: COLORS.subtext }, grid: { color: 'rgba(160,160,176,0.1)' } }
  }
};
```

## KPI Card

```html
<div class="kpi-card">
  <div class="kpi-label">Metric Name</div>
  <div class="kpi-value">24,500</div>
  <div class="kpi-change positive">↑ 12.5%</div>
</div>
```

```css
.kpi-card {
  background: var(--surface);
  border-radius: 12px;
  padding: 24px;
  text-align: center;
  border: 1px solid color-mix(in srgb, var(--primary) 20%, transparent);
}
.kpi-label { color: var(--subtext); font-size: 14px; text-transform: uppercase; letter-spacing: 1px; }
.kpi-value { color: var(--text); font-size: 36px; font-weight: 700; margin: 8px 0; }
.kpi-change { font-size: 14px; font-weight: 600; }
.kpi-change.positive { color: #22C55E; }
.kpi-change.negative { color: #EF4444; }
```

## Line Chart — Trend

```javascript
new Chart(ctx, {
  type: 'line',
  data: {
    labels: ['W1', 'W2', 'W3', 'W4'],
    datasets: [{
      label: 'Metric',
      data: [18000, 20000, 22500, 24500],
      borderColor: COLORS.primary,
      backgroundColor: COLORS.primary + '1A',
      fill: true, tension: 0.4
    }]
  },
  options: defaultOptions
});
```

## Bar Chart — Comparison

```javascript
new Chart(ctx, {
  type: 'bar',
  data: {
    labels: ['Channel A', 'Channel B', 'Channel C'],
    datasets: [{
      data: [450, 320, 280],
      backgroundColor: CHART_PALETTE,
      borderRadius: 8
    }]
  },
  options: { ...defaultOptions, indexAxis: 'y' }
});
```

## Doughnut — Distribution

```javascript
new Chart(ctx, {
  type: 'doughnut',
  data: {
    labels: ['Segment A', 'Segment B', 'Segment C'],
    datasets: [{ data: [40, 30, 30], backgroundColor: CHART_PALETTE, borderWidth: 0 }]
  },
  options: { ...defaultOptions, cutout: '65%' }
});
```

## Slide Navigation

```javascript
let currentSlide = 0;
const slides = document.querySelectorAll('.slide');
const total = slides.length;

function showSlide(n) {
  slides.forEach(s => s.style.display = 'none');
  currentSlide = ((n % total) + total) % total;
  slides[currentSlide].style.display = 'flex';
  document.getElementById('progress').style.width = ((currentSlide + 1) / total * 100) + '%';
  document.getElementById('counter').textContent = (currentSlide + 1) + ' / ' + total;
}

document.addEventListener('keydown', (e) => {
  if (e.key === 'ArrowRight' || e.key === ' ') showSlide(currentSlide + 1);
  if (e.key === 'ArrowLeft') showSlide(currentSlide - 1);
});
showSlide(0);
```

## Base Slide CSS

```css
:root {
  --bg: {{bg-color}};
  --surface: {{surface-color}};
  --primary: {{primary-color}};
  --text: #FFFFFF;
  --subtext: #A0A0B0;
}
* { margin: 0; padding: 0; box-sizing: border-box; }
body { background: var(--bg); color: var(--text); font-family: 'Inter', 'Segoe UI', sans-serif; overflow: hidden; }
.slide { width: 100vw; height: 100vh; display: none; flex-direction: column; justify-content: center; align-items: center; padding: 60px 80px; }
h1 { font-size: 42px; font-weight: 800; }
h2 { font-size: 32px; font-weight: 700; color: var(--primary); margin-bottom: 24px; }
.grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; width: 100%; }
.grid-3 { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 24px; width: 100%; }
#progress-bar { position: fixed; bottom: 0; left: 0; width: 100%; height: 4px; background: var(--surface); }
#progress { height: 100%; background: var(--primary); transition: width 0.3s; }
@media print {
  .slide { display: flex !important; page-break-after: always; height: auto; min-height: 100vh; }
  #progress-bar, #counter { display: none; }
}
```
