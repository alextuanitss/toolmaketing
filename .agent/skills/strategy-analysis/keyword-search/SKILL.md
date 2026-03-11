---
name: keyword-search
description: Keyword research, search intent analysis, and SEO optimization for content marketing. Use when you need keyword research, competitor SEO analysis, content auditing, SEO-driven content planning, or on-page optimization. Triggers on mentions of "keyword research", "SEO", "search volume", "ranking", "content gap", "search intent", "meta tags", "on-page optimization".
---

# Keyword Search Skill

Comprehensive keyword research and SEO optimization for all marketing content. From search intent analysis to content strategy recommendations based on keyword data.

## Read Context First

Before researching, **always** read context files if available:
- `/context/brand-context.md` — Understand the brand, products, audience
- `/context/product-offering.md` — Products & features for keyword alignment
- `/data/competitor-analysis.md` — Competitors for keyword gap discovery

## Tools Used

| Tool | Purpose |
|---|---|
| `search_web` | Find keyword ideas, search trends, competitor SEO |
| `read_url_content` | Analyze competitor content, scrape SERP data |
| `view_file` | Read existing content for SEO audit |
| `write_to_file` | Output keyword research reports |

## Keyword Research Process

### Step 1: Collect Keyword Seeds

Identify seed keywords from briefs, products, competitors, and customer questions.

**Methods:**
```
1. search_web("keyword ideas [topic] site:ahrefs.com OR site:semrush.com")
2. search_web("[product] + related searches")
3. search_web("people also ask [topic]")
4. read_url_content on competitor pages → extract headings & keywords
```

### Step 2: Analyze Search Intent

| Intent | Description | Example | Content Type |
|---|---|---|---|
| **Informational** | Looking for information | "what is X", "how to Y" | Blog, guide, wiki |
| **Navigational** | Looking for a specific page | "[brand] login" | Landing page |
| **Transactional** | Ready to take action | "buy X online", "sign up Y" | Product page, CTA |
| **Commercial** | Comparing before deciding | "X vs Y", "Z review" | Comparison, review |

### Step 3: Evaluate Keywords

| Criteria | How to Evaluate |
|---|---|
| **Search Volume** | Estimate from `search_web` suggestions & related searches |
| **Competition** | SERP analysis: who ranks? authority? content depth? |
| **Relevance** | Directly related to product/campaign? |
| **Opportunity** | Content gap — competitors haven't covered well? |

**Priority Scale:**
- 🟢 **High** — Good volume + Low competition + High relevance
- 🟡 **Medium** — 2 of 3 criteria met
- 🔴 **Low** — Low volume or too competitive

### Step 4: Create Keyword Clusters

Group keywords by topic → content pillars:

```
Cluster: "[Main Topic]"
├── Pillar: "[Main keyword]" (pillar page)
├── Support: "[related keyword 1]"
├── Support: "[related keyword 2]"
└── Support: "[related keyword 3]"
```

### Step 5: Content Plan Recommendations

| Keyword | Intent | Priority | Content Type | Suggested Title |
|---|---|---|---|---|
| [keyword] | [intent] | 🟢/🟡/🔴 | Blog/Guide/Page | [title] |

### Step 6: SEO Audit (If Existing Content)

See full checklist at `references/seo-checklist.md`.

## Output Format

```
/outputs/[project]-seo/keyword-research-[topic].md
/outputs/[project]-seo/seo-audit-[page].md
/outputs/[project]-seo/content-plan-[quarter].md
```

## References

| File | Purpose |
|---|---|
| `references/seo-checklist.md` | Complete on-page SEO checklist |
| `references/keyword-tools.md` | Research tools & methodology |
