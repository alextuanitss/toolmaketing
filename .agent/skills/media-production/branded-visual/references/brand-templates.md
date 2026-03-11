# Brand Visual Prompt Templates

Prompt patterns for the `generate_image` tool. Replace `{{...}}` placeholders with values from brand-context.

## How to Use

1. Read `/context/brand-context.md` to get:
   - `{{primary-color}}` — Main accent color
   - `{{bg-color}}` — Background color
   - `{{style}}` — Style direction (minimal/bold/corporate/playful...)
   - `{{mood}}` — Mood keywords

2. Replace placeholders in templates → use as `generate_image` prompt

---

## 1. Blog Hero Banner

```
[Topic-specific subject], {{style}} composition,
{{bg-color}} or dark background,
{{primary-color}} accent lighting,
clean open space on left side for text overlay,
16:9 aspect ratio, high quality digital illustration,
professional and modern
```

## 2. Infographic Header

```
Abstract geometric background with flowing data visualization elements,
{{bg-color}} background,
{{primary-color}} flowing lines and nodes,
subtle accent sparkles,
{{style}} aesthetic,
wide horizontal composition, high quality
```

## 3. YouTube Thumbnail Background

```
[Subject] in dramatic {{primary-color}} lighting,
dark background with energy particles,
high contrast, cinematic composition,
bold and eye-catching,
space on left for text overlay,
16:9 aspect ratio
```

## 4. OG Image Template

```
Minimalist background with subtle brand gradient,
{{primary-color}} to dark transition,
clean geometric accent shapes,
professional feel, centered composition,
space for text overlay, 1.91:1 aspect ratio
```

## 5. Email Banner

```
Wide horizontal banner with gradient background,
{{primary-color}} glow accent,
minimalist and clean design,
professional aesthetic, 3:1 aspect ratio
```

## 6. Product Showcase

```
[Product name] centered on dark pedestal,
dramatic {{primary-color}} backlighting,
floating particles and light rays,
premium luxury presentation,
high quality product photography style
```

---

## Prompt Modifiers

### Mood
| Mood | Tokens |
|---|---|
| **Professional** | clean, corporate, trustworthy, minimal |
| **Energetic** | dynamic, vibrant, explosive, high energy |
| **Premium** | luxury, elegant, sophisticated, high-end |
| **Tech** | futuristic, digital, data, circuit, grid |
| **Playful** | colorful, fun, friendly, approachable |

### Quality
Always add: `high quality, sharp details, professional`

### Avoid
Always add: `no watermark, no blur, no low quality`
