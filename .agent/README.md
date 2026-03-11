# AI Marketing Kit

A modular AI agent system for end-to-end marketing operations. 4 specialized agents orchestrate 9 skills to deliver research, content, visuals, data analysis, and presentations — all from a single project folder.

---

## Architecture

```
                    ┌──────────────────┐
                    │  /context/ files  │  ← Single source of truth
                    └────────┬─────────┘
                             │ reads
        ┌────────────────────┼────────────────────┐
        │                    │                     │
  ┌─────▼──────┐    ┌───────▼────────┐   ┌───────▼────────┐
  │  Context    │    │  Social Media  │   │      SEO       │
  │  Optimizer  │    │   Producer     │   │  Specialist    │
  │             │    │                │   │                │
  │ context-    │    │ social-media-  │   │ keyword-       │
  │ builder     │    │ content        │   │ search         │
  │             │    │ social-        │   │ branded-       │
  │             │    │ creative-      │   │ visual         │
  │             │    │ designer       │   │                │
  │             │    │ campaign-      │   └────────────────┘
  │             │    │ presenter      │
  └─────────────┘    └───────────────┘   ┌────────────────┐
                                          │  Data Analyst  │
                                          │                │
                                          │ data-analysis  │
                                          │ deck-creation  │
                                          └────────────────┘
```

---

## Agents

| Agent | Role | Skills | Trigger |
|---|---|---|---|
| **Context Optimizer** | Standardizes raw customer input into structured context files | `context-builder` | "brand setup", "onboarding", "setup project" |
| **Social Media Producer** | End-to-end social campaign execution: copy → visuals → pages | `social-media-content` + `social-creative-designer` + `campaign-presenter` | "create posts", "campaign", "social content" |
| **SEO Specialist** | Keyword research, content planning, and branded visual assets | `keyword-search` + `branded-visual` | "SEO", "keyword research", "banner", "thumbnail" |
| **Data Analyst** | Analyze datasets, build dashboards, and create data report decks | `data-analysis` + `deck-creation` | "analyze data", "dashboard", "weekly report deck" |

Agent definitions: `.agent/agents/`

---

## Skills

### 🧠 Foundation

| Skill | What It Does | Key Output |
|---|---|---|
| `context-builder` | Raw input → 3 standardized context files | `/context/brand-context.md`, `product-offering.md`, `growth-marketing.md` |

### 📱 Social Media Production

| Skill | What It Does | Key Output |
|---|---|---|
| `social-media-content` | Write on-brand posts using storytelling frameworks | Post copy with hooks, CTAs, hashtags |
| `social-creative-designer` | Design platform-optimized social visuals | PNG images via `generate_image` |
| `campaign-presenter` | Build campaign decks + landing pages | Standalone HTML files |

### 🔍 SEO & Branding

| Skill | What It Does | Key Output |
|---|---|---|
| `keyword-search` | Keyword research, search intent analysis, content planning | Keyword reports + content plans |
| `branded-visual` | Create banners, thumbnails, infographics, OG images | PNG images via `generate_image` |

### 📊 Data & Reporting

| Skill | What It Does | Key Output |
|---|---|---|
| `data-analysis` | Analyze datasets, generate interactive dashboards | Chart.js HTML dashboards |
| `deck-creation` | Data-driven slide decks (weekly/monthly/post-mortem) | HTML slide presentations |

### 🔬 Research

| Skill | What It Does | Key Output |
|---|---|---|
| `marketing-research-strategy` | Market research, competitive analysis, SWOT, strategy | Strategy briefs (Markdown) |

---

## Project Structure

