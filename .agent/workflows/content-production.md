---
description: Create content based on a campaign plan using the Multi-Agent Architecture, ensuring brand alignment and quality control.
---

## Overview
This workflow governs the production of content from an initial prompt or campaign plan, routing it through a specialized assembly line of 4 distinct AI agents to ensure maximum quality and perfect brand compliance.

## Pre-requisites
- Ensure `brand-voice.md` and `product-offering.md` exist in the `/context/` directory.

## Execution Steps

### 1. The Strategy Phase (`content-strategist.md`)
- **Input:** Raw user request or a `campaign-plan.md`.
- **Action:** The Content Strategist FIRST reads all files in `/context/`, `/data/`, and `/examples/` to fully understand the brand and optimize the prompt, then analyzes the request using `multi-agent-content-gen/references/prompt-analyzer.md`.
- **Output:** Transforms the request into a rigid blueprint detailing exact objectives, target audience, format, and mandatory CTAs. This file is saved to `/outputs/[campaign name]/blueprint.md`.

### 2. The Drafting Phase (`master-copywriter.md`)
- **Input:** The `blueprint.md` from the Strategist.
- **Action:** The Master Copywriter drafts the content. It strictly adheres to the frameworks (AIDA, PAS) and structural constraints defined in `multi-agent-content-gen/references/copywriter.md`.
- **Output:** A raw draft saved to `/outputs/[campaign name]/draft.md`.

### 3. The Compliance Phase (`brand-guardian.md`)
- **Input:** The `draft.md` from the Copywriter.
- **Action:** The Brand Guardian runs the draft against the `compliance-checker.md` checklist. It looks for forbidden words, incorrect facts (hallucinations), and formatting violations.
- **Output:** 
  - *If it fails:* The draft is kicked back to the Copywriter with a Rewrite Request detailing the exact violation.
  - *If it passes:* The Guardian approves the `draft.md` for QA.

### 4. The Quality Assurance Phase (`qa-scorer.md`)
- **Input:** The *compliant* `draft.md`.
- **Action:** The QA Scorer grades the draft out of 10 points based on the hook, persuasion, flow, and CTA described in `multi-agent-content-gen/references/content-scorer.md`.
- **Output:** 
  - *Score < 8:* Rejected. The failure is logged in `/examples/lesson-learned/[campaign name].md` and kicked back to the Copywriter so they can learn from past mistakes.
  - *Score >= 8:* Pending. The draft is passed to the Stakeholder Review.

### 5. Stakeholder Review (You)
- **Input:** The passing `draft.md`.
- **Action:** You review the draft and issue a "Pass" or "Reject".
- **Output:** 
  - *Reject:* You provide the explicit reason why it is unacceptable. The draft and the reason are appended to `/examples/lesson-learned/[campaign name].md`. The Copywriter is triggered to rewrite the draft, having learned from your feedback.
  - *Pass:* The content is approved for Final Assembly.

### 6. Final Assembly & Next Steps
- Compile all approved content pieces into a structured `outputs/[campaign]/[content-plan].md`.
- **Hành động bắt buộc:** Sau khi xuất file bài viết thành công, hệ thống phải chủ động hỏi người dùng: *"Bạn có muốn tôi tự động chạy luồng `generator_images.md` để sinh ảnh phân giải cao cho các bài viết này không?"*
