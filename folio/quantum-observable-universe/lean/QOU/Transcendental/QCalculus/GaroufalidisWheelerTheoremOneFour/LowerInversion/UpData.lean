/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerInversion.ESubInt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `up_data`

The continued cocycle of `S` on the lower half plane.

Archimedean step: T3 `up_data`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

/-- the data at the exchanged periods, in the notation of the solutions at `q⁻¹` -/
theorem up_data {z τ : ℂ} (h0 : τ ≠ 0) (p : Param n) :
    wronskCont (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ = inverseWronsk (z / τ) (τ⁻¹ • p) (-1 / τ) ∧ wronskCont (z / τ / τ⁻¹) (τ⁻¹⁻¹ • exchangedParam τ⁻¹ p) (-1 / τ⁻¹) = inverseWronsk z p τ ∧
      ratMatrix (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ = inverseRat (z / τ) (τ⁻¹ • p) (-1 / τ) ∧ ratMatrix (z / τ / τ⁻¹) (τ⁻¹⁻¹ • exchangedParam τ⁻¹ p) (-1 / τ⁻¹) = inverseRat z p τ ∧
      b τ⁻¹ (exchangedParam τ⁻¹ p) = b τ⁻¹ (inverseParam (-1 / τ) (τ⁻¹ • p)) ∧ b (-1 / τ⁻¹) (τ⁻¹⁻¹ • exchangedParam τ⁻¹ p) = b (-τ) (inverseParam τ p) := by
  have e0 : ∀ (m : ℤ) (x y : ℂ), x + m = y → e x = e y := fun m x y h => by rw [← h, e_add, e_int, mul_one]
  have a1 : a (exchangedParam τ⁻¹ p) = a (inverseParam (-1 / τ) (τ⁻¹ • p)) := funext fun i => by
    refine e0 1 _ _ ?_
    simp only [exchangedParam, inverseParam, Prod.smul_fst, Pi.smul_apply, smul_eq_mul]; push_cast; field_simp; ring
  have b1 : b τ⁻¹ (exchangedParam τ⁻¹ p) = b τ⁻¹ (inverseParam (-1 / τ) (τ⁻¹ • p)) := funext fun i => by
    refine Fin.cases rfl (fun i => ?_) i
    refine e0 2 _ _ ?_
    simp only [exchangedParam, inverseParam, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; push_cast; field_simp; ring
  have a2 : a (τ⁻¹⁻¹ • exchangedParam τ⁻¹ p) = a (inverseParam τ p) := funext fun i => by
    refine e0 (-1) _ _ ?_
    simp only [exchangedParam, inverseParam, Prod.smul_fst, Pi.smul_apply, smul_eq_mul]; push_cast; field_simp; ring
  have b2 : b (-τ) (τ⁻¹⁻¹ • exchangedParam τ⁻¹ p) = b (-τ) (inverseParam τ p) := funext fun i => by
    refine Fin.cases rfl (fun i => ?_) i
    refine e0 (-2) _ _ ?_
    simp only [exchangedParam, inverseParam, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; push_cast; field_simp; ring
  have nc : ∀ {z τ : ℂ} {p p' : Param n}, a p = a p' → b τ p = b τ p' → ratMatrix z p τ = ratMatrix z p' τ := fun ha hb => by unfold ratMatrix; rw [ha, hb]
  have e1 : z / τ / τ⁻¹ = z := by field_simp
  have e2 : -1 / τ⁻¹ = -τ := by rw [neg_div, one_div, inv_inv]
  rw [inverseWronsk, inverseWronsk, inverseRat, inverseRat, neg_S, e1, e2]
  exact ⟨wronskCont_congr a1 b1, wronskCont_congr a2 b2, nc a1 b1, nc a2 b2, b1, b2⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
