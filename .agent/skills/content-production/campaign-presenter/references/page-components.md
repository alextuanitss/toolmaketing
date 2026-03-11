# Landing Page Components

Reusable HTML sections for landing pages. Copy into the landing page template between sections.

---

## Showcase Grid (Product/Item Display)

```html
<section>
  <h2>[SHOWCASE TITLE]</h2>
  <p class="section-sub">[Description]</p>
  <div class="showcase-grid">
    <div class="showcase-item">
      <img src="[IMAGE_URL]" alt="[Item Name]">
      <div class="info">
        <h4>[Item Name]</h4>
        <span class="price">$[PRICE]</span>
      </div>
    </div>
    <!-- Add more items -->
  </div>
</section>
```

---

## Countdown Timer

```html
<section style="text-align:center">
  <h2>[COUNTDOWN TITLE]</h2>
  <div class="countdown" id="countdown">
    <div class="countdown-unit"><div class="num" id="days">00</div><div class="lbl">Days</div></div>
    <div class="countdown-unit"><div class="num" id="hours">00</div><div class="lbl">Hours</div></div>
    <div class="countdown-unit"><div class="num" id="mins">00</div><div class="lbl">Mins</div></div>
    <div class="countdown-unit"><div class="num" id="secs">00</div><div class="lbl">Secs</div></div>
  </div>
</section>

<script>
const endDate = new Date('[YYYY-MM-DDTHH:MM:SS]').getTime();
setInterval(() => {
  const now = Date.now(), diff = endDate - now;
  if (diff <= 0) return;
  document.getElementById('days').textContent = Math.floor(diff / 86400000);
  document.getElementById('hours').textContent = Math.floor((diff % 86400000) / 3600000);
  document.getElementById('mins').textContent = Math.floor((diff % 3600000) / 60000);
  document.getElementById('secs').textContent = Math.floor((diff % 60000) / 1000);
}, 1000);
</script>
```

---

## FAQ Accordion

```html
<section>
  <h2>Frequently Asked Questions</h2>
  <div class="faq-list">
    <details class="faq-item">
      <summary>[Question 1]</summary>
      <p>[Answer 1]</p>
    </details>
    <details class="faq-item">
      <summary>[Question 2]</summary>
      <p>[Answer 2]</p>
    </details>
  </div>
</section>
```

**Required CSS:**
```css
.faq-list { max-width: 700px; margin: 0 auto; }
.faq-item {
  background: #1A1A2E; border: 1px solid rgba(168,85,247,0.12);
  border-radius: 12px; margin-bottom: 8px; overflow: hidden;
}
.faq-item summary {
  padding: 16px 20px; font-weight: 600; cursor: pointer; color: #FFF;
  list-style: none; display: flex; justify-content: space-between; align-items: center;
}
.faq-item summary::after { content: '+'; color: #A855F7; font-size: 20px; }
.faq-item[open] summary::after { content: '−'; }
.faq-item p { padding: 0 20px 16px; color: #A0A0B0; font-size: 14px; line-height: 1.6; }
```

---

## Testimonial / Social Proof Row

```html
<section>
  <h2>What Players Say</h2>
  <div class="testimonials">
    <div class="testimonial-card">
      <p>"[Quote]"</p>
      <div class="author">
        <strong>@[username]</strong>
        <span>[Platform]</span>
      </div>
    </div>
  </div>
</section>
```

**Required CSS:**
```css
.testimonials { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px; }
.testimonial-card {
  background: #1A1A2E; border-radius: 12px; padding: 24px;
  border: 1px solid rgba(168,85,247,0.12);
}
.testimonial-card p { font-style: italic; color: #E4E4E7; line-height: 1.6; margin-bottom: 16px; font-size: 15px; }
.testimonial-card .author strong { color: #A855F7; }
.testimonial-card .author span { color: #666; font-size: 12px; margin-left: 8px; }
```

---

## Prize Pool Display

```html
<section>
  <h2>Prize Pool</h2>
  <div class="prize-grid">
    <div class="prize-card grand">
      <div class="prize-badge">🥇 Grand Prize</div>
      <h3>[ITEM NAME]</h3>
      <p class="prize-value">$[VALUE]</p>
    </div>
    <div class="prize-card">
      <div class="prize-badge">🥈 2nd Place</div>
      <h3>[ITEM NAME]</h3>
      <p class="prize-value">$[VALUE]</p>
    </div>
    <div class="prize-card">
      <div class="prize-badge">🥉 3rd Place</div>
      <h3>[ITEM NAME]</h3>
      <p class="prize-value">$[VALUE]</p>
    </div>
  </div>
</section>
```

**Required CSS:**
```css
.prize-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 20px; }
.prize-card {
  background: #1A1A2E; border-radius: 16px; padding: 32px; text-align: center;
  border: 1px solid rgba(168,85,247,0.15); transition: transform 0.3s;
}
.prize-card:hover { transform: translateY(-4px); }
.prize-card.grand { border-color: #FBBF24; background: linear-gradient(180deg, rgba(251,191,36,0.08), #1A1A2E); }
.prize-badge { font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px; color: #A0A0B0; margin-bottom: 12px; }
.prize-card.grand .prize-badge { color: #FBBF24; }
.prize-card h3 { font-size: 18px; font-weight: 700; margin-bottom: 8px; }
.prize-value { font-size: 28px; font-weight: 800; color: #A855F7; }
.prize-card.grand .prize-value { color: #FBBF24; }
```

---

## Promo Code Banner

```html
<div class="promo-banner">
  <div class="promo-inner">
    <span class="promo-label">🔥 LIMITED TIME</span>
    <span class="promo-code">[CODE]</span>
    <span class="promo-desc">[X]% bonus on your next deposit</span>
    <a href="[URL]" class="cta" style="padding:10px 24px;font-size:14px">Claim Now →</a>
  </div>
</div>
```

**Required CSS:**
```css
.promo-banner {
  background: linear-gradient(90deg, rgba(168,85,247,0.15), rgba(34,211,238,0.08));
  border: 1px solid rgba(168,85,247,0.25); border-radius: 12px;
  padding: 20px 24px; margin: 32px auto; max-width: 800px;
}
.promo-inner { display: flex; align-items: center; gap: 16px; flex-wrap: wrap; justify-content: center; }
.promo-label { font-size: 12px; font-weight: 700; color: #EC4899; text-transform: uppercase; }
.promo-code {
  font-family: 'Courier New', monospace; font-size: 20px; font-weight: 800;
  color: #A855F7; background: rgba(168,85,247,0.1); padding: 4px 12px; border-radius: 6px;
  border: 1px dashed rgba(168,85,247,0.4);
}
.promo-desc { font-size: 14px; color: #A0A0B0; }
```

---

## Sticky CTA Bar (Bottom)

```html
<div class="sticky-cta">
  <span>[SHORT MESSAGE]</span>
  <a href="[URL]" class="cta" style="padding:10px 24px;font-size:14px">[CTA] →</a>
</div>
```

**Required CSS:**
```css
.sticky-cta {
  position: fixed; bottom: 0; left: 0; right: 0; z-index: 100;
  background: rgba(10,10,15,0.95); backdrop-filter: blur(12px);
  border-top: 1px solid rgba(168,85,247,0.2);
  padding: 12px 24px; display: flex; justify-content: center; align-items: center; gap: 16px;
}
.sticky-cta span { font-size: 14px; color: #A0A0B0; }
@media (max-width: 768px) { .sticky-cta span { display: none; } }
```
