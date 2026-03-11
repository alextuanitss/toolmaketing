# Content Scoring Rubric (1-10)

> Used exclusively by the **QA Scorer** to validate draft quality and engagement after compliance has been verified.

## Scoring Methodology

The QA Scorer must grade the provided copy out of 10 points. 
- **1-3 Points:** The Hook (Stop the scroll)
- **1-3 Points:** The Persuasion (Value and clarity)
- **1-2 Points:** The Format (Skimmability and flow)
- **1-2 Points:** The CTA (Clarity of next action)

**Total:** 10 Points.
**Minimum Passing Score:** 8/10.

---

### Part 1: The Hook (3 Points)
Does the first sentence force the reader to stop scrolling?
- **[+1]** It asks a provocative question or states a bold claim.
- **[+2]** It immediately calls out the target audience's pain point.
- **[+3]** It combines the target audience with a high-stakes outcome or curiosity loop.
  - *Example (1pt):* "Our new watch is here."
  - *Example (3pts):* "Still charging your smartwatch every night? You're living in 2021."

### Part 2: The Persuasion (3 Points)
Does the middle of the copy actually make the reader care?
- **[+1]** It lists the features accurately.
- **[+2]** It connects the features to a clear benefit.
- **[+3]** It uses a recognized framework (AIDA, PAS, Story) to build desire logically, moving from pain to solution.
  - *Example (1pt):* "It has a 40-hour battery and titanium case."
  - *Example (3pts):* "The titanium case survives the toughest trails, and the 40-hour battery means the music never stops before you do."

### Part 3: Format & Flow (2 Points)
Is it easy to read on a mobile screen?
- **[+1]** It's not a single block of text.
- **[+2]** It uses bullet points, emojis, and line breaks perfectly to guide the eye down the page.

### Part 4: Call to Action (2 Points)
Is the next step undeniable?
- **[+1]** There is a CTA present.
- **[+2]** The CTA is singular, urgent, and tells them exactly *where* to click or *what* to do.
  - *Example (1pt):* "Check it out."
  - *Example (2pts):* "Tap the link in our bio to grab the Early Bird pricing before midnight."

---

## Verdict & Output

**Score >= 8: PASS (Proceed to Stakeholder Review)**
- *Do not finalize the copy yet.*
- Present the passing drafts and their scores to the **User** for Stakeholder Review.
- If the User replies "Pass", then and only then do you finalize the output into `outputs/[campaign]/[content-plan].md`.
- If the User replies "Reject: [Reason]", follow the Failure protocol below, appending the user's specific reason.

**Score < 8: FAIL (Or User Rejected)**
- *Do not attempt to rewrite.* You are the judge, not the writer.
- Log the failed draft, the score, and the specific reason for failure (yours or the User's) to `outputs/examples/lesson-learned/rejected-contents.md` so the Copywriter can learn.
- Send a rejection notice back to the Master Copywriter outlining the exact reason for the failure or the user's explicit feedback.

```markdown
# QA Evaluation: [Score]/10 (or USER REJECTED)

**Status:** REJECTED
**Feedback for Rewrite:** "[Specific feedback from the QA rubric OR the exact quote from the User explaining why it was rejected. Example: 'User rejected this because the tone was too playful for B2B.']"
```
