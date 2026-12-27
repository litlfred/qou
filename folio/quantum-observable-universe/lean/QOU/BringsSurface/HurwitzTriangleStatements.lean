/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.BringsSurface.HurwitzBoundAndTriangleGroups

/-!
# Statement bundles for the triangle-defect, Hurwitz and genus-four results

One theorem per paper block, each assembled from
`QOU.BringsSurface.HurwitzBoundAndTriangleGroups`, so that every block names a single
declaration:

* `triangle_defect_statement` (`prop:triangle-signature-defect`): the spherical and Euclidean
  triples, and the three sharp hyperbolic minima `1/42`, `1/24`, `1/20`, all in the
  cleared-denominator form `defectNum p q r = pqr − (qr + pr + pq)`.
* `hurwitz_bound_statement` (`prop:hurwitz-bound-combinatorial-surface`): `|G| ≤ 84(g − 1)` for a
  finite group acting freely on the darts of an orientable combinatorial surface of genus
  `g ≥ 2`, and `|G| ≤ 40(g − 1)` when no barycentric vertex has stabiliser of order `3`.
* `genus_four_large_action_statement` (`prop:genus-four-large-actions`): the three
  Riemann–Hurwitz solutions with `N ≥ 120` in genus `4`, and the data showing that `S₅` on
  Bring's surface realises the numbers of the third.

No new mathematics: each bundle only collects proved theorems.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.HurwitzTriangleStatements

open MulAction Equiv
open CombinatorialMapQuotient
open QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback
open QOU.BringsSurface.HurwitzBoundAndTriangleGroups

/-- Spherical, Euclidean and hyperbolic triangle triples, with the three sharp hyperbolic
minima of `1 − 1/p − 1/q − 1/r`, written without division. -/
theorem triangle_defect_statement {p q r : ℕ} (hp : 2 ≤ p) (hpq : p ≤ q) (hqr : q ≤ r) :
    (defectNum p q r < 0 ↔
        (p = 2 ∧ q = 2) ∨ (p = 2 ∧ q = 3 ∧ (r = 3 ∨ r = 4 ∨ r = 5))) ∧
    (defectNum p q r = 0 ↔
        (p = 2 ∧ q = 3 ∧ r = 6) ∨ (p = 2 ∧ q = 4 ∧ r = 4) ∨ (p = 3 ∧ q = 3 ∧ r = 3)) ∧
    (0 < defectNum p q r →
      ((p : ℤ) * q * r ≤ 42 * defectNum p q r ∧
          (42 * defectNum p q r = (p : ℤ) * q * r ↔ p = 2 ∧ q = 3 ∧ r = 7)) ∧
      (¬(p = 2 ∧ q = 3 ∧ r = 7) →
        (p : ℤ) * q * r ≤ 24 * defectNum p q r ∧
          (24 * defectNum p q r = (p : ℤ) * q * r ↔ p = 2 ∧ q = 3 ∧ r = 8)) ∧
      (¬(p = 2 ∧ q = 3) →
        (p : ℤ) * q * r ≤ 20 * defectNum p q r ∧
          (20 * defectNum p q r = (p : ℤ) * q * r ↔ p = 2 ∧ q = 4 ∧ r = 5))) :=
  ⟨spherical_defect_iff hp hpq hqr, euclidean_defect_iff hp hpq hqr,
    fun hpos => ⟨min_hyperbolic_defect hp hpq hqr hpos,
      fun h => second_hyperbolic_defect hp hpq hqr hpos h,
      fun h => min_non_23r_hyperbolic_defect hp hpq hqr hpos h⟩⟩

/-- Hurwitz's bound `|G| ≤ 84(g − 1)` on an orientable combinatorial surface, and the
`40(g − 1)` bound when no vertex of the barycentric subdivision has stabiliser of order `3`. -/
theorem hurwitz_bound_statement
    {D : Type*} [Fintype D] [DecidableEq D] (M : OrientableCombinatorialSurface D)
    (G : Type*) [Group G] [Fintype G] [MulAction G D]
    (hσ : Equivariant M.sigma G) (hα : Equivariant M.alpha G)
    (hfree : ∀ (g : G) (d : D), g • d = d → g = 1)
    (hg : 2 ≤ M.genus) :
    Fintype.card G ≤ 84 * (M.genus - 1) ∧
    ((letI := cycleAction (bary_sigma_equivariant hσ hα)
      ∀ v : Cycles (bary_sigma M.sigma M.alpha), Nat.card (stabilizer G v) ≠ 3) →
      Fintype.card G ≤ 40 * (M.genus - 1)) :=
  ⟨hurwitz_card_le_84_mul_genus_sub_one M G hσ hα hfree hg,
    fun hno3 => surface_card_le_40_mul_genus_sub_one_of_no_order_three_vertex
      M G hσ hα hfree hg hno3⟩

/-- In genus `4`, every Riemann–Hurwitz solution with `N ≥ 120` is a triangle signature
`(2,3,7)` with `N = 252`, `(2,3,8)` with `N = 144`, or `(2,4,5)` with `N = 120`. Bring's
surface has genus `4`, `S₅` has order `120` and is a quotient of `Δ⁺(2,4,5)`, the numbers
`(120, 4, 0, [2,4,5])` satisfy the equation, and `Δ⁺(2,3,7)` has no non-trivial abelian
quotient. -/
theorem genus_four_large_action_statement :
    (∀ {N h : ℕ} {ms : List ℕ}, BranchedRH N 4 h ms → 120 ≤ N →
      h = 0 ∧ ms.length = 3 ∧
        ((N = 252 ∧ ({m : ℕ | m ∈ ms} : Set ℕ) = {2, 3, 7}) ∨
         (N = 144 ∧ ({m : ℕ | m ∈ ms} : Set ℕ) = {2, 3, 8}) ∨
         (N = 120 ∧ ({m : ℕ | m ∈ ms} : Set ℕ) = {2, 4, 5}))) ∧
    bring_surface.genus = 4 ∧
    Fintype.card (Perm (Fin 5)) = 120 ∧
    Function.Surjective vonDyck245ToS5 ∧
    BranchedRH 120 4 0 [2, 4, 5] ∧
    (∀ {A : Type*} [CommGroup A] (φ : VonDyckGroup 2 3 7 →* A), φ = 1) := by
  obtain ⟨hg, -, -, -, hRH, hab, -⟩ := genus_four_no_hurwitz_group_and_bring_120
  exact ⟨fun hRH' hN => genus_four_branchedRH_ge_120_classification hRH' hN, hg,
    vonDyck245ToS5_surjective.2, vonDyck245ToS5_surjective.1, hRH, hab⟩

end QOU.BringsSurface.HurwitzTriangleStatements
