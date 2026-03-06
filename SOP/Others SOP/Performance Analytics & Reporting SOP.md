# Performance Analytics & Reporting SOP

> Standard operating procedure for tracking, analyzing, and reporting on marketing performance for SkinClub.

---

## 1. Purpose

Ensure every marketing dollar and effort is measured, attributed, and optimized. This SOP defines the metrics framework, reporting cadence, and analysis processes that keep the marketing team data-driven.

---

## 2. North Star Metrics

| Metric | Definition | Why It Matters |
|---|---|---|
| **First-Time Depositors (FTD)** | New users who make their first deposit | Primary acquisition metric |
| **Deposit Volume** | Total amount deposited across all users | Revenue driver |
| **DAU / MAU** | Daily and Monthly Active Users | Platform health |
| **LTV:CAC Ratio** | Lifetime Value ÷ Customer Acquisition Cost | Unit economics |
| **D1/D7/D30 Retention** | % of users returning after 1/7/30 days | Stickiness |

---

## 3. Channel-Specific KPIs

### Influencer / Creator

| Metric | Definition |
|---|---|
| Promo code redemptions | Total uses of creator's unique code |
| FTDs per creator | New depositors attributed to each creator |
| Deposit volume per code | Revenue driven by each creator |
| CPA | Total cost ÷ FTDs acquired |
| ROI | Deposit volume ÷ Total creator cost |

### Social Media (Organic)

| Metric | Definition |
|---|---|
| Impressions | Total content views |
| Engagement rate | (Likes + Comments + Shares) ÷ Impressions |
| Follower growth | Net new followers per period |
| Click-through rate | Link clicks ÷ Impressions |

### Email

| Metric | Definition |
|---|---|
| Open rate | Opens ÷ Delivered |
| Click-through rate (CTR) | Clicks ÷ Opens |
| Conversion rate | Deposits ÷ Clicks |
| Unsubscribe rate | Unsubs ÷ Delivered |

### SEO / Content

| Metric | Definition |
|---|---|
| Organic traffic | Sessions from search |
| Keyword rankings | Target keyword positions |
| Content engagement | Time on page, scroll depth |
| Organic conversions | Sign-ups from organic search |

### Esports Sponsorships

| Metric | Definition |
|---|---|
| Brand impressions | Logo visibility during broadcasts/events |
| Social mentions | Co-branded content reach |
| Code redemptions | Partner team promo code usage |
| Sentiment | Community reaction to sponsorship |

---

## 4. Reporting Cadence

| Report | Frequency | Audience | Owner |
|---|---|---|---|
| Daily Pulse | Daily (weekdays) | Marketing team | Growth Lead |
| Weekly Dashboard | Weekly (Monday) | Marketing + Leadership | Analytics Lead |
| Campaign Report | Post-campaign | Marketing + Leadership | Campaign Owner |
| Creator Performance | Monthly | Partnerships + Marketing Lead | Partnerships Lead |
| Monthly Business Review | Monthly | Leadership + C-suite | Marketing Lead |
| Quarterly Strategy Review | Quarterly | All stakeholders | CMO |

---

## 5. Reporting Process

### Daily Pulse
Quick async update (Slack/Discord) covering:
- FTDs today vs yesterday vs 7-day avg
- Any anomalies or spikes (positive or negative)
- Active campaign status

### Weekly Dashboard
- Compile all channel KPIs into single dashboard
- Highlight: top wins, concerns, and action items
- Save to: `/data/reports/YYYY-WXX-weekly-dashboard.md`

### Campaign Report
- Use template from [Campaign Launch SOP](/SOP/Campaign%20Launch%20SOP.md)
- Include: results vs KPIs, channel breakdown, lessons learned
- Save to: `/outputs/[campaign-name]/report.md`

### Monthly Business Review
- Total spend vs budget
- FTDs and deposit volume trends
- Channel performance comparison
- LTV:CAC analysis
- Recommendations for next month
- Save to: `/data/reports/YYYY-MM-monthly-review.md`

---

## 6. Attribution Model

### Primary: Last-Touch (Promo Code)
- Creator promo codes serve as the primary attribution mechanism
- Each code is unique to creator/campaign
- Tracks: redemptions, FTDs, deposit volume

### Secondary: UTM Tracking
- All links must include UTM parameters:
  - `utm_source` — channel (youtube, twitter, email, etc.)
  - `utm_medium` — type (influencer, organic, paid, etc.)
  - `utm_campaign` — campaign name
  - `utm_content` — specific creative or post
- UTM naming convention: `lowercase-with-hyphens`

### Supplementary: Platform Analytics
- Steam sign-in referral data
- In-platform behavior tracking (cases opened, deposits, sessions)
- Cohort analysis by acquisition source

---

## 7. Tools & Data Sources

| Tool | Purpose |
|---|---|
| Platform Analytics Dashboard | FTDs, deposits, cases opened, retention |
| Google Analytics / Plausible | Website traffic, UTM tracking |
| Social Analytics (native) | Twitter, IG, TikTok engagement |
| Email Platform (Resend / Mailchimp) | Email KPIs |
| Spreadsheets / BI Tool | Data aggregation and reporting |
| SimilarWeb / SEMrush | Competitor traffic benchmarking |

---

## 8. Data Hygiene Rules

- All campaign links **must** have UTMs before launch
- Promo codes must be unique per creator/campaign — **no reuse**
- Report data within **48 hours** of campaign end
- Archive raw data exports in `/data/raw/YYYY-MM/`
- Never report vanity metrics without context (impressions alone ≠ value)
