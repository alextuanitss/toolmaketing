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

**Scan existing input:**
```
1. view_file("/data/") → read all available files
2. view_file("/context/") → check current context
3. Read any files the customer provides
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

Consolidate into **3 standard files**:

#### File 1: `/context/brand-context.md`
- Brand identity (name, tagline, values)
- Visual identity (color palette with hex codes, typography, style direction)
- Tone of voice (style, language, keywords)
- Target audience (segments, demographics)
- Active channels (social, web, email)

#### File 2: `/context/product-offering.md`
- Products/services (name, description, price, USP)
- Unique selling points
- Key competitors (strengths, weaknesses)

#### File 3: `/context/growth-marketing.md`
- Current KPIs vs targets
- Marketing channels & budget allocation
- Current strategy
- Challenges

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

1. Create/update 3 files in `/context/`
2. Summarize for customer:
   - ✅ What was standardized
   - ⚠️ Gaps that need input
   - 💡 Improvement suggestions
3. List next steps

## Output Format

```
/context/brand-context.md       ← All agents read this
/context/product-offering.md    ← Marketing & SEO agents
/context/growth-marketing.md    ← Data Analyst & CMO
```

## Example Workflow

**Customer input:**
> "We're ABC Coffee, selling specialty coffee online. Targeting young people 25-35 who like healthy lifestyle. Website: abccoffee.com. Want to increase brand awareness on social media."

**Agent actions:**
1. `read_url_content("abccoffee.com")` → extract colors, products, pricing
2. `search_web("specialty coffee market Vietnam 2026")` → industry data
3. `search_web("ABC Coffee reviews")` → reputation check
4. Consolidate → create 3 context files
5. Suggest: earth-tone palette, casual-warm tone, focus Instagram + TikTok
6. Mark: `[NEEDS INPUT: monthly marketing budget]`

## Quality Checklist

- [ ] All 3 context files created
- [ ] Color palette has: primary, secondary, background, text (with hex codes)
- [ ] Font specified (or suggested)
- [ ] Style direction clear (1-2 keywords)
- [ ] Tone of voice defined
- [ ] At least 1 target segment
- [ ] Gaps marked `[NEEDS INPUT]`
- [ ] Inferences marked `[INFERRED]`
- [ ] Suggestions marked `[SUGGESTED]`
