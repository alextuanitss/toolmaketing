---
name: campaign-presenter
description: Transform raw marketing materials, data, and briefs into polished on-brand presentations or landing pages. Use this skill whenever the user needs to create campaign decks, pitch presentations, strategy reports, performance reports, or marketing briefs. Triggers on mentions of "presentation", "deck", "slides", "pitch", "campaign report", "marketing brief", "strategy deck". Also triggers for "landing page", "campaign page", "promo page", or "event page". Outputs styled HTML presentation files using the dark neon-purple brand theme.
---

# Campaign Presenter Skill

Transform raw marketing materials — data dumps, notes, strategy docs, research outputs — into two types of polished, on-brand deliverables:

1. **Presentations** — Slide decks for pitches, reports, briefs, reviews
2. **Landing Pages** — Campaign-specific web pages for promos, launches, events

---

## Part A: Presentations

### Input Types

| Input | How to Handle |
|---|---|
| **Raw notes / bullet points** | Structure into sections, add context, polish language |
| **Strategy docs / briefs** | Extract key points, visualize data, create narrative flow |
| **Analysis outputs** | Turn tables/data into charts and visual summaries |
| **Research reports** | Condense into executive summary + key findings slides |
| **Campaign results** | Build performance dashboard slides with KPIs |
| **User verbal direction** | Ask clarifying questions, then build from scratch |

### Process

#### Step 1: Understand the Brief
Ask or determine:
- **Purpose** — Pitch, report, strategy proposal, performance review?
- **Audience** — Internal team, stakeholders, partners, clients?
- **Key message** — What's the ONE takeaway?
- **Data/materials** — What raw inputs do we have?
- **Length** — How many slides/sections?

#### Step 2: Select Narrative Structure

##### Strategy / Pitch Deck (10 slides)
```
1. Title Slide — Campaign name, date, brand
2. Context / Problem — Why this campaign exists
3. Objective — SMART goals
4. Target Audience — Who we're reaching
5. Strategy — Approach, channels, tactics
6. Creative Direction — Visual examples, tone, messaging
7. Timeline / Roadmap — Phases and milestones
8. Budget — Allocation by channel/phase
9. KPIs / Success Metrics — How we measure
10. Next Steps / CTA — What happens after approval
```

##### Performance Report (9 slides)
```
1. Title Slide — Report name, period
2. Executive Summary — Key results in 3-4 bullets
3. KPI Dashboard — All key metrics vs target
4. Channel Breakdown — Performance per channel
5. Top Performers — Best campaigns/posts/creatives
6. Audience Insights — Who engaged, demographics
7. Learnings — What worked, what didn't
8. Recommendations — What to do next
9. Appendix — Detailed data tables
```

##### Campaign Brief (8 slides)
```
1. Title Slide — Campaign name, date
2. Background — Context and market situation
3. Objective — Campaign goals
4. Target Audience — Persona and segments
5. Key Message — Core message + supporting points
6. Deliverables — What needs to be produced
7. Timeline — Key dates and deadlines
8. Budget — Overview
```

##### Quarterly Review (10 slides)
```
1. Title Slide — Quarter, brand
2. Executive Summary — Key highlights
3. Market Landscape — Industry context + numbers
4. Campaign Performance — KPI dashboard snapshot
5. Channel Breakdown — What performed, what didn't
6. Audience Insights — Who engaged, trends
7. SWOT Analysis — Strengths, weaknesses, opportunities, threats
8. Strategic Recommendations — Next quarter priorities
9. Budget Allocation — Where to invest + shift
10. Next Steps & Timeline — Action items
```

#### Step 3: Build the Presentation
Generate as a **standalone HTML file** with slide navigation.

**Template:** `references/presentation-template.md`
**Components:** `references/slide-components.md`

#### Step 4: Polish
- Ensure consistent branding (dark theme, neon purple accents)
- Check all data is labeled and sourced
- Verify narrative flow (each section builds on the previous)
- Add transition text between sections

---

## Part B: Landing Pages

### When to Use
- Campaign launch page
- Promo/giveaway landing page
- Event registration page
- Product feature showcase
- Partners/sponsors page
- Seasonal/themed campaign page

### Process

