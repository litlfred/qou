---
name: harness-qa-rules-2026-12-04
description: User's 2026-12-04 standing rules for agent-written content QA, methodologies in the KG, mockups, and adjudicator clarification
metadata:
  type: feedback
  modified: 2026-12-04T08:24:42.433Z
---

User rules from 2026-12-04, now encoded in cat-harness as `req:propose-and-cull` (PR litlfred/cat-harness#1466):

- Methodologies go into the KG as a process (BPMN) or a skill with an I/O contract, not as standalone documentation.
- Every piece of agent-written content (translation, code, narrative) gets a blind round-trip QA. It is a general process, and the content kind decides how the check runs (`blind-round-trip.bpmn`).
- The same mechanical QA runs for the agent author, the human author, at merge and at publish/CI/CD.
- If the adjudicator has a question, it goes back to the author or editor for clarification. If the answer is a general rule, ask the user whether to keep it, then store it in the place that fits its scope (`clarification.bpmn`).
- Mechanical checks must have RUN (not passed) before adjudication; the QA report is a required input of the adjudication skill's I/O contract (`req:propose-and-cull#checks-before-adjudication`).
- Mockups and previews: before and after are separate, clean images. Explanations go beside them, never drawn on the images ("horrible practice"). The reusable process is `before-after-preview.bpmn`.

**Why:** the user wants the harness itself developed by these processes (authoring, review, QA reports).
**How to apply:** when building any harness/bootstrap feature, draw it as process + skill + requirement, and declare its culls.
