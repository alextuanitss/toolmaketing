# Presentation HTML Template

Standalone HTML presentation with slide navigation, dark neon-purple theme, and Chart.js support.

---

## Base Template

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[PRESENTATION_TITLE]</title>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap');

    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      background: #0A0A0F;
      color: #E4E4E7;
      font-family: 'Inter', 'Segoe UI', system-ui, sans-serif;
      overflow: hidden;
      height: 100vh;
    }

    /* ── Slide Container ── */
    .slides-container {
      width: 100%;
      height: 100vh;
      position: relative;
    }

    .slide {
      position: absolute;
      top: 0; left: 0;
      width: 100%;
      height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      padding: 60px 80px;
      opacity: 0;
      transform: translateX(40px);
      transition: opacity 0.5s ease, transform 0.5s ease;
      pointer-events: none;
    }
    .slide.active {
      opacity: 1;
      transform: translateX(0);
      pointer-events: auto;
    }

    /* ── Slide Content ── */
    .slide-inner {
      max-width: 1000px;
      width: 100%;
    }

    .slide h1 {
      font-size: 48px;
      font-weight: 800;
      background: linear-gradient(135deg, #A855F7, #C084FC);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      margin-bottom: 16px;
      line-height: 1.1;
    }
    .slide h2 {
      font-size: 32px;
      font-weight: 700;
      color: #FFFFFF;
      margin-bottom: 24px;
    }
    .slide h3 {
      font-size: 14px;
      font-weight: 600;
      color: #A855F7;
      text-transform: uppercase;
      letter-spacing: 3px;
      margin-bottom: 12px;
    }
    .slide p {
      font-size: 18px;
      line-height: 1.7;
      color: #A0A0B0;
      max-width: 700px;
    }
    .slide ul {
      list-style: none;
      margin-top: 16px;
    }
    .slide ul li {
      font-size: 18px;
      line-height: 1.8;
      color: #E4E4E7;
      padding-left: 24px;
      position: relative;
    }
    .slide ul li::before {
      content: '▸';
      position: absolute;
      left: 0;
      color: #A855F7;
      font-weight: bold;
    }

    /* ── Title Slide ── */
    .slide.title-slide {
      text-align: center;
    }
    .slide.title-slide h1 {
      font-size: 56px;
    }
    .slide.title-slide .subtitle {
      font-size: 20px;
      color: #A0A0B0;
      margin-top: 8px;
    }
    .slide.title-slide .meta {
      font-size: 14px;
      color: #666;
      margin-top: 32px;
    }

    /* ── KPI Cards ── */
    .kpi-row {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 16px;
      margin: 24px 0;
    }
    .kpi-card {
      background: #1A1A2E;
      border: 1px solid rgba(168, 85, 247, 0.2);
      border-radius: 12px;
      padding: 20px;
      text-align: center;
    }
    .kpi-card .label {
      font-size: 11px;
      color: #A0A0B0;
      text-transform: uppercase;
      letter-spacing: 1px;
      margin-bottom: 8px;
    }
    .kpi-card .value {
      font-size: 28px;
      font-weight: 700;
      color: #FFF;
    }
    .kpi-card .change { font-size: 12px; margin-top: 4px; }
    .kpi-card .change.up { color: #22C55E; }
    .kpi-card .change.down { color: #EF4444; }

    /* ── Charts ── */
    .chart-container {
      background: #1A1A2E;
      border-radius: 12px;
      padding: 24px;
      margin: 16px 0;
      border: 1px solid rgba(168, 85, 247, 0.15);
    }
    .chart-container canvas { max-height: 280px; }

    /* ── Tables ── */
    .data-table {
      width: 100%;
      border-collapse: collapse;
      margin: 16px 0;
    }
    .data-table th {
      text-align: left;
      padding: 10px 12px;
      font-size: 11px;
      color: #A0A0B0;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      border-bottom: 1px solid rgba(168, 85, 247, 0.2);
    }
    .data-table td {
      padding: 10px 12px;
      font-size: 14px;
      border-bottom: 1px solid rgba(255,255,255,0.04);
    }

    /* ── Two Column Layout ── */
    .two-col {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 32px;
      align-items: start;
    }

    /* ── Highlight Box ── */
    .highlight-box {
      background: linear-gradient(135deg, rgba(168,85,247,0.1), rgba(34,211,238,0.05));
      border-left: 3px solid #A855F7;
      border-radius: 0 12px 12px 0;
      padding: 20px 24px;
      margin: 16px 0;
    }
    .highlight-box .big-number {
      font-size: 48px;
      font-weight: 800;
      color: #A855F7;
    }

    /* ── Navigation ── */
    .nav-bar {
      position: fixed;
      bottom: 24px;
      left: 50%;
      transform: translateX(-50%);
      display: flex;
      align-items: center;
      gap: 16px;
      background: #1A1A2E;
      border: 1px solid rgba(168,85,247,0.2);
      border-radius: 40px;
      padding: 8px 20px;
      z-index: 100;
    }
    .nav-bar button {
      background: none;
      border: none;
      color: #A0A0B0;
      font-size: 18px;
      cursor: pointer;
      padding: 4px 8px;
      transition: color 0.2s;
    }
    .nav-bar button:hover { color: #A855F7; }
    .nav-bar .counter {
      font-size: 13px;
      color: #666;
      min-width: 50px;
      text-align: center;
    }

    /* ── Progress Bar ── */
    .progress-bar {
      position: fixed;
      top: 0; left: 0;
      height: 3px;
      background: linear-gradient(90deg, #A855F7, #C084FC);
      transition: width 0.4s ease;
      z-index: 200;
    }

    /* ── Print ── */
    @media print {
      .slide { position: relative; opacity: 1; transform: none;
               pointer-events: auto; page-break-after: always;
               height: auto; min-height: 100vh; }
      .nav-bar, .progress-bar { display: none; }
      body { overflow: auto; background: #fff; color: #111; }
      .slide h1 { -webkit-text-fill-color: #7C3AED; }
      .kpi-card, .chart-container { border-color: #ddd; background: #f9f9f9; }
    }
  </style>
</head>
<body>

  <div class="progress-bar" id="progressBar"></div>

  <div class="slides-container" id="slides">

    <!-- SLIDE 1: Title -->
    <div class="slide title-slide active">
      <div class="slide-inner">
        <h3>[CATEGORY]</h3>
        <h1>[PRESENTATION TITLE]</h1>
        <p class="subtitle">[Subtitle or one-line description]</p>
        <p class="meta">[Date] · [Author/Brand]</p>
      </div>
    </div>

    <!-- SLIDE 2: Example Content Slide -->
    <div class="slide">
      <div class="slide-inner">
        <h3>[Section Label]</h3>
        <h2>[Slide Title]</h2>
        <ul>
          <li>[Point 1]</li>
          <li>[Point 2]</li>
          <li>[Point 3]</li>
        </ul>
      </div>
    </div>

    <!-- SLIDE 3: Example KPI Slide -->
    <div class="slide">
      <div class="slide-inner">
        <h3>Key Metrics</h3>
        <h2>Performance Overview</h2>
        <div class="kpi-row">
          <div class="kpi-card">
            <div class="label">[KPI]</div>
            <div class="value">[Value]</div>
            <div class="change up">▲ [X]%</div>
          </div>
          <!-- More cards -->
        </div>
      </div>
    </div>

    <!-- ADD MORE SLIDES -->

  </div>

  <!-- Navigation -->
  <div class="nav-bar">
    <button onclick="prevSlide()">◀</button>
    <span class="counter" id="counter">1 / N</span>
    <button onclick="nextSlide()">▶</button>
  </div>

  <script>
    // Chart defaults
    if (typeof Chart !== 'undefined') {
      Chart.defaults.color = '#A0A0B0';
      Chart.defaults.borderColor = 'rgba(255,255,255,0.05)';
      Chart.defaults.font.family = "'Inter', sans-serif";
    }
    const COLORS = ['#A855F7','#22D3EE','#FBBF24','#EC4899','#22C55E','#3B82F6','#C084FC'];

    // Slide Navigation
    let current = 0;
    const slides = document.querySelectorAll('.slide');
    const counter = document.getElementById('counter');
    const bar = document.getElementById('progressBar');

    function showSlide(n) {
      slides.forEach(s => s.classList.remove('active'));
      current = Math.max(0, Math.min(n, slides.length - 1));
      slides[current].classList.add('active');
      counter.textContent = `${current + 1} / ${slides.length}`;
      bar.style.width = `${((current + 1) / slides.length) * 100}%`;
    }
    function nextSlide() { showSlide(current + 1); }
    function prevSlide() { showSlide(current - 1); }

    document.addEventListener('keydown', (e) => {
      if (e.key === 'ArrowRight' || e.key === ' ') { e.preventDefault(); nextSlide(); }
      if (e.key === 'ArrowLeft') { e.preventDefault(); prevSlide(); }
    });

    showSlide(0);
  </script>

</body>
</html>
```

---

## Slide Component Library

### Big Number + Context
```html
<div class="highlight-box">
  <div class="big-number">[NUMBER]</div>
  <p>[Context explanation]</p>
</div>
```

### Two-Column Layout
```html
<div class="two-col">
  <div>
    <h3>[Left Title]</h3>
    <p>[Left content]</p>
  </div>
  <div>
    <h3>[Right Title]</h3>
    <p>[Right content]</p>
  </div>
</div>
```

### Chart Slide
```html
<div class="chart-container">
  <canvas id="chartN"></canvas>
</div>
<script>
  new Chart(document.getElementById('chartN'), {
    type: 'bar', // or 'line', 'doughnut', 'radar'
    data: { /* Chart.js data config */ },
    options: { responsive: true }
  });
</script>
```

### Comparison Table
```html
<table class="data-table">
  <thead>
    <tr><th>Feature</th><th>Us</th><th>Competitor</th></tr>
  </thead>
  <tbody>
    <tr><td>[Feature]</td><td>✅</td><td>❌</td></tr>
  </tbody>
</table>
```
