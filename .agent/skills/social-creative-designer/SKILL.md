---
name: social-creative-designer
description: Generate social media visual creatives from post copy or content direction. Use this skill whenever the user needs social media graphics, ad visuals, post images, story covers, or any visual asset for social platforms. Designs platform-optimized visuals aligned with brand guidelines. Uses the generate_image tool for generation, with Banana Prompts (bananaprompts.xyz) for prompt inspiration.
---

# Social Creative Designer Skill

Generate on-brand social media visual creatives from post copy or content direction. Designs platform-specific visuals aligned with the project's brand identity.

## Read Context First

**Always** read brand context before creating any visual:
1. `/context/brand-context.md` — Color palette, typography, style direction
2. If unavailable → ask user for brand guidelines

**From brand-context, determine:**
- **Color palette**: primary, secondary, accent, background
- **Style direction**: minimal / bold / corporate / playful / premium / dark
- **Typography**: font, weight, casing preferences
- **Visual effects**: glow, gradient, flat, 3D...

## Visual Generation Tools

### Primary: `generate_image`
Built-in image generation tool. Use for all visual asset creation.

### Inspiration: Banana Prompts (bananaprompts.xyz)
Community-driven prompt library. Use for:
- `read_url_content` on `https://www.bananaprompts.xyz/explore` for style references
- `search_web` with `"bananaprompts.xyz [style keyword]"` for specific styles

## Platform Specifications

Read `references/platform-specs.md` for detailed size, format, and composition rules per platform.

## Prompt Engineering

Read `references/prompt-templates.md` for curated prompt templates per content type.

## Process: From Copy to Creative

### Step 1: Understand the Brief
- **What's the post about?** (win highlight, giveaway, promo, launch, etc.)
- **Which platform?** (Twitter, Instagram, TikTok, Discord, YouTube)
- **What's the CTA?** (link, code, follow, etc.)
- **Specific items to feature?**

### Step 2: Select Visual Template
Match content type to visual approach — adapt to brand style:

| Content Type | Visual Approach |
|---|---|
| Product Highlight | Item showcase with brand accent glow |
| Giveaway | Bold text + prize items on brand bg |
| Competition/Battle | Split screen + competitive energy |
| Promo Code | Clean code display + brand accent |
| Partnership | Co-branding + action imagery |
| Feature Showcase | Screenshots with brand UI highlights |
| Community Spotlight | User content with brand overlay |

### Step 3: Craft the Prompt
Build with brand tokens:
```
[Subject/Scene description]
[Style: from brand-context style direction]
[Composition: platform-specific framing]
[Colors: background = {{bg-color}}, accents = {{primary-color}}]
[Effects: from brand visual language]
[Format: square/portrait/landscape per platform]
```

### Step 4: Generate & Iterate
1. Generate the initial image
2. Review against brand palette and style
3. If off-brand, adjust prompt and regenerate
4. Deliver with platform-specific filename

### Step 5: Deliver
```
/outputs/[project]-creatives/[campaign-or-date]/[platform]_[type]_[subject].png
```

## Quality Checklist

- [ ] Aligned with brand color palette
- [ ] Text readable against background
- [ ] Correct aspect ratio for target platform
- [ ] No competitor branding visible
- [ ] Brand name/logo placement appropriate
- [ ] Visual energy matches the copy
- [ ] Legal disclaimers included where required
