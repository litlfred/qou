---
# qou-64kc
title: Define Osterwalder–Schrader reflection positivity for the Reeb thermal circle so conj:os-reflection-positivity-from-reeb can be stated
status: in-progress
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-27T10:28:47Z
parent: b9cj
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean carrier `OSReflectionPositivity (ReflectionPositive : Prop)` took the property as a free Prop, so it said nothing; it is in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjecture stays.

Missing objects: the Reeb thermal circle with its chart-swap reflection theta (prop:reeb-u1-chart-swap, def:reeb-thermal-circle) acting on the observable algebra, and the reflection-positivity form <theta(F), F> >= 0 on half-circle observables.

Done when: reflection positivity is a named Prop on these objects.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.



## 2026-12-27 10:15Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 10:28Z named Prop built; false as written; corrected form proved
Lean: QOU/Core/ThermalReflectionPositivity, commit 8d3732301d (batch 2). The conjecture takes θ to be the half turn Z ↦ −Z, which is a rotation. Then h(θ(α)α) = 0 with α nonzero, so the equality case fails, and the block's sketched formula gives −1 at α.
With the reflection (u, a) ↦ (u⁻¹, a*), which also reverses products, it is proved for O_q(SU(2)) with the Haar state, over any ordered commutative ring where q and every q^n − 1 are units. The form is zero exactly when the observable's value is zero. In general the statement is equivalent to h(x*x) ≥ 0.
Open: whether the aether's own Frobenius pairing is this form (qou-t3wz), and the descent to ℝ⁴. The 12-13 owner row on N64 depends on this conjecture and should point at that open part. The new definition and the text change go on the text-fix owner card. Files: /mnt/project-files/thermal-reflection-2026-12-27/.
