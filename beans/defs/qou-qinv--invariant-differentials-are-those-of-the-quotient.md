---
# qou-qinv
$schema: bean/1.0.0
title: 'The invariant holomorphic differentials of a finite group are those of the quotient surface'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T04:32:00Z
updated_at: 2026-12-27T04:32:00Z
parent: qou-5vkl
---

Cited (chevalley-weil1934) in `prop:meson-quotient-genus-reading` (Scope) and `prop:strands-are-bring-elliptic-quotients` (Consequence), and used in `prop:bring-harmonic-types` item 2.

Goal, for every compact Riemann surface X and every finite group H of biholomorphic maps: pullback along X -> X/H is a linear isomorphism from the holomorphic 1-forms of X/H onto the H-invariant 1-forms of X. So dim H^0(X, K)^H is the genus of X/H.

Then for Bring's surface, with `RiemannSurfaceField.bring_forms_representation` (qou-hdif): |H| g(B/H) is the sum over H of sgn(h) (fixed symbols of h - 1), for every subgroup H of S5. This is the reading of `fixedSum`.

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [x] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27 04:55Z, issue #20450. Proved: `RiemannSurfaceField.invariant_forms` (every compact Riemann surface, every finite group), `bring_quotient_genus` (every subgroup of S5, with the genus of the 19 classes), `strand_forms` (the quotient by the even stabiliser of a symbol has genus 1, and its differential pulls back to the form of 5e_i - (1,...,1)). Axioms propext, Classical.choice, Quot.sound. New page `prop:bring-quotient-genus`; edits to the three pages above. Waiting for the second reader; files in the project folder, `milestone-drain-2026-12-22/round5/invariant-forms/`.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: the statements of `invariant_forms`, `bring_quotient_genus` (with `sum_psi`) and `strand_forms`, the new page with its proof, and the changed sentences on the other three pages. Read, not compiled again by me.

- Table: computed independently by listing all 156 subgroups of S₅ (19 classes) and summing sgn(π)(fix(π) - 1). Genus 4: trivial. 2: ⟨(01)(23)⟩, C₃. 1: ⟨(01)⟩, C₄, C₆, the normal V₄, the S₃ with two orbits, A₄. 0: the other ten. It agrees with the page and with `quotientGenus`.
- Branch point: u is bounded, C' has order e - 1 and C - C(p) order e, so (w - C(p)) f(w) = O(|z|) → 0, and f is one function on the punctured neighbourhood because u/C' is constant on the fibres. Right.
- Riemann–Hurwitz: 6 = |H|(2g' - 2) + 2|H| + 6 - 2Σψ, so |H| g' = Σψ. Right.
- Part (iii): π fixes i in both conventions, all signs are +1, so the direction of the action does not enter. The invariant forms are the line of ω_a, a = 5e_i - (1,…,1), which is `4` at i and `-1` elsewhere in Lean.
- `invariant_forms` holds for every Y and q with these fibres, so the genus in `bring_quotient_genus` does not depend on the Y that is chosen there.
- Strand page: it claims no more than `strand_forms`. The identification with physical strands is still called a modelling identification.
- Meson page: `sum_psi` contains the equality with `fixedSum`, so "is |H|·g" is proved.

Two additions to the proof page, no further reading needed:
1. The first sentence of the statement (X/H is a compact Riemann surface and q is holomorphic) has no word in the proof. Say why, or say that it is the theorem `riemann_hurwitz_quotient`: near p the stabiliser is a finite group of germs, and the product of h(z) over it is a coordinate on the quotient.
2. The numbers of fixed points for the other five types are only stated. One sentence: a fixed point is an eigenvector of the permutation on the curve. For a 5-cycle these are the four (1, ζ^k, ζ^{2k}, …) with k ≠ 0; for (2,2) they are (a, -a, b, -b, 0) with b = ±ia.

2026-12-27: merged with PR #20467 (698cdee755, 2026-12-27T05:42:36Z).
