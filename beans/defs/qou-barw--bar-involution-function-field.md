---
# qou-barw
$schema: bean/1.0.0
title: "Bar involution of the Hecke algebra over k(q), and the comparison of the algebras at q and 1/q"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T06:52:00Z
updated_at: 2026-12-27T07:11:42Z
parent: qou-5vkl
targets:
    - 'thm:explicit-central-idempotent-cross-checks'
---

Issue #20486. Also covers the finite-potential fact on `cascade-termination-light-cone` (`ChainReaction.exists_potential_iff`). Two remarks of `thm:explicit-central-idempotent-cross-checks` said "not formalised here" and "not proved here". `IsBar` is generalised to `IsBarTo` (from a parameter q to a parameter q'), the construction in `HeckeCarrierInstancesAndFormalDischarge` too, and `BraidKnotOctonion/CentralIdempotentBar.lean` is new.

## Done when

- Lean without `sorry`; remarks and proof page.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Proved in Lean on ref cf274fbf2d (patch in project files, round5/bar-involution). Waits for the second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**, no error found. Lean files (as in barw.patch) read, not compiled again by me.

- `IsBarTo q q' n τ φ`: τ q = q'⁻¹, φ is τ-semilinear and σᵢ goes to σᵢ⁻¹ in the algebra at q'. This is the right common form: q' = q is a bar map, q' = q⁻¹ with τ = id is the K-linear comparison. (σ⁻¹)² = -(q' - q'⁻¹)σ⁻¹ + 1 is the image of the relation at q, because τ(q - q⁻¹) = q'⁻¹ - q'. The scalars q^{2d} go to q'^{-2d}, as the Lagrange product in J_k⁻¹ needs. `generic` gives the hypotheses for q'.
- T_w ↦ (T_{w⁻¹})⁻¹: Lean proves φ(σ_{i₁}⋯σ_{i_k}) · σ_{i_k}⋯σ_{i₁} = 1 for every word. The generators are units, so this left inverse is the inverse. For a reduced word of w the reversed word is a reduced word of w⁻¹, so this is the claim. The page says exactly this.
- "Exactly those with a ring endomorphism τ" is right, since τ is part of a bar map; and ℚ has only the identity, so q = ±1 there.
- `bar_laurent`, `heckeInverseEquiv`, `heckeInverseEquiv_centralIdem` say what the two remarks say.
- Cascades, parts 5 and 6: `cascade_length_le`, `exists_potential_iff`, `exists_potential_of_strictOrder` agree with the page; the proof by counting reachable states and the counterexample on ℕ ∪ {∞} are right.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20513 opened.

- 2026-12-27: merged to main as #20513.
