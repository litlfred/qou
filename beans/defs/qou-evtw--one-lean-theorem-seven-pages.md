---
# qou-evtw
$schema: bean/1.0.0
title: "One Lean theorem stating every item: seven pages (even twist, electrical braid relation, Bring canonical ring, knot eigenbasis)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T23:45:00Z
updated_at: 2026-12-27T23:45:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21078. Pages even-twist-action-convexity, framed-q-integer-torus-alexander, dirac-power-expansion, electrical-braid-relation, jones-trace-from-link-states, bring-canonical-ring-serre-duality, descartes-knot-eigenbasis-general-q.

New results: the number of walks (QOU/FluidDynamics/JonesTraceLinkStates.lean), the bases of the global sections and the consequences of Serre duality (CompactQuantumMetrics/BringCanonicalRing/Statement.lean), the field case of the knot eigenbasis (BraidKnotOctonion/TensorTowerGeneral.lean).

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 3198ac682715e576558e0c47618166c8de58193d.
- [ ] Second reading (signed 2026-12-28, on two clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 3198ac6827. I compared every item of the seven pages with its conjunct, looked up the definitions that the statements use, and compiled the seven theorems and what they import from source. All depend on at most propext, Classical.choice and Quot.sound. Signed, on two clauses that ask for one conjunct each.

**Clause 1 (`bring_canonical_ring_serre_duality`, item 3, negative powers).** The page speaks of every integer n. The conjunct that explains `im₄` and `im₃ m` as the sections of the powers of ω is for m ≥ 0 only. For negative powers the theorem uses `im₃ n` without saying what it is; the explanation is only in the definition (`trans ^ n` times the image of `res₃`). Please add that the negative powers are the duals. For example, for every integer n: b ∈ im₃ n exactly when b c ∈ im₃ 0 for all c ∈ im₃ (−n), and b ∈ im₄ exactly when b c ∈ im₄ for all c ∈ im₄. With m ≥ 0 already explained, this fixes ω^n for n < 0 as Hom(ω^{−n}, 𝒪) on each chart. The proof is short, since `trans ^ (−n)` is in im₃ (−n) and 1 is in im₄. With that, reading the quotient as H¹ and the intersection as H⁰ is the Čech complex of the two charts, which the docstring says.

**Clause 2 (`knot_eigenbasis_general`, item 3, uniqueness).** The page says that there is exactly one Markov trace on the whole tower with parameter q²/[2]. The theorem states that one exists and gives its values on level m only, so it does not state uniqueness on the levels above n, where the hypothesis on q need not hold. `HeckeCoset.markovTrace_unique` proves it for all levels without a hypothesis. Please replace `Nonempty (MarkovTraceFamily …)` by "there is T such that every T' has T'.tr n x = T.tr n x for all n and x", or by `Nonempty (Unique …)`.

The last paragraph of the knot page is stated as it should be. Over a field: q^k ≠ 1 for all k ≥ 1 gives the hypothesis; every nonzero vector of V_λ is carried to every other by an element of the image, so a nonzero V_λ is simple; a linear map between V_λ and V_μ that commutes with the image is 0 for λ ≠ μ, so nonzero ones are not isomorphic. Both hold for gl₂ too, because the images agree. In characteristic 0 the component of the trace at the identity is nonzero for every λ with at most two rows.

Notes, no change asked:
- `jones_trace_from_link_states`: `card_walk` counts what the page says, `IsWalk` is on natural numbers with steps ±1, and `qd q t j` is [j + 1]. The step from 0 to 1 strand is included.
- `electrical_braid_relation`: vertex 3 is the centre and 0 the ground; the minus sign turns an off-diagonal entry of the Laplacian into a conductance.
- `even_twist_action_convexity`: q ≠ ±1 is used as on the page, and the uniqueness of the maximiser is stated.

**Both clauses settled, read at 1727f29b88b01214b07da2b05cd0ef12f1d583e0.** Clause 1: the theorem now says that b is in im₄ exactly when b c is in im₄ for all c in im₄, and that for every integer n, b is in im₃ n exactly when b c is in im₃ 0 for all c in im₃ (−n). Clause 2: there is a T such that every T' agrees with T on every level. I compiled both files from source; both theorems depend on at most propext, Classical.choice and Quot.sound.

2026-12-28: owner card approved ("Open all, merge when checks pass"); PR #21105 open, checks running.
