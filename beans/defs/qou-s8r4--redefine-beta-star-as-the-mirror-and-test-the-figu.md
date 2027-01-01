---
# qou-s8r4
$schema: bean/1.0.0
title: 'Redefine β* in def:frobenius-self-pairing-chirality as the mirror and test a(4_1) = 1 − h²'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - mass-endomorphism
created_at: 2026-12-11T00:56:48Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'def:frobenius-self-pairing-chirality'
---

Owner card 2026-12-11 (verbatim): "Whole prop → conjecture; bean to fix def via mirror (Recommended)".

def:frobenius-self-pairing-chirality sets a_K(β) = τ(β·β*)/τ(1) with β* the antipode image. If the antipode inverts a braid word, β·β* = 1, so a_K ≡ 1 for every braid and the stated figure-eight value 1 − h² cannot follow. conj:chirality-from-frobenius-self-pairing (formerly prop:) is therefore a conjecture.

## Task

Redefine β* as the mirror image of β: each letter σ_i^{±1} is replaced by σ_i^{∓1}, and the order of the letters is kept. Then compute a_{4_1} in the Hecke/Markov trace and test whether 1 − h² (= 4 − [3]_q) follows. Preregister the expected outcome before running any probe. Literature first: mirror and Jones polynomial V_{K*}(t) = V_K(t^{-1}).

## Done when

The definition is fixed (owner card for the definition change), and a(4_1) is proved (narrative proof + Lean) or refuted, after which the conjecture is promoted, narrowed or retired with the owner's consent.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

_2027-01-01T20:30:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (b9cj drain, knot/volume/q-series lane; Carl 2027-01-01 "drain open conjectures milestons"). Settling under the owner relabelling rule of 2027-01-01 (#22398).

## 2027-01-01T21:00:00Z — settle verdict (thread "5₂ Kashaev: algebraic route and horn split", b9cj knot/q-series lane; main 0745b2f493e)
**Refuted: with β* the mirror, a(4₁) = 1 − h² holds for no natural trace parameter.** Computed in H₃ with T² = hT + 1 (h = q − q⁻¹), Ocneanu trace τ(1) = 1, τ(xT₂y) = zτ(xy), β = (σ₁σ₂⁻¹)², β* = (σ₁⁻¹σ₂)² (letters inverted, order kept). Result (exact, sympy; script /tmp/fl/s8r4.py, copy in /mnt/project-files/volume-conjecture-drain-2027-01-01/):
  a_mirror(4₁) = ((q⁴−q²+1)z + q³ − q)·(−q⁶ + q⁵z + q⁴ − q³z − q² + qz + 1)/q⁵.
Setting it equal to 1 − h² = 4 − [3]_q gives a quadratic in z with discriminant (q⁶−2q⁴+2q²+1)(q⁶+2q⁴−2q²+1), a product of two distinct irreducible factors. So it is not a square in ℚ(q^{1/n}) for any n, and no trace parameter z in any such field gives 1 − h². Rescaling the Hecke normalisation only rescales z, so the conclusion holds for every normalisation. **Consequence:** the mirror redefinition does not rescue the old figure-eight value. `conj:chirality-from-frobenius-self-pairing` is already gone from main, and nothing cites the value. One point remains for Carl (definition change needs his tap): `def:frobenius-self-pairing-chirality` with the antipode gives a_K ≡ 1 on braid words, so the definition is vacuous as written. Recommend either a remark saying so, or a new definition (e.g. the mirror version above) with no claimed value.

## 2027-01-01T21:40Z — defect confirmed on main; repair card to Carl
- The a ≡ 1 defect is already a Lean theorem on main: `selfPairing_inverse` (HeckeTemperleyLieb/ChiralitySelfPairingValues.lean, prop:chirality-self-pairing-values item 1, leanok): τ(β·β⁻¹) = τ(1) for every unit β. The antipode in def:frobenius-self-pairing-chirality (σᵢ ↦ σᵢ⁻¹, order reversed) is the group inverse on braid words, so a_K ≡ 1. No new Lean is needed.
- The mirror value computed above equals main's item 2 exactly (sympy difference 0), so this thread's formula is an independent check.
- Blocks that use the definition: prop:chirality-self-pairing-values, prop mirror-self-pairing, prop:chirality-dual-space-derivation, prop:chirality-writhe-ribbon-derivation (both say they are not the self-pairing), intro-hecke-baer-star-chirality, ident:frobenius-antipode-unifies-chirality-and-tower, rem:mass-tower-open-problems-classes, rem:gram-matrix-spectral-connection, rem:crystal-basis-resolves-mass-tower-open-problems-context, and ChiralityWritheRibbon.lean (its own chiralityFactor, a different object).
- The repair changes a core definition, so it waits for Carl's tap. Card posted in the thread.

## 2027-01-01T19:41Z — repair merged: PR #22531 (Carl tap "Redefine as the ribbon factor"): def:frobenius-self-pairing-chirality is now the ribbon-framed writhe factor (blackboard framing; framed-braid quantity), the antipode self-pairing is rem:antipode-self-pairing-is-one.
