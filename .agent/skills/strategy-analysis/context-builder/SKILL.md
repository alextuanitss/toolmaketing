---
name: context-builder
description: Standardize and optimize raw customer input into structured context files for the entire marketing kit. Use when customers provide brand information, products, branding, or when setting up context for a new project. Triggers on mentions of "setup project", "brand setup", "onboarding", "standardize", "context setup", "brand input", "initialize brand".
---

# Context Builder Skill

Takes raw customer input (text, URLs, files, images) → analyzes, enriches, standardizes → outputs structured context files that all other skills read and use.

## Why This Skill?

Customers typically provide information that is:
- **Incomplete** — missing color palette, missing target audience
- **Unstructured** — long text, disorganized, redundant
- **Contradictory** — says "targeting Gen-Z" but uses corporate tone
- **Missing visual specs** — only has a logo, no color hex codes

This skill solves all of the above.

## Tools Used

| Tool | Purpose |
|---|---|
| `view_file` | Read existing input files (PDF, MD, CSV) |
| `read_url_content` | Scrape customer website to extract info |
| `search_web` | Supplementary research: competitors, industry benchmarks |
| `write_to_file` | Output standardized context files |

## 5-Phase Process

### Phase 1: Collect

**Scan customer input:**
```
1. list_dir("/inputs/") → list all raw files provided by the customer (documents, branding guidelines, etc.)
2. view_file(...) → read the contents of all files found in the `/inputs/` directory
```

**From website URL:**
```
1. read_url_content("[customer website]")
2. Extract: colors from CSS, fonts, messaging, tone
3. Note: products, pricing, features
```

**Ask the customer** (if missing — max 5 questions per round):
1. "What's your brand name? Tagline/slogan?"
2. "Main products/services and key differentiators?"
3. "Who is your target audience?"
4. "Do you have existing branding (colors, fonts, logo)?"
5. "Current marketing goals?"

### Phase 2: Research

**Supplement from web:**
```
search_web("[brand name] + reviews")
search_web("[industry] + market benchmarks 2026")
search_web("[competitor 1] vs [competitor 2]")
```

**Smart inference:**
| Have | → Infer |
|---|---|
| Website URL | → Color palette, fonts, messaging style |
| Product + price | → Target audience, positioning |
| Industry | → KPI benchmarks, competitor landscape |
| Logo | → Color palette, brand personality |

### Phase 3: Standardize

Consolidate into **10 standard files** across 3 directories:

#### 1. Context (`/context/`)
- **`brand-context.md`**: Identity overview, visual identity, target audience, active channels.
- **`brand-voice.md`**: Style, language, personality, keywords, avoids.
- **`growth-marketing.md`**: KPIs, current strategy, budget, challenges.
- **`product-offering.md`**: Product categories, selling points, pricing.

#### 2. Data (`/data/`)
- **`list-products.md`**: Detailed list of products or services.
- **`brand-profile.md`**: In-depth brand profile and history.
- **`competitors.md`**: If your analysis of the input data finds the user's competitors, you MUST create this file and write a detailed competitor analysis (strengths, weaknesses, market positioning) here.

#### 3. Examples (`/examples/`)
- **`social-storytelling.md`**: Examples of social storytelling frameworks and post structures.
- **`top-performances.md`**: Archive of top-performing content and metrics.
- **`lesson-learned.md`**: Past marketing lessons learned, what to avoid, what to double down on.

### Phase 4: Optimize

**Suggest improvements when missing:**
- No tagline → suggest 3 options
- No color palette → suggest palette matching industry
- No target → suggest segments from product data
- No KPIs → suggest industry benchmarks

**Consistency check:**
- Brand voice ↔ Visual style ↔ Target audience aligned?
- Colors have sufficient web contrast? (WCAG AA)
- Messaging matches positioning?

**Mark gaps:**
- Missing info → `[NEEDS INPUT: reason]`
- Inferred info → `[INFERRED: source]`
- Suggestions → `[SUGGESTED: options]`

### Phase 5: Output

1. Create/update the 10 standard files across `/context/`, `/data/`, and `/examples/`.
2. Summarize for customer:
   - ✅ What was standardized
   - ⚠️ Gaps that need input
   - 💡 Improvement suggestions
3. List next steps

## Output Format

```text
/context/
├── brand-context.md       ← Identity overview, visual identity, target audience, active channels
├── brand-voice.md         ← Style, language, personality, keywords, avoids
├── growth-marketing.md    ← KPIs, current strategy, budget, challenges
└── product-offering.md    ← Product categories, selling points, pricing

/data/
├── list-products.md       ← Detailed product directory
├── brand-profile.md       ← Brand history and full profile 
└── competitors.md         ← Competitor analysis (Required if competitors are found in input)

/examples/
├── social-storytelling.md ← Storytelling frameworks and formulas
├── top-performances.md    ← Historical top-performing content
└── lesson-learned.md      ← Key takeaways and things to avoid
```

## Example Workflow

**Customer input:**
> "We're ABC Coffee, selling specialty coffee online. Targeting young people 25-35 who like healthy lifestyle. Website: abccoffee.com. Want to increase brand awareness on social media."

**Agent actions:**
1. `read_url_content("abccoffee.com")` → extract colors, products, pricing
2. `search_web("specialty coffee market Vietnam 2026")` → industry data
3. `search_web("ABC Coffee reviews")` → reputation check
4. Consolidate → create the 10 standard context files across `/context/`, `/data/`, and `/examples/`
5. Suggest: earth-tone palette, casual-warm tone, focus Instagram + TikTok
6. Mark: `[NEEDS INPUT: monthly marketing budget]`

## Quality Checklist

- [ ] All required context files created in `/context/`, `/data/`, and `/examples/`
- [ ] Color palette has: primary, secondary, background, text (with hex codes)
- [ ] Font specified (or suggested)
- [ ] Style direction clear (1-2 keywords)
- [ ] Tone of voice defined
- [ ] At least 1 target segment
- [ ] Gaps marked `[NEEDS INPUT]`
- [ ] Inferences marked `[INFERRED]`
- [ ] Suggestions marked `[SUGGESTED]`
