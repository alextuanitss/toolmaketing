---
name: Multi-Agent Content Generation
description: Master SOP for the 4-agent content production loop (Strategist, Copywriter, Guardian, Scorer)
---

# Multi-Agent Content Generation

> The overarching skill that defines how the four specialized content agents interact and pass deliverables to each other without hallucination or infinite loops.

## Purpose

Instead of a single agent writing content, checking its own work, and approving it (which leads to low quality and brand safety risks), this skill orchestrates an assembly line of specialized AI agents.

## The Assembly Line

1. **Content Strategist (`content-strategist.md`)**
   - **Role:** Analyzes the prompt. Defines the blueprint.
   - **Action:** Runs `competitor-research-protocol.md` to find differentiation, then creates `blueprint.md` detailing exact requirements.
   - **Handoff:** Passes `blueprint.md` forward.

2. **Master Copywriter (`master-copywriter.md`)**
   - **Role:** The creative engine.
   - **Action:** Writes the draft based exactly on `blueprint.md` constraints using `hook-library.md`, `seo-optimizer.md`, and proven copywriting frameworks.
   - **Handoff:** Passes `draft.md` forward.

3. **Brand Guardian (`brand-guardian.md`)**
   - **Role:** Brand compliance checker.
   - **Action:** Compares `draft.md` against `brand-voice.md` and `product-offering.md`.
   - **Handoff (Pass):** Passes `draft.md` to QA Scorer.
   - **Handoff (Fail):** Kicks `draft.md` back to the Master Copywriter with specific warnings and quotes on exactly why it failed. (A "Rewrite Request").

4. **QA Scorer (`qa-scorer.md`)**
   - **Role:** Independent quality grader.
   - **Action:** Grades the *compliant* draft out of 10 based on hooks, clarity, and CTA strength.
   - **Handoff (Pass >= 8):** Passes the draft to the User for Stakeholder Review.
   - **Handoff (Fail < 8):** Kicks the draft back to the Copywriter. Logs the failure in `outputs/examples/lesson-learned/rejected-contents.md`.

5. **Stakeholder Review (The User)**
   - **Role:** The final decision-maker.
   - **Action:** Reviews the QA-approved draft.
   - **Handoff (Pass):** Finalizes the file into the `outputs/` folder.
   - **Handoff (Reject):** The user provides a specific reason for rejection. This reason and the draft are logged into `outputs/examples/lesson-learned/rejected-contents.md`. The Copywriter reads this file before attempting a rewrite.

## Execution Rules

### 1. No Infinite Loops
If the Brand Guardian or QA Scorer rejects a draft **three times in a row**, the loop must break. The Content Strategist must be called back to redefine the `blueprint.md`, as the constraints are likely impossible or conflicting.

### 2. File Isolation
Each step creates an independent document in a temporary workspace.
- `temp-blueprint.md`
- `temp-draft.md`
- `temp-feedback.md`

Only the QA Scorer is allowed to write to the final `outputs/` directory.

### 3. Context First
Every agent in the loop, regardless of their role, **must** read the base context files (`brand-voice.md`, `product-offering.md`) before executing their specific task. The system breaks down if agents start operating on assumed knowledge instead of the brand's factual truth.
