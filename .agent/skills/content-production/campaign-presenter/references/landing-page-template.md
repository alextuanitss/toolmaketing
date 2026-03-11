# Landing Page HTML Template

Standalone responsive landing page template. Dark neon-purple theme. Includes hero, features, showcase, CTA, and footer sections.

---

## Base Template

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[PAGE_TITLE] | [BRAND]</title>

  <!-- SEO -->
  <meta name="description" content="[META_DESCRIPTION]">
  <meta name="robots" content="index, follow">

  <!-- Open Graph -->
  <meta property="og:title" content="[PAGE_TITLE]">
  <meta property="og:description" content="[META_DESCRIPTION]">
  <meta property="og:image" content="[OG_IMAGE_URL]">
  <meta property="og:type" content="website">
  <meta property="og:url" content="[PAGE_URL]">

  <!-- Twitter Card -->
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="[PAGE_TITLE]">
  <meta name="twitter:description" content="[META_DESCRIPTION]">
  <meta name="twitter:image" content="[OG_IMAGE_URL]">

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/shared-styles.css">

  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      background: var(--bg, #0A0A0F);
      color: var(--text, #E4E4E7);
      font-family: 'Inter', 'Segoe UI', system-ui, sans-serif;
      overflow-x: hidden;
    }

    /* ── HERO ── */
    .hero {
      min-height: 90vh;
      display: flex; flex-direction: column; justify-content: center; align-items: center;
      text-align: center; padding: 80px 24px 60px;
      background: radial-gradient(ellipse at center top, rgba(168,85,247,0.15) 0%, transparent 60%);
      position: relative;
    }
    .hero::after {
      content: ''; position: absolute; bottom: 0; left: 0; right: 0; height: 120px;
      background: linear-gradient(transparent, var(--bg, #0A0A0F));
    }
    .hero .badge {
      display: inline-block; padding: 6px 16px; border-radius: 20px; font-size: 12px;
      font-weight: 600; text-transform: uppercase; letter-spacing: 2px; margin-bottom: 24px;
      background: rgba(168,85,247,0.15); color: #C084FC; border: 1px solid rgba(168,85,247,0.3);
    }
    .hero h1 {
      font-size: clamp(36px, 6vw, 64px); font-weight: 900; line-height: 1.05;
      background: linear-gradient(135deg, #FFFFFF 40%, #C084FC);
      -webkit-background-clip: text; -webkit-text-fill-color: transparent;
      max-width: 800px; margin-bottom: 20px;
    }
    .hero p {
      font-size: 18px; color: #A0A0B0; max-width: 560px; line-height: 1.7; margin-bottom: 32px;
    }

    /* ── CTA BUTTON ── */
    .cta {
      display: inline-flex; align-items: center; gap: 8px; padding: 14px 32px;
      background: linear-gradient(135deg, #A855F7, #7C3AED); color: #FFF;
      font-size: 16px; font-weight: 700; border: none; border-radius: 8px;
      cursor: pointer; text-decoration: none;
      transition: transform 0.2s, box-shadow 0.2s;
    }
    .cta:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 30px rgba(168,85,247,0.4);
    }
    .cta-secondary {
      background: transparent; border: 1px solid rgba(168,85,247,0.4); color: #C084FC;
    }
    .cta-secondary:hover { background: rgba(168,85,247,0.1); }

    /* ── SECTIONS ── */
    section { padding: 80px 24px; max-width: 1100px; margin: 0 auto; }
    section h2 {
      font-size: 32px; font-weight: 800; text-align: center; margin-bottom: 12px; color: #FFF;
    }
    section .section-sub {
      font-size: 16px; color: #A0A0B0; text-align: center; max-width: 560px;
      margin: 0 auto 48px; line-height: 1.6;
    }

    /* ── FEATURES GRID ── */
    .features-grid {
      display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 24px;
    }
    .feature-card {
      background: #1A1A2E; border: 1px solid rgba(168,85,247,0.12); border-radius: 16px;
      padding: 32px; transition: border-color 0.3s, transform 0.3s;
    }
    .feature-card:hover {
      border-color: rgba(168,85,247,0.4); transform: translateY(-4px);
    }
    .feature-card .icon {
      width: 48px; height: 48px; border-radius: 12px; margin-bottom: 16px;
      background: linear-gradient(135deg, rgba(168,85,247,0.2), rgba(34,211,238,0.1));
      display: flex; align-items: center; justify-content: center; font-size: 24px;
    }
    .feature-card h3 { font-size: 18px; font-weight: 700; margin-bottom: 8px; color: #FFF; }
    .feature-card p { font-size: 14px; color: #A0A0B0; line-height: 1.6; }

    /* ── SHOWCASE GRID ── */
    .showcase-grid {
      display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 20px;
    }
    .showcase-item {
      background: #1A1A2E; border-radius: 12px; overflow: hidden;
      border: 1px solid rgba(168,85,247,0.1); transition: transform 0.3s;
    }
    .showcase-item:hover { transform: scale(1.03); }
    .showcase-item img { width: 100%; height: 200px; object-fit: cover; }
    .showcase-item .info { padding: 16px; }
    .showcase-item .info h4 { font-size: 15px; font-weight: 600; margin-bottom: 4px; }
    .showcase-item .info .price { color: #A855F7; font-weight: 700; }

    /* ── STATS ROW ── */
    .stats-row {
      display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
      gap: 24px; text-align: center; padding: 48px 0;
    }
    .stat .number {
      font-size: 40px; font-weight: 900;
      background: linear-gradient(135deg, #A855F7, #22D3EE);
      -webkit-background-clip: text; -webkit-text-fill-color: transparent;
    }
    .stat .label { font-size: 13px; color: #A0A0B0; margin-top: 4px; }

    /* ── HOW IT WORKS ── */
    .steps {
      display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 32px; counter-reset: step;
    }
    .step { text-align: center; counter-increment: step; }
    .step::before {
      content: counter(step); display: block; width: 48px; height: 48px;
      margin: 0 auto 16px; line-height: 48px; border-radius: 50%;
      background: linear-gradient(135deg, #A855F7, #7C3AED); color: #FFF;
      font-size: 20px; font-weight: 800;
    }
    .step h4 { font-size: 16px; font-weight: 700; margin-bottom: 8px; color: #FFF; }
    .step p { font-size: 13px; color: #A0A0B0; line-height: 1.5; }

    /* ── COUNTDOWN ── */
    .countdown {
      display: flex; justify-content: center; gap: 16px; margin: 32px 0;
    }
    .countdown-unit {
      background: #1A1A2E; border-radius: 12px; padding: 16px 20px; text-align: center;
      border: 1px solid rgba(168,85,247,0.2); min-width: 80px;
    }
    .countdown-unit .num { font-size: 32px; font-weight: 800; color: #A855F7; }
    .countdown-unit .lbl { font-size: 10px; color: #A0A0B0; text-transform: uppercase; letter-spacing: 1px; }

    /* ── CTA SECTION ── */
    .cta-section {
      text-align: center; padding: 80px 24px;
      background: radial-gradient(ellipse at center bottom, rgba(168,85,247,0.1) 0%, transparent 60%);
    }

    /* ── FOOTER ── */
    .footer {
      padding: 32px 24px; text-align: center; border-top: 1px solid rgba(255,255,255,0.05);
      font-size: 12px; color: #555; max-width: 800px; margin: 0 auto;
    }
    .footer a { color: #A855F7; text-decoration: none; }
    .footer .legal { margin-top: 12px; font-size: 11px; color: #444; line-height: 1.6; }

    /* ── RESPONSIVE ── */
    @media (max-width: 768px) {
      .hero { min-height: 80vh; padding: 60px 20px 40px; }
      .hero h1 { font-size: 32px; }
      section { padding: 48px 20px; }
      .two-col, .comparison { grid-template-columns: 1fr; }
      .countdown { gap: 8px; }
      .countdown-unit { padding: 12px; min-width: 60px; }
      .countdown-unit .num { font-size: 24px; }
    }
  </style>
</head>
<body>

  <!-- HERO -->
  <div class="hero">
    <span class="badge">[BADGE TEXT]</span>
    <h1>[HEADLINE]</h1>
    <p>[SUBHEADLINE]</p>
    <div style="display:flex;gap:12px;flex-wrap:wrap;justify-content:center">
      <a href="[CTA_URL]" class="cta">[CTA TEXT] →</a>
      <a href="#learn-more" class="cta cta-secondary">[SECONDARY CTA]</a>
    </div>
  </div>

  <!-- STATS -->
  <section>
    <div class="stats-row">
      <div class="stat"><div class="number">[STAT 1]</div><div class="label">[Label]</div></div>
      <div class="stat"><div class="number">[STAT 2]</div><div class="label">[Label]</div></div>
      <div class="stat"><div class="number">[STAT 3]</div><div class="label">[Label]</div></div>
      <div class="stat"><div class="number">[STAT 4]</div><div class="label">[Label]</div></div>
    </div>
  </section>

  <!-- FEATURES -->
  <section id="learn-more">
    <h2>[SECTION TITLE]</h2>
    <p class="section-sub">[Section description]</p>
    <div class="features-grid">
      <div class="feature-card">
        <div class="icon">🎯</div>
        <h3>[Feature 1]</h3>
        <p>[Description]</p>
      </div>
      <!-- Add more feature cards -->
    </div>
  </section>

  <!-- HOW IT WORKS -->
  <section>
    <h2>How It Works</h2>
    <p class="section-sub">[Simple description]</p>
    <div class="steps">
      <div class="step"><h4>[Step 1]</h4><p>[Description]</p></div>
      <div class="step"><h4>[Step 2]</h4><p>[Description]</p></div>
      <div class="step"><h4>[Step 3]</h4><p>[Description]</p></div>
    </div>
  </section>

  <!-- CTA REPEAT -->
  <div class="cta-section">
    <h2>[CTA HEADLINE]</h2>
    <p style="color:#A0A0B0;margin:12px 0 32px;font-size:16px">[CTA subtext]</p>
    <a href="[CTA_URL]" class="cta">[CTA TEXT] →</a>
  </div>

  <!-- FOOTER -->
  <div class="footer">
    <p>[BRAND] © 2026 · <a href="[TERMS_URL]">Terms</a> · <a href="[PRIVACY_URL]">Privacy</a></p>
    <p class="legal">
      🔞 18+ only. Entertainment purposes. [BRAND] promotes responsible gaming.
      All odds are provably fair and independently verifiable.
      Gambling involves risk. Please play responsibly.
    </p>
  </div>

  <script>
    /* Smooth scroll */
    document.querySelectorAll('a[href^="#"]').forEach(a => {
      a.addEventListener('click', e => {
        e.preventDefault();
        document.querySelector(a.getAttribute('href'))?.scrollIntoView({ behavior: 'smooth' });
      });
    });

    /* Fade-in on scroll */
    const observer = new IntersectionObserver(entries => {
      entries.forEach(e => { if (e.isIntersecting) e.target.style.opacity = 1; e.target.style.transform = 'translateY(0)'; });
    }, { threshold: 0.1 });
    document.querySelectorAll('section, .feature-card, .step').forEach(el => {
      el.style.opacity = 0; el.style.transform = 'translateY(20px)';
      el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
      observer.observe(el);
    });
  </script>

</body>
</html>
```
