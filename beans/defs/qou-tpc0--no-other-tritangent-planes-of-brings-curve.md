---
# qou-tpc0
$schema: bean/1.0.0
title: "Bring's curve has no tritangent planes besides the 120 known ones"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:00:00Z
updated_at: 2026-12-27T05:00:00Z
parent: qou-5vkl
---

`prop:bring-theta-characteristic-orbits` lists 120 planes that touch Bring's curve in three points. Its Scope says that there are no others, and that this is not formalised (braden-disney-hogg-2022, edge-1981).

Goal, over every field of characteristic zero that contains the roots of X^3 + 2X^2 + 3X + 4: a plane that contains the tangent line of the curve at three different points is one of the 120 planes of `BringTritangentPlanes`.

Route: half the section of such a plane is an effective theta characteristic; the class determines the plane; there are 120 odd classes (`IsBring.theta_count`).

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [ ] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at 62259ba9d0 (not pushed; patches in `/mnt/project-files/milestone-drain-2026-12-22/round5/tritangent/`). Issue #20456. Main declarations: `BringTritangentPlanes.tritangent_complete`, `tritangents_eq`, `RiemannRoch.IsBring.section_of_touches`, `tritangent_theta`, `mem_tritangents`. Axioms: propext, Classical.choice, Quot.sound. New page `prop:bring-tritangent-planes`. Waiting for a second reader.
