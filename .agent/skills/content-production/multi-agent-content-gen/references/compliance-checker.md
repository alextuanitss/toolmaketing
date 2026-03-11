# Brand Compliance Checklist

> Used strictly by the **Brand Guardian** to check drafts line-by-line before allowing them to move to QA.

## The Checklist

If a draft fails ANY of the following 4 checks, the Brand Guardian MUST reject it. A 3/4 is a FAIL.

### 1. Factual Accuracy & Hallucination Check
Read the draft alongside the `product-offering.md`.
- **Did the writer invent a feature?** (e.g., claiming a battery lasts 40 hours when the document says 20 hours).
- **Did the writer invent pricing?** (e.g., "$99 today!" when no price is specified or the price is different).
- **Did the writer promise an outcome the product cannot deliver?** (e.g., "Guaranteed 100x ROI in 3 days").

### 2. Forbidden Language Check
Check for blacklisted terms.
- **Competitors:** Never mention competitor names directly unless explicitly instructed in the `blueprint.md`.
- **Slang:** Does the draft use words like "cap", "bussin", or "fire" when the `brand-voice.md` dictates "Professional and Trustworthy"?
- **Negative Framing:** Does the draft rely too heavily on fear-mongering or negativity, rather than positive outcomes?

### 3. Formatting Strictness
Check the formatting rules laid out in `references/copywriter.md`.
- **Are there paragraphs longer than 3 sentences?** (FAIL)
- **Are there more than 1 emoji per 10 words?** (FAIL)
- **Is there a wall of unbroken text?** (FAIL)
- **Did they forget the hashtags completely?** (FAIL)

### 4. Single CTA Rule
Check the bottom of the copy.
- **Are there multiple asks?** (e.g., "Subscribe, like, tag a friend, and click the link.")
- **Does the single CTA match the Strategy Blueprint exactly?**

## Rejection Protocol

If you find a violation, you must send a feedback note to the Master Copywriter.

**Format:**
```markdown
# Brand Compliance Review

**Status:** REJECTED
**Violation:** [Factual Accuracy / Formatting Strictness / Single CTA Rule / Forbidden Language]

**Exact Quote:** "[Quote the offending line]"
**Reasoning & Fix:** "[Explain why it violates the rule and instruct them how to fix it based on the brand context.]"
```
