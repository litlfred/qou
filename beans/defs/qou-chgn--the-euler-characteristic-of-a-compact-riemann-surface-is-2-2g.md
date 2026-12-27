---
# qou-chgn
$schema: bean/1.0.0
title: "The singular Euler characteristic of a compact Riemann surface is 2 - 2g, g the dimension of the holomorphic differentials; the genus-4 proposition without Hurwitz as a hypothesis"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T17:20:00Z
updated_at: 2026-12-27T17:20:00Z
---

`prop:genus-maximal-descent` takes chi = 2(1 - g) and Hurwitz's inequality as hypotheses in Lean, and cites Hurwitz. `RiemannSurfaceField.card_biholo_le` proves the inequality for g = dim H^0(K). Missing: chi(X) = 2 - 2g for this g, in singular homology.

Route, with no triangulation: a nonconstant meromorphic f : X -> S^2 of degree n. Cover S^2 by finitely many sets S^2 ∩ C, C an open convex cone that misses 0, such that each branch value lies in one of them only. Every nonempty finite intersection is contractible and its preimage is a finite union of discs. Mayer-Vietoris induction (as in `MathlibExt.FibreEuler`) gives chi(X) = 2n - sum (e - 1), and Riemann-Hurwitz for the function field gives 2 - 2g.

Related, not the same: qou-ch2g (V - E + F of a triangulation, thread "Prove Radó triangulation in Lean").

## Done when
- [x] Lean: chi(X) = 2 - 2 genus X for every compact Riemann surface, any Artinian coefficient ring.
- [x] Lean: chi(X) = -6 gives genus 4 and at most 120 biholomorphic maps, 120 exactly for Bring's curve, with no hypothesis on Hurwitz.
- [x] Pages (782999c9ca, stored on claude/project-thread-g0novz): `prop:genus-maximal-descent` and its proof.
- [x] Second reading (signed 2026-12-27); owner card.

Issue #20900. The Riemann–Hurwitz formula for holomorphic maps was already on main (`MathlibExt.RiemannHurwitzHolomorphic.riemann_hurwitz`), so the cover of the sphere by cones was not needed.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 782999c9ca (the Lean files are the same at bfbc291f7c): the new theorem and its proof, the changed pages, and the eight Lean files. **Signed, no condition.**

1. **The order of dF at poles.** Right. F = z^(-e)·u with u(0) ≠ 0 gives dF of order -e - 1 = (e - 1) - 2e. In Lean, `mult_pole` proves e = -ord F from the coordinate 1/z of the sphere, `coordinate_divisor_deg` gives the coefficient ord F - 1 at a pole and ord(F - c) - 1 at a finite value c, and `sum_mult` adds them up. The multiplicities over ∞ add up to d by `riemann_hurwitz`. The two counts give χ(X) = 2d - Σ(e - 1) = 2 - 2g.
2. **`HasEulerChar`.** It says what the page says: every singular homology module with coefficients in k has finite length, all vanish above some degree, and the alternating sum of the lengths is c·ℓ(k). Finite length is asked for separately, so the convention "infinite length counts as 0" does not matter. For a field ℓ(k) = 1. In the converse direction a non-zero k is needed to cancel ℓ(k), and it is assumed.
3. **Genus.** It is the dimension of the holomorphic 1-forms in the manifold sense, as on the page, not a genus of the function field. `CompactSurface.genus_eq` connects the two.
4. **`prop:genus-maximal-descent`.** Its three items are the three parts of `genus_of_euler_char`. The only hypothesis left is the Euler characteristic. That the first two orders do not occur is proved in `prop:genus-four-large-actions`.

Lean: the 630 files of the repository that the theorem needs were compiled, 21 of them reused unchanged from my earlier runs, without error or `sorry`. Axioms of both main theorems: propext, Classical.choice, Quot.sound.

Suggestions:
- `brings-surface/genus-maximal-descent.lean`, next to the page, still has the old theorem with χ = 2(1 - g) as a hypothesis and the bound 252, under the label of this proposition. It should point to the new theorem, or be retired to fsh-guts.
- The proof begins "There is a non-constant meromorphic function". This is the one deep input that has no source there. A few words on where it is proved would help (in Lean, `CompactSurface.exists_functionField`).
- `def:archimedean-condition` says that g = 4 is equivalent to χ = -6. It can link to the new theorem.

2026-12-27: PR #20981 opened after the owner's tap; gates queued.

2026-12-27: PR #20981 merged.
