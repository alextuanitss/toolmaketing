# Market Research & Strategy SOP

> Standard operating procedure for conducting market research and developing marketing strategies for SkinClub.

---

## 1. Purpose

Ensure all marketing strategies are backed by data-driven research on the CS2 skin economy, competitor landscape, audience behavior, and emerging trends. This SOP defines how the marketing team gathers insights and translates them into actionable strategies.

---

## 2. Research Cadence

| Research Type | Frequency | Owner |
|---|---|---|
| Competitor Audit | Monthly | Marketing Strategist |
| Audience Sentiment Scan | Weekly | Community Manager |
| Skin Market Trends | Weekly | Growth Lead |
| Creator/Influencer Landscape | Bi-weekly | Partnerships Lead |
| Campaign Performance Review | Post-campaign (within 48h) | Campaign Owner |
| Quarterly Strategy Review | Quarterly | CMO / Marketing Lead |

---

## 3. Competitor Research Process

### Step 1: Identify Active Competitors
Maintain a live tracker of key competitors:
- **Direct:** DatDrop, Farmskins, HellCase, Key-Drop
- **Indirect:** CSGOEmpire, Gamdom, Duelbits (casino-style)
- **Emerging:** New platforms launching in CS2 space

### Step 2: Audit Areas
For each competitor, evaluate:
- [ ] New case launches / game modes
- [ ] Pricing and deposit bonus structures
- [ ] Influencer partnerships (who are they working with?)
- [ ] Social media activity and engagement rates
- [ ] SEO rankings for target keywords
- [ ] User reviews and community sentiment (Reddit, Twitter, Trustpilot)
- [ ] Esports sponsorship moves

### Step 3: Document Findings
- Save competitor audit to: `/data/competitor-audits/YYYY-MM-competitor-audit.md`
- Flag urgent competitive threats in Discord #marketing-alerts
- Present highlights in monthly strategy sync

---

## 4. Audience Research Process

### Data Sources
- **Platform Analytics:** DAU/MAU, deposit patterns, case preferences, geo distribution
- **Social Listening:** Twitter mentions, Reddit threads (r/GlobalOffensive, r/csgomarketforum), Discord feedback
- **Creator Feedback:** Monthly check-ins with top 10 partner creators
- **Surveys:** Quarterly user survey (incentivized with free cases or deposit bonus)

### Audience Segmentation
Maintain and update these segments:

| Segment | Behavior | Marketing Approach |
|---|---|---|
| **Whales** | High deposit, frequent play | VIP treatment, exclusive cases, personal outreach |
| **Grinders** | Daily login, mission-focused | Retention content, daily cases, mission-based promos |
| **Content Creators** | Play for content, influence others | Creator program, exclusive early access, promo codes |
| **Casuals** | Occasional play, small deposits | Re-engagement campaigns, bonus-driven activation |
| **New Users** | First 7 days on platform | Onboarding flow, first-deposit bonus, tutorial content |

### Step: Synthesize Into Insights
- Create insight briefs: `/data/audience-insights/YYYY-MM-insights.md`
- Tag each insight with actionable recommendation
- Share with campaign team before major launches

---

## 5. Strategy Development Framework

### 5.1 Strategic Planning Process

```
Research → Insights → Hypotheses → Strategy Brief → Execution Plan → Launch → Measure → Iterate
```

### 5.2 Strategy Brief Template

Every new campaign or initiative requires a strategy brief:

```markdown
# Strategy Brief: [Campaign Name]

## Objective
What are we trying to achieve? (e.g., increase FTDs by 20% in LATAM)

## Insight
What research finding drives this? (e.g., LATAM CS2 viewership up 40% YoY)

## Target Audience
Which segment(s) are we targeting?

## Key Message
One sentence: what do we want the audience to think/feel/do?

## Channels
Where will this run? (Influencer, social, email, in-platform, etc.)

## Budget
Estimated spend and allocation by channel.

## KPIs
How do we measure success? (FTDs, deposit volume, promo code redemptions, etc.)

## Timeline
Key milestones and launch date.
```

Save to: `/outputs/[campaign-name]/strategy-brief.md`

### 5.3 Approval Flow
1. Draft strategy brief → Marketing Lead review
2. Budget approval → CMO / Finance
3. Creative brief → Content team
4. Final sign-off → Launch

---

## 6. Trend Monitoring

### CS2 Ecosystem Signals to Watch
- Steam market price movements (major skin value shifts)
- CS2 game updates (new operations, cases, maps)
- Major tournament schedule (Majors, BLAST, EPL, IEM)
- Valve policy changes (trade holds, market restrictions)
- Regulatory changes in key markets (EU, CIS, LATAM gambling laws)
- Competitor acquisitions or shutdowns

### Tools & Sources
- Steam Market API / third-party trackers (CSFloat, Buff163)
- Google Trends for "CS2 case opening", "CS2 skins"
- HLTV.org for esports calendar and news
- Reddit / Twitter for community pulse
- SimilarWeb / SEMrush for competitor traffic analysis

---

## 7. Output & Deliverables

| Deliverable | Format | Save Location |
|---|---|---|
| Competitor Audit | Markdown report | `/data/competitor-audits/` |
| Audience Insights | Markdown brief | `/data/audience-insights/` |
| Strategy Brief | Markdown from template | `/outputs/[campaign]/` |
| Trend Report | Markdown summary | `/data/trend-reports/` |
| Quarterly Strategy Deck | Slides / Markdown | `/outputs/quarterly-review/` |
