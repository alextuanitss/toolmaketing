---
name: social-media-content
description: Generate on-branded social media content for any given topic or direction. Use this skill whenever the user asks to create social media posts, write social content, draft tweets, create Instagram captions, write TikTok scripts, or plan social media campaigns. Also trigger when the user mentions content calendars, social copy, engagement posts, giveaway posts, or branded content creation. This skill reads brand context and content examples first, finds trending conversations, then drafts platform-specific posts using proven storytelling frameworks.
---

# Social Media Content Skill

Generate on-branded, high-performing social content using proven patterns from the `/examples/` folder and brand context. Combines trending topic discovery with storytelling frameworks to create posts that feel native to each platform.

## Before Starting: Context Check

### Step 1: Read Brand Context
Check for these files in the project's `/context/` directory:

1. **brand-context.md** — Brand identity, values, target audience, competitive landscape
2. **brand-voice.md** — Tone, messaging guidelines, do's and don'ts
3. **product-offering.md** — Products, features, pricing, monetization
4. **growth-marketing.md** — Current channels, retention, KPIs, campaigns

**If key context files exist:** Read all of them. Never produce content that contradicts the brand voice or misrepresents the product.

**If key context files are missing or empty:** Ask the user focused questions:
- What brand/product is this content for?
- What's the brand voice? (casual, professional, hype, etc.)
- What platforms are we posting on?
- Any compliance requirements? (18+, disclaimers, etc.)

### Step 2: Read Content Examples
Check for example files in the project's `/examples/` directory:

- **top-social-posts.md** — High-performing post patterns, format breakdowns, benchmarks
- **social-content-storytelling-frameworks.md** — 5 storytelling frameworks with copy templates

**If example files exist:** Read them to learn the proven patterns, hooks, and structures before drafting any content.

**If example files are missing:** Use the built-in framework knowledge from `references/content-frameworks.md`.

## Research Tools

Use **`search_web`** to find trending conversations and hot topics relevant to the brand.

**How to research trends:**
- `"[industry] trending topics this week"` — Broad trend scan
- `"[brand name] Twitter"` — What people say about the brand
- `"CS2 news today"` — Industry news for timely hooks
- `"[competitor name] social media"` — What competitors are posting
- Use `domain` parameter: `domain: "reddit.com"` for community pulse

**Supplementary:** Use **`read_url_content`** to deep-dive into trending articles or competitor posts.

## Content Generation Process

### Step 1: Trend Discovery
Search for 3-5 trending topics relevant to the brand:
- Industry news and events
- Community discussions (Reddit, Discord, Twitter)
- Competitor activity
- Seasonal/cultural moments
- Platform-specific trends (TikTok sounds, Twitter memes)

### Step 2: Topic Selection
For each trending topic, evaluate:
- **Relevance** — Does this connect to the brand naturally?
- **Timeliness** — Is this still hot or yesterday's news?
- **Brand-fit** — Can we comment on this authentically?
- **Engagement potential** — Will the audience care?

Select the top 2-3 topics that score highest across all criteria.

### Step 3: Framework Selection
Match each topic to the best storytelling framework:

| Framework | Best For | Trigger |
|---|---|---|
| **Before → After** | Win highlights, success stories | User pulled rare skin, major upgrade |
| **Tension → Release** | Case openings, upgrade clips | High-stakes moment with uncertain outcome |
| **Us vs. Them** | Case battles, competitions | PvP content, tournament results |
| **Day in the Life** | Daily cases, casual features | Everyday relatable moments |
| **Stats & Proof** | Trust building, mythbusting | Addressing FUD, onboarding new users |
| **Hype Train** | Launches, events, milestones | New case drop, esports event, big announcement |

**Reference files:**
- `references/brand-guidelines.md` — Voice, tone, language rules
- `references/storytelling-frameworks.md` — 6 narrative architectures + hooks
- `references/top-posts-patterns.md` — 7 proven patterns from top posts

### Step 4: Draft Content
For each selected topic + framework, draft platform-specific posts:

**For each post, specify:**
- **Platform** — Twitter/X, Instagram, TikTok, Discord, etc.
- **Format** — Static image, video, carousel, thread, story
- **Hook** — First line that stops the scroll (most important element)
- **Body** — The story/message using the selected framework
- **CTA** — Clear call to action (link, code, follow, RT)
- **Hashtags** — 3-5 relevant tags (platform-dependent)
- **Visual Direction** — What the accompanying image/video should show

### Step 5: Compliance Check
Before finalizing, verify every post against:
- [ ] Matches brand voice (check `brand-voice.md`)
- [ ] 18+ disclosure included where required
- [ ] No guaranteed winnings language
- [ ] Sponsored/ad labels if applicable
- [ ] Responsible gaming mention for gambling-adjacent content
- [ ] CTA link is correct
- [ ] Promo code is valid/current

## Output Format

Save the output as a markdown file with this structure:

```markdown
# Social Content Brief: [Topic/Campaign Name]

**Date:** [Current date]
**Prepared by:** Social Media Content Agent
**Brand:** [Brand name]
**Platforms:** [Target platforms]

---

## Trending Conversations Discovered

### Trend 1: [Topic]
- **Source:** [Where discovered]
- **Why it matters:** [Relevance to brand]
- **Timeliness:** 🔴 Hot now / 🟡 This week / 🟢 Evergreen

### Trend 2: [Topic]
[Same structure]

---

## Drafted Posts

### Post 1: [Title]
- **Platform:** [e.g., Twitter/X]
- **Framework:** [e.g., Tension → Release]
- **Tied to Trend:** [Which trend this connects to]
- **Format:** [Static / Video / Carousel / Thread]

**Copy:**
\```
[The actual post copy]
\```

**Visual Direction:**
[Description of what the image/video should show]

**Hashtags:** [Tags]

### Post 2: [Title]
[Same structure]

---

## Content Calendar Suggestion

| Day | Post | Platform | Framework | Priority |
|---|---|---|---|---|
| [Day] | [Post title] | [Platform] | [Framework] | High/Medium/Low |
```

## File Output

Save to: `/outputs/[brand-name]-social-content/[topic-or-date]-content-brief.md`

If `/outputs/` doesn't exist, create it.

## Quality Standards

- **Hook is everything** — If the first line doesn't stop the scroll, the post fails
- **Platform-native** — Twitter copy ≠ Instagram copy ≠ TikTok script
- **Brand voice always** — Every word must sound like the brand, not a generic marketer
- **Video > Static** — Except for giveaways where clean graphics win
- **Sound matters** — Always specify audio direction for video content
- **CTA every post** — Even "cool" content needs a link or code
- **Community > Broadcasting** — Posts that celebrate users outperform self-promotion
- **18+ always disclosed** — Compliance is part of the story, not an afterthought
