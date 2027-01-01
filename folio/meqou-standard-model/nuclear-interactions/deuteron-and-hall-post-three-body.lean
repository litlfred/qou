/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.DeuteronAndHallPostThreeBody

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:deuteron-and-hall-post-three-body`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`prop:deuteron-and-hall-post-three-body`](deuteron-and-hall-post-three-body.md) from
[`QOU.Nuclear.DeuteronAndHallPostThreeBody`](../../quantum-observable-universe/lean/QOU/Nuclear/DeuteronAndHallPostThreeBody.lean)
with zero array imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] prop:deuteron-and-hall-post-three-body — content block
-/

namespace QOU.Nuclear.DeuteronAndHallPostThreeBodyBlock

open QOU.Nuclear.DeuteronAndHallPostThreeBody

/-- Bundled Stage-`T2` `[CommRing R]` witness for `prop:deuteron-and-hall-post-three-body`. -/
theorem prop_deuteron_and_hall_post_three_body {R : Type*} [CommRing R] :
    (∀ u1 wt1 u2 wt2 : R,
      let (tu2, tw2) := tensorS12Act u2 wt2
      let (tu1, tw1) := tensorS12Act u1 wt1
      gram81Inner u1 wt1 tu2 tw2 = gram81Inner tu1 tw1 u2 wt2) ∧
    (∀ u wt : R,
      let (u1, wt1) := tensorS12Act u wt
      let (u2, wt2) := tensorS12Act (u1 + 4 * u) (wt1 + 4 * wt)
      u2 - 2 * (u1 + 4 * u) = 0 ∧ wt2 - 2 * (wt1 + 4 * wt) = 0) ∧
    (∀ qSq mpiSq lamSq : R,
      (qSq + lamSq) ^ 2 - (qSq + mpiSq) * (qSq + lamSq) -
        (lamSq - mpiSq) * (qSq + mpiSq) = (lamSq - mpiSq) ^ 2) ∧
    (∀ (M : ℕ) (c u v : ℕ → R),
      u 0 = 0 → u (M + 1) = 0 → v 0 = 0 → v (M + 1) = 0 →
      ((Finset.range M).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) =
      ((Finset.range M).sum fun k => sturmLiouvilleAct c u k * v (k + 1))) ∧
    (∀ p1x p1y p1z p2x p2y p2z p3x p3y p3z : R,
      3 * ((p1x ^ 2 + p1y ^ 2 + p1z ^ 2) +
           (p2x ^ 2 + p2y ^ 2 + p2z ^ 2) +
           (p3x ^ 2 + p3y ^ 2 + p3z ^ 2)) -
        ((p1x + p2x + p3x) ^ 2 + (p1y + p2y + p3y) ^ 2 + (p1z + p2z + p3z) ^ 2) =
        ((p1x - p2x) ^ 2 + (p1y - p2y) ^ 2 + (p1z - p2z) ^ 2) +
        ((p2x - p3x) ^ 2 + (p2y - p3y) ^ 2 + (p2z - p3z) ^ 2) +
        ((p3x - p1x) ^ 2 + (p3y - p1y) ^ 2 + (p3z - p1z) ^ 2)) :=
  deuteron_and_hall_post_three_body_package

end QOU.Nuclear.DeuteronAndHallPostThreeBodyBlock
