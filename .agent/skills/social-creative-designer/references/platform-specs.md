# Platform Specifications

Exact dimensions, aspect ratios, and composition rules for each social platform.

---

## Twitter/X

| Format | Dimensions | Aspect Ratio | Notes |
|---|---|---|---|
| **Single Image** | 1200×675 px | 16:9 | Most common post format |
| **Card Image** | 800×418 px | 1.91:1 | Link preview cards |
| **Header** | 1500×500 px | 3:1 | Profile banner |

### Composition Rules
- Main subject centered or left-weighted (right side gets cropped on mobile)
- Text must be readable at mobile thumbnail size
- Avoid text in bottom 15% (engagement buttons overlay)
- High contrast — Twitter feed is bright, so dark images STAND OUT

---

## Instagram

| Format | Dimensions | Aspect Ratio | Notes |
|---|---|---|---|
| **Feed Post (Square)** | 1080×1080 px | 1:1 | Grid-friendly |
| **Feed Post (Portrait)** | 1080×1350 px | 4:5 | Takes more screen space — preferred |
| **Story / Reel Cover** | 1080×1920 px | 9:16 | Full screen vertical |
| **Carousel Slide** | 1080×1080 px | 1:1 | Multi-slide format |

### Composition Rules
- Safe zone: keep critical content within center 900×900 px
- Grid aesthetic: all posts should look cohesive in profile grid
- Portrait (4:5) takes 20% more feed space than square — use when possible
- Stories: top 200px and bottom 250px are covered by UI

---

## TikTok

| Format | Dimensions | Aspect Ratio | Notes |
|---|---|---|---|
| **Video Thumbnail** | 1080×1920 px | 9:16 | Vertical full-screen |
| **Cover Image** | 1080×1920 px | 9:16 | Profile grid thumbnail |

### Composition Rules
- Safe zone: center 720×1080 px (top/bottom/sides have UI overlays)
- Text must be inside safe zone — TikTok UI covers edges
- Bottom 300px covered by caption/buttons
- Top 150px covered by "Following/For You" tabs

---

## Discord

| Format | Dimensions | Aspect Ratio | Notes |
|---|---|---|---|
| **Embed Image** | 1200×675 px | 16:9 | Standard announcement image |
| **Server Banner** | 960×540 px | 16:9 | Server boost banner |

### Composition Rules
- Images render inline — moderate size in chat
- Higher detail OK — Discord users view on desktop
- Text can be smaller than Twitter/TikTok
- Dark images blend naturally with Discord's dark theme

---

## YouTube

| Format | Dimensions | Aspect Ratio | Notes |
|---|---|---|---|
| **Thumbnail** | 1280×720 px | 16:9 | Shorts and regular videos |
| **Community Post** | 1200×675 px | 16:9 | Community tab image |

### Composition Rules
- Thumbnails: face/reaction + item + short text (3-4 words max)
- Avoid text in bottom-right (timestamp overlay)
- High saturation + contrast performs best in YouTube's light UI
- The dark neon-purple palette will POP against YouTube's white background

---

## Prompt Composition by Platform

When crafting `generate_image` prompts, always specify the format:

| Platform | Add to Prompt |
|---|---|
| Twitter | "landscape format, 16:9 aspect ratio" |
| Instagram Feed | "square format" or "portrait 4:5 aspect ratio" |
| Instagram Story | "vertical full-screen, 9:16 aspect ratio" |
| TikTok | "vertical format, 9:16, keep text in center safe zone" |
| Discord | "landscape format, 16:9, high detail" |
| YouTube Thumbnail | "landscape 16:9, bold composition, high saturation" |
