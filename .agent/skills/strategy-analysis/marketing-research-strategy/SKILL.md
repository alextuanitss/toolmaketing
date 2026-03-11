---
name: marketing-research-strategy
description: Perform marketing research and formulate strategy for any given brand. Use this skill whenever the user asks to do market research, competitive analysis, audience research, trend analysis, strategy development, or asks to create marketing strategy briefs. Also trigger when the user mentions competitor audits, brand positioning, audience insights, campaign strategy, or growth planning. This skill reads brand context files first, then follows a structured SOP to deliver actionable marketing research and strategy.
---

# Marketing Research & Strategy Skill

A reusable skill that conducts marketing research and develops strategy recommendations for any given brand. Follows a 6-pillar framework from context gathering through strategy delivery.

## Phase 0: Context Optimization (Prerequisite)

Before any research, **always run the Context Optimizer first** to ensure brand context is complete and up to date.

### Check `/context/` files:

```
1. view_file("/context/brand-context.md")
2. view_file("/context/product-offering.md")
3. view_file("/context/growth-marketing.md")
```

### Decision Tree:

| Situation | Action |
|---|---|
| **All 3 files exist and are complete** | Read them → proceed to Phase 1 |
| **Files exist but have `[NEEDS INPUT]` gaps** | Run `context-builder` skill to fill gaps → then proceed |
| **Files missing or empty** | Run `context-builder` skill with whatever input is available → then proceed |
| **No input at all** | Ask user for brand name + website URL → run `context-builder` → then proceed |

### Why This Step?

Research quality depends entirely on context quality. Running the optimizer first ensures:
- Color palette, tone, and audience are standardized (not guessed mid-research)
- Competitors are already identified (saves duplicate research)
- KPIs and channels are documented (strategy builds on real baselines)
- All downstream skills (social, SEO, data) benefit from the same optimized context

> **Rule:** Never skip Phase 0. Even if context files look complete, scan them for `[NEEDS INPUT]` or `[INFERRED]` tags and resolve before researching.

---

## Phase 1 Onward: Research

With optimized context in hand, read all `/context/` files before proceeding:

1. **brand-context.md** — Brand identity, values, target audience, competitive landscape
2. **product-offering.md** — Products, features, pricing, monetization
3. **growth-marketing.md** — Current channels, retention, KPIs, campaigns

Never ask the user questions already answered in context files.

## Research Tools

Use **`search_web`** as the primary research tool — it provides real-time web search with source citations.

**Best practices:**
- Run multiple targeted searches rather than one broad query
- Use specific queries: `"[Brand] competitor analysis 2025"` > `"marketing research"`
- Search for competitors by name for fresh intelligence
- Use `domain` parameter to target specific sources (e.g., `similarweb.com`)

**Supplementary:** Use **`read_url_content`** to deep-dive into specific articles or competitor websites found via search.

## Dynamic Research Framework

Instead of a rigid, hardcoded SOP, dynamically adapt your research framework based on the brand's industry, context, and the user's specific request.

While a standard research flow typically covers **Competitor Landscape, Audience Analysis, Market Trends, SWOT, and Strategic Recommendations**, you MUST:
- **Tailor your focus:** Spend more time on areas critical to the specific brand (e.g., if it's a new tech startup, focus heavily on market education and early adopters).
- **Generate context-specific questions:** Do not just fill out a generic template. Formulate deep, industry-relevant questions to investigate.
- **Adapt the output:** Structure your final Strategy Brief dynamically to highlight the most actionable insights for the user rather than forcing it into a fixed format.

**Reference materials** (Use as inspiration, not strict rules):
- `references/research-pillars.md` for standard detailed research steps.
- `references/strategy-brief-template.md` for structural ideas for the final output.

## File Output

Save the completed strategy brief to:
```
/outputs/[brand-name]-market-research/strategy-report.md
```
If `/outputs/` doesn't exist, create it.

**Data Enrichment:**
If during your research or analysis you identify specific competitors of the user's brand, you must write a detailed competitor profile into `/data/competitors.md` (creating the file if it does not exist).

## Quality Standards

- **Always cite sources** — Every claim traces back to a search result or context file
- **Be specific** — "Increase social engagement by 20%" > "improve social media"
- **Be actionable** — Every recommendation has a clear next step
- **Be honest** — Flag when data is limited; never fabricate
- **Be current** — Prioritize data from the last 12 months
- **Use tables** — Structure comparisons for easy scanning