#### Step 1: Understand the Page Goal
- **Conversion goal** — Sign up, deposit, click-through, download?
- **Traffic source** — From social/email/ads/influencer?
- **Campaign context** — What campaign does this page support?
- **Key offer** — What's the hook? (Bonus, giveaway, limited-time)

#### Step 2: Select Page Structure

##### Promo / Campaign Launch Page
```
Section 1: Hero — Bold headline, tagline, CTA button
Section 2: Value Proposition — 3-4 key benefits with icons
Section 3: Featured Items — Product showcase grid/carousel
Section 4: How It Works — 3-step process
Section 5: Social Proof — Stats, testimonials, community wins
Section 6: Urgency — Countdown timer, limited availability
Section 7: CTA Repeat — Final call-to-action
Section 8: Footer — Legal, 18+, responsible gaming
```

##### Event / Registration Page
```
Section 1: Hero — Event name, date, CTA to register
Section 2: Event Details — What, when, where, prizes
Section 3: Schedule — Timeline of activities
Section 4: Prizes — Prize pool showcase
Section 5: How to Participate — Entry requirements
Section 6: FAQ — Common questions
Section 7: CTA Repeat — Register now
Section 8: Footer — Legal
```

##### Giveaway Page
```
Section 1: Hero — Big giveaway announcement, prize visual
Section 2: Prize Details — Items, values, rarity
Section 3: How to Enter — Step-by-step entry mechanics
Section 4: Rules — Terms, eligibility, dates
Section 5: Past Winners — Social proof from previous giveaways
Section 6: CTA — Enter now
Section 7: Footer — Legal, 18+
```

#### Step 3: Build the Landing Page
Generate as a **standalone HTML file** — responsive, dark theme.

**Template:** `references/landing-page-template.md`
**Components:** `references/page-components.md`

#### Step 4: Optimize
- Mobile-first check (looks good on 375px width)
- CTA buttons are prominent and above the fold
- Load time < 2s (no heavy assets, CDN-loaded fonts)
- SEO meta tags included
- Open Graph tags for social sharing

---

## Visual Theme

**Dynamic — reads from `/context/brand-context.md`:**

Both presentations and landing pages use the brand palette from context. If no brand-context exists, use defaults:

| Element | Default |
|---|---|
| Background | `#0F0F14` |
| Surface/Cards | `#1C1C28` |
| Primary Accent | From brand or `#6366F1` |
| Headlines | `#FFFFFF` bold |
| Body Text | `#E4E4E7` |
| CTA Buttons | Primary gradient, white text |
| Data Positive | `#22C55E` |
| Data Negative | `#EF4444` |
| Font | `'Inter', 'Segoe UI', sans-serif` |
| Border Radius | `12px` cards, `8px` buttons |

---

## File Output

### Presentations
```
/outputs/[project]-presentations/[campaign]-deck.html
```

### Landing Pages
```
/outputs/[project]-pages/[campaign]-landing.html
```

---

## Reference Files

| File | Purpose |
|---|---|
| `references/presentation-template.md` | Full HTML slide deck template + navigation |
| `references/slide-components.md` | Reusable slide components (KPI cards, charts, tables, SWOT) |
| `references/landing-page-template.md` | Full HTML landing page template + responsive CSS |
| `references/page-components.md` | Reusable landing page sections (hero, features, CTA, etc.) |

## Scripts

| File | Purpose |
|---|---|
| `scripts/minify.sh` | Minify HTML output for production |

## Assets

| File | Purpose |
|---|---|
| `assets/shared-styles.css` | Shared CSS variables and base styles |

---

## Quality Checklist

### Presentations
- [ ] One idea per slide
- [ ] Visual > Text (charts, icons, images over paragraphs)
- [ ] Data tells the story (every claim backed by a number)
- [ ] Brand-consistent (dark theme, neon purple accents)
- [ ] Standalone HTML (opens in any browser)
- [ ] Keyboard navigation (← → arrow keys)
- [ ] Progress bar visible
- [ ] Print-friendly (`@media print` styles)

### Landing Pages
- [ ] Mobile responsive (tested at 375px)
- [ ] CTA above the fold
- [ ] Page loads < 2s
- [ ] SEO meta tags present
- [ ] Open Graph tags for social sharing
- [ ] 18+ disclosure visible
- [ ] Legal/responsible gaming footer
- [ ] All links and CTAs working
- [ ] Smooth scroll between sections
- [ ] Hover effects on interactive elements