```
.agent/
├── README.md                                    ← You are here
├── agents/
│   ├── context-optimizer.md                     # Input standardization
│   ├── social-media-producer.md                 # Social campaign execution
│   ├── seo-specialist.md                        # SEO + Visual branding
│   └── data-analyst.md                          # Data + Reporting
└── skills/
    ├── context-builder/
    │   ├── SKILL.md
    │   └── references/context-templates.md
    │
    ├── social-media-content/
    │   ├── SKILL.md
    │   └── references/
    │       ├── brand-guidelines.md              # Voice, tone, language rules
    │       ├── storytelling-frameworks.md        # 6 narrative frameworks
    │       └── top-posts-patterns.md            # 7 proven content patterns
    │
    ├── social-creative-designer/
    │   ├── SKILL.md
    │   └── references/
    │       ├── platform-specs.md                # Dimensions per platform
    │       └── prompt-templates.md              # 8 generate_image templates
    │
    ├── campaign-presenter/
    │   ├── SKILL.md                             # Presentations + Landing Pages
    │   ├── assets/shared-styles.css             # Shared CSS variables
    │   ├── references/
    │   │   ├── presentation-template.md         # Slide deck HTML template
    │   │   ├── slide-components.md              # 9 reusable slide components
    │   │   ├── landing-page-template.md         # Landing page HTML template
    │   │   └── page-components.md               # 7 landing page sections
    │   └── scripts/minify.sh                    # HTML minifier
    │
    ├── keyword-search/
    │   ├── SKILL.md
    │   └── references/
    │       ├── seo-checklist.md                 # On-page SEO checklist
    │       └── keyword-tools.md                 # Research methodology
    │
    ├── branded-visual/
    │   ├── SKILL.md
    │   └── references/
    │       ├── visual-types.md                  # Specs per visual type
    │       └── brand-templates.md               # Prompt templates
    │
    ├── data-analysis/
    │   ├── SKILL.md
    │   └── references/
    │       ├── analysis-methods.md              # 7 analysis techniques
    │       └── dashboard-templates.md           # Chart.js HTML templates
    │
    ├── deck-creation/
    │   ├── SKILL.md
    │   └── references/
    │       ├── deck-structures.md               # Structure per deck type
    │       └── chart-components.md              # Chart.js components
    │
    └── marketing-research-strategy/
        ├── SKILL.md
        └── references/
            ├── research-pillars.md              # 5 research pillars
            └── strategy-brief-template.md       # Output template
```

---

## Setup

### For a new project

1. Copy the `.agent/` folder to your project root
2. Run the **Context Optimizer** to set up brand context:
   > "Setup project for [brand name]. Website: [url]"
3. This creates `/context/` files that all skills read automatically
4. Start using any agent:
   > "Create 5 Instagram posts for our product launch"
   > "Do keyword research for our blog"
   > "Analyze this data and build a dashboard"

### Context files

All agents read from standardized context files:

```
/context/
├── brand-context.md         # Identity, palette, voice, audience, channels
├── product-offering.md      # Products, USPs, competitors
└── growth-marketing.md      # KPIs, channels, budget, strategy
```

> **No context files?** The Context Optimizer will create them from any input — a URL, a description, or a conversation.

---

## Tools Required

| Tool | Used By |
|---|---|
| `search_web` | Research, SEO, trend discovery |
| `read_url_content` | Website scraping, data gathering |
| `generate_image` | Visual asset creation |
| `view_file` | Reading inputs and context |
| `write_to_file` | All output delivery |

---

## Visual Theme

All visual outputs dynamically read the brand palette from `/context/brand-context.md`. If no context exists, a dark neutral default is applied:

| Role | Default | Hex |
|---|---|---|
| Primary | Indigo | `#6366F1` |
| Background | Dark | `#0F0F14` |
| Surface | Charcoal | `#1C1C28` |
| Accent Warm | Amber | `#F59E0B` |
| Accent Cool | Cyan | `#22D3EE` |
| Positive | Green | `#22C55E` |
| Negative | Red | `#EF4444` |

> **To customize:** Set your palette in `/context/brand-context.md`. All skills will pick it up automatically.

---

## Output Structure

All deliverables are saved to `/outputs/`:

```
/outputs/
├── [brand]-social-campaigns/        ← Social posts + creatives
├── [brand]-social-content/          ← Individual content pieces
├── [brand]-presentations/           ← Decks
├── [brand]-pages/                   ← Landing pages
├── [brand]-seo/                     ← Keyword reports, audits
├── [brand]-visuals/                 ← Banners, thumbnails, OG images
├── [brand]-reports/                 ← Data report decks
└── quarterly-review/                ← Full quarterly review packages
```
