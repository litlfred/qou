---
# qou-g30z
$schema: bean/1.0.0
title: Construct the operator quantisation of the descent involution and state conj:pentagon-uv-commutation non-circularly
status: completed
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-27T12:26:06Z
parent: b9cj
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): `pentagon_uv_commutation_inter_level` derived u v = q v u from a structure field plus a hypothesis that together are the conclusion; it is in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/partial-sources/`. The block's Lean link now points at `QOU.QuantumBloch.PentagonInterLevelCommutation`, a named Prop over arbitrary descent data. Related: qou-m2tr (conj:descended-level-zero).

Missing objects: the operator lifts U_i, V_j of the traced volumes at adjacent jet levels n, n+1, and the operator quantisation of the descent involution tau_n with its transient summand.

Done when: PentagonInterLevelCommutation is applied to the real lifted operators, and the residual being transient is derived rather than assumed.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.



## 2026-12-27 10:23Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27: lifts constructed and both readings proved in Lean; waits for the owner card

Branch wip/pentagon-grading, head 01cd322b03, bundle /mnt/project-files/pentagon-grading/branch.bundle; draft /mnt/project-files/pentagon-grading/draft.md. New file MathlibExt/GradedQuantumTorus.lean (any N-graded algebra over a commutative ring; no sorry; axioms propext, Classical.choice, Quot.sound).

- Descent lifts (λ·P from level n, μ·1 at level n+1, P = ℓ∘r): they commute; U V = q V U iff (1 − q)λμ·P = 0, which forces (1 − q)λμ = 0 in B (`scalar_lift`, `scalar_lift_forces`). Both products are descended, so the transient relation is 0 = 0. Refutes the conjecture in that reading for q ≠ 1.
- Jet-grading lifts (λ·q^deg, μ·m_ω, ω a one-form): U V = q V U exactly, residual 0, both products transient (`volume_lifts`). Derived, not assumed.
- Not done: the pentagon identity itself on these lifts (needs a completion); the choice of ω.
- Not yet run: KG check, strangler ratchets, preflight (Lean only so far).



## 2026-12-27 11:03Z
The owner approved it on its card; the PR is being opened by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27 12:26Z closed
litlfred/qou#20588 is merged: the pentagon q-commutation, with the q coming from the jet grading.
