---
# qou-tleo
$schema: bean/1.0.0
title: 'Issue #11033: Glossary coverage QA: every mathematical term in the glossary with a Lean link'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-05T09:00:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/11033 (no bean was named in it).
Merged PRs that reference it: #11035, #11047, #11049, #11068, #2605.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

<!-- claude-projects-attribution: {"github_login":"litlfred"} -->
_Requested by **ofri** · [project thread](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuKs7S5q4UY7qtRoaiUvB5df)_

## Ask (owner, 2026-12-03)

> We need a QA report that looks through a math paper and looks for any mathematical terms and make sure that they exist in the glossary and that that glossary has a linked Lean definition to go with that term so it's absolutely clear what's being talked about. There needs to be a QA report as well as authoring agentic skills around this. It is part of the authoring and publishing process. This should include things like commutative ring, category, or what not. What I'd like to do for now is to link to the bibliography for the various knowledge graphs including the fork litlfred/mathlib4 because we will need to fill in narrative there most likely.

## Evidence: coverage measured on main `0165552c7`

Measured by the new `scripts/glossary-coverage-qa.py` (this issue's PR). The lexicon is each paper's glossary (every block's `defines`) plus 97 standard terms, each mapped to the Mathlib declaration a glossary entry should link; every declaration was checked against litlfred/mathlib4 `c3e54ab`.

| Paper | Standard terms used | ... with a glossary entry | Own glossary entries | ... linking Lean |
|---|---:|---:|---:|---:|
| quantum-observable-universe | 83 | 1 (braid group) | 327 | 306 |
| leitner2005-formal-groups | 25 | 0 | 0

[... truncated; see the issue]

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Settled: glossary coverage QA script and report (#11035), the external-gloss ruling (#11047), the mathlib4 KG dependency (#11049) and the physical-names check (#11068). The 17 undefined particle names moved to #11071 (bean qou-9x7m). Issue closed.
