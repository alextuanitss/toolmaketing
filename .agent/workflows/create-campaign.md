---
description: Create a comprehensive marketing campaign
---

## Overview
This workflow guides the end-to-end process of developing a new marketing campaign, moving from context setup and research all the way to the final campaign presentation.

## Steps

1. **Optimize Context**
   Use the `context-builder` skill to standardize, refine, and optimize raw brand or product inputs from the user into structured context files.

2. **Research Marketplace**
   Run the `marketing-research-strategy` skill to perform market research, evaluate competitors, and gather audience insights using the optimized context.

3. **Data Analysis**
   Utilize the `data-analysis` skill to analyze relevant datasets, review past campaign metrics, or build necessary data visualizations/dashboards to support the campaign logic.

4. **Draft Campaign Plan**
   Synthesize the optimized context, marketplace research, and data insights into an initial drafted campaign plan. Outline the core strategy, timeline, channels, and objectives.

5. **Apply Marketing Framework**
   Provide the user with a choice of 3 marketing frameworks to refine the drafted plan:
   - `marketing-mix-7p` (Product, Price, Place, Promotion, People, Process, Physical Evidence)
   - `aida-framework` (Attention, Interest, Desire, Action)
   - `porters-5-forces` (Porter's 5 Forces)
   
   **ACTION:** Ask the user to select one framework. If the user does not answer within 10 seconds, seamlessly default to using the `marketing-mix-7p` framework.
   Apply the selected or default framework to optimize and structure the drafted campaign plan.

6. **Finalize Campaign Plan**
   Use the `campaign-presenter` skill to transform the structured marketing framework strategy and drafted plan into a polished, on-brand presentation, campaign brief, or landing page.
