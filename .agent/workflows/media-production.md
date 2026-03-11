---
description: Produce media assets based on a content plan using the Multi-Agent Architecture, ensuring brand alignment and visual quality control.
---

## Overview
This workflow governs the creation of visual media assets from an approved content plan, routing it through a specialized assembly line of 4 distinct AI Media Agents to ensure maximum visual quality, brand compliance, and perfect contextual fit.

## Pre-requisites
- Ensure `brand-context.md` and related visual guidelines exist in the `/context/` directory.

## Execution Steps

### 1. The Strategy Phase (`visual-strategist.md`)
- **Input:** The approved `final-content-plan.md` containing final post copy.
- **Action:** The Visual Strategist FIRST reads visual guidelines and context, then analyzes the platform, tone, and text of each post to conceptualize the visual assets needed. It formulates highly specific, platform-optimized visual prompts (e.g., `[Subject] [Style] [Format]`).
- **Output:** Transforms the ideas into a raw blueprint detailing the visual strategy. This file is saved to `/outputs/[campaign name]/visual-blueprint.md`.

### 2. The Verification Phase (`visual-guardian.md`)
- **Input:** The raw `visual-blueprint.md` from the Strategist.
- **Action:** The Visual Guardian reviews every prompt against Brand Guidelines to ensure compliance. It injects mandatory brand elements (colors, vibe) and critical negative prompts (forbidden visual elements) to prevent off-brand generation.
- **Output:** 
  - *If it fails:* The blueprint is sent back to the Visual Strategist for revision.
  - *If it passes:* An approved blueprint is generated and saved to `/outputs/[campaign name]/approved-visual-blueprint.md` ready for generation.

### 3. The Execution Phase (`ai-designer.md`)
- **Input:** The `approved-visual-blueprint.md`.
- **Action:** The AI Designer reads the prompt and determines the appropriate visual style dynamically by combining the `brand-context.md` from `/context/` with the visual blueprint. It formulates the final instruction and executes the `generate_image` tool.
- **Output:** The generated `.png` or `.webp` image assets are saved to the campaign's images directory with a `draft_` prefix (e.g. `/outputs/[campaign name]/images/draft_post1.png`).

### 4. The Quality Assurance Phase (`visual-qa-scorer.md`)
- **Input:** The generated images and the original `final-content-plan.md`.
- **Action:** The Visual QA Scorer grades the images against the `visual-scoring-rubric.md` out of 40 points (Photorealism, Brand Alignment, Prompt Adherence, Contextual Fit).
- **Output:**
  - *Score < 32/40:* Rejected. The failed image is moved to `/examples/lesson-learned/image-reject/`. The prompt and score are logged in `/examples/lesson-learned/[campaign name].md`, and kicked back to the AI Designer for a re-roll.
  - *Score >= 32/40:* Pending. The passing `draft_` images are compiled into `/outputs/[campaign name]/draft-media-plan.md` and passed to Stakeholder Review. STOP EXECUTION HERE.

### 5. Stakeholder Review (You)
- **Input:** The `draft-media-plan.md` containing the passing images.
- **Action:** The system PAUSES execution and uses the `notify_user` tool to present the images to you. You review the draft images and issue a "Pass" or "Reject".
- **Output:**
  - *Reject:* You provide the explicit reason why it is unacceptable. The failed image is moved to `/examples/lesson-learned/image-reject/`. Your feedback is logged to `/examples/lesson-learned/[campaign name].md`. The AI Designer is triggered to regenerate the image.
  - *Pass:* The image is finalized.

### 6. Final Assembly
- Remove the `draft_` prefix from the approved images. Compile all approved content pieces and pair the finalized images perfectly with their corresponding text copy in a structured `/outputs/[campaign name]/final-media-plan.md`.
