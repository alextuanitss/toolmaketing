---
name: branded-visual
description: Create visual assets following brand guidelines for SEO, content marketing, and social media. Use when creating banners, thumbnails, infographics, OG images, featured images, or any image that must follow brand identity. Triggers on mentions of "banner", "thumbnail", "infographic", "OG image", "featured image", "brand visual", "branded graphic", "visual asset".
---

# Branded Visual Skill

Create professional visual assets consistent with the project's brand guidelines. Focused on images for SEO, content marketing, and brand identity.

> **Different from `social-creative-designer`:** This skill creates assets for web/SEO/email (banners, thumbnails, infographics). `social-creative-designer` specializes in social media posts.

## Read Context First

Before creating any visual, **always** read brand context:
1. `/context/brand-context.md` — Brand identity, color palette, typography
2. If no brand-context exists → ask user for brand guidelines

**From brand-context, determine:**
- Color palette (primary, secondary, accent colors)
- Fonts & typography rules
- Style direction (minimal? bold? playful? corporate?)
- Logo usage guidelines

## Tools

| Tool | Purpose |
|---|---|
| `generate_image` | Create images |
| `search_web` | Find reference images, style inspiration |
| `read_url_content` | Read brand guidelines |

## Visual Types

| Type | Size | Use Case |
|---|---|---|
| Blog Hero / Featured Image | 1200×630 px | Blog header, article image |
| Infographic | 800×2000+ px | Data visualization, process |
| YouTube Thumbnail | 1280×720 px | Video thumbnail |
| OG Image (Social Share) | 1200×630 px | Link preview when shared |
| Email Banner | 600×200 px | Newsletter header |
| Display Ad | 728×90, 300×250, 160×600 | Banner ads |

See detailed specs at `references/visual-types.md`.

## Process

### Step 1: Understand the Brief
- **Which visual type?** (banner, thumbnail, infographic...)
- **Purpose?** (SEO, email, ads, wiki...)
- **Topic/content?**
- **Text to display?**

### Step 2: Determine Brand Style
Read brand-context → build style tokens:
```
[Colors: primary = ?, secondary = ?, background = ?]
[Style: ?, ?, ?]
[Mood: ?, ?, ?]
```

### Step 3: Craft the Prompt
```
[Subject: specific topic]
[Style: from brand direction]
[Colors: from brand palette]
[Text: headline if needed]
[Format: size per visual type]
[Quality: high quality, sharp details]
```

See templates at `references/brand-templates.md`.

### Step 4: Generate & Review
1. Generate with `generate_image`
2. Review against brand checklist
3. Adjust prompt if off-brand
4. Deliver with descriptive filename

### Step 5: Deliver
```
/outputs/[project]-visuals/[type]/[descriptive-name].png
```

## Quality Checklist

- [ ] Follows brand color palette
- [ ] Text is readable
- [ ] Correct dimensions for visual type
- [ ] Logo/brand name placed appropriately
- [ ] No competitor branding visible
- [ ] Consistent style with other visuals in the same project

## References

| File | Purpose |
|---|---|
| `references/visual-types.md` | Specs & requirements per visual type |
| `references/brand-templates.md` | Prompt template patterns |
