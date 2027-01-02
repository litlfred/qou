---
# qou-64kc
$schema: bean/1.0.0
title: Define Osterwalder–Schrader reflection positivity for the Reeb thermal circle so conj:os-reflection-positivity-from-reeb can be stated
status: completed
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2027-01-02T15:56:06Z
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



## 2026-12-27 10:46Z second part: the aether's Frobenius form is the Haar form up to the scalar λ(1)
- For O_q(SU(2)), every invariant form is λ(1)·h, and haploidy is proved.
- For any haploid algebra with a coaction ρ of O_q(SU(2)), λ(a)·1 = λ(1)·(id⊗h)ρ(a). With λ(1) = 1 and a star respected by the coaction, λ is reflection positive exactly when the algebra has some state.
- PR 17454's Q-system form equals λ/λ(1). This step is on paper only, because the Lean statement is about coactions, not about its C*-category.
- The descent to ℝ⁴ has no statement to prove: the realisation functor sends a motivic class to an Euler characteristic and does not act on observables. Positivity passes through any field map (proved), so the map itself is what is missing. No Reeb translation is a contraction for h (proved), so the Reeb parameter cannot be the time line of ℝ⁴; at fixed q the natural target is a circle times ℝ³. Choosing that definition is the owner's call.
Lean: CompactQuantumMetrics/OqSU2ComoduleHaar, OqSU2ComoduleThermal, QOU/Core/ThermalCircleNotLine. Note: docs/audits/2026-12-27-aether-form-is-haar-average.md. Commit ef1d3c5e35 (batch 2, before the rebase).



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.



## 2026-12-27 16:50Z
litlfred/qou#20835 merged. Five statements are replaced by what is proved, seven contradicted conjectures are retired, and the missing half of BondWordB10Modules.lean is restored.

2027-01-02T15:09:38Z claimed: the conjecture itself, on branch claude/thermal-field-2027-01-02 (thread 'Settle the foundations and Bring conjectures').

2027-01-02: Proved for any set of sites, with the condition on the product read as: the connected functions are the thermal functions. Branch claude/thermal-field-2027-01-02, audit docs/audits/2027-01-02-thermal-field-with-space.md. Waits on the owner's card. Open: a field that propagates in space. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: PR #22922 is merged (2027-01-02T15:55:53Z): prop:os-reflection-positivity-from-reeb, a reflection-positive field on the thermal circle and any set of sites. Open, and without a statement of its own: a field that propagates in space. The space reflection of row N64 is not supplied. Thread 'Settle the foundations and Bring conjectures'.
