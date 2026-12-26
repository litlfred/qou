/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.BadShiftBoth

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_exchangedParam`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `poleResidue_exchangedParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the state integral at the parameters of the equation, without its prefactor -/
noncomputable def normIntegral (z : ℂ) (p : Param n) (τ : ℂ) : ℂ := stateIntegral (integralPoint z p τ) / poleResidue z (shiftA p) (shiftB τ p) τ 0

theorem poleResidue_exchangedParam {z τ : ℂ} (h : τ.im ≠ 0) {p : Param n} (hr : OffResonant p τ) :
    poleResidue z (shiftA p) (shiftB τ p) τ 0 = τ * poleResidue (z / τ) (fun i => shiftA p i / τ) (fun i => shiftB τ p i / τ) τ⁻¹ 0 := by
  have hs : τ ∈ slitPlane := Or.inr h
  have h0 := slitPlane_ne_zero hs
  have hy : polePoint (fun i => shiftB τ p i / τ) τ⁻¹ 0 = polePoint (shiftB τ p) τ 0 / τ := by simp only [polePoint]; field_simp; ring
  have y0 : polePoint (shiftB τ p) τ 0 = 2 := by simp only [polePoint, shiftB, Fin.cons_zero]; ring
  unfold poleResidue
  simp only [hy, ← add_div]
  have p1 : ∀ i, faddeevPhi ((polePoint (shiftB τ p) τ 0 + shiftA p i) / τ) τ⁻¹ = faddeevPhi (polePoint (shiftB τ p) τ 0 + shiftA p i) τ := fun i =>
    faddeevPhi_symm hs fun ⟨m, k, hk⟩ => hr.al i (-m - 1) (-k) (by rw [y0] at hk; simp only [shiftA] at hk; push_cast; linear_combination -hk)
  have p2 : ∀ i ∈ Finset.univ.erase (0 : Fin (n + 1)), faddeevRecip ((polePoint (shiftB τ p) τ 0 + shiftB τ p i) / τ) τ⁻¹ = faddeevRecip (polePoint (shiftB τ p) τ 0 + shiftB τ p i) τ := fun i hi =>
    faddeevRecip_symm h fun ⟨m, k, hk⟩ => hr.bb i 0 (Finset.ne_of_mem_erase hi) m k (by simp only [polePoint] at hk; linear_combination hk)
  rw [Finset.prod_congr rfl fun i _ => p1 i, Finset.prod_congr rfl p2, resPh_swap h,
    show polePoint (shiftB τ p) τ 0 / τ * (z / τ) / τ⁻¹ = polePoint (shiftB τ p) τ 0 * z / τ by field_simp]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
