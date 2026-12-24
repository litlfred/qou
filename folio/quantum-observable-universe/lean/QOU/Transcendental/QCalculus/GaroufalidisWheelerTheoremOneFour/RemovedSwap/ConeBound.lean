/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedSwap.CrossesOfAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cone_bound`

The state integral times this product, on both half planes.

Archimedean step: T3 `cone_bound`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- bounded lattice points in the cone have bounded coordinates, near a real positive period -/
theorem cone_bound {τ₀ : ℂ} (h0 : 0 < τ₀.re) (R : ℝ) : ∃ N : ℕ, ∀ᶠ τ in 𝓝 τ₀, ∀ y : ℂ, ‖y‖ ≤ R → ∀ m n : ℕ, y = m + n * τ → m ≤ N ∧ n ≤ N := by
  obtain ⟨N, hN⟩ := exists_nat_ge (max R (2 * R / τ₀.re))
  refine ⟨N, ?_⟩
  have hc : ContinuousAt (fun τ : ℂ => τ.re) τ₀ := by fun_prop
  filter_upwards [hc.eventually (lt_mem_nhds (show τ₀.re / 2 < τ₀.re by linarith))] with τ hτ y hy m n hmn
  have h1 := (le_abs_self _).trans ((abs_re_le_norm y).trans hy)
  rw [hmn] at h1
  simp at h1
  have h2 : 0 ≤ (n : ℝ) * τ.re := by have : 0 < τ.re := by linarith
                                     positivity
  have h3 : (0 : ℝ) ≤ m := by positivity
  have h4 : (n : ℝ) * (τ₀.re / 2) ≤ n * τ.re := by gcongr
  constructor
  · exact_mod_cast (show (m : ℝ) ≤ N by linarith [le_max_left R (2 * R / τ₀.re)])
  · have : (n : ℝ) ≤ 2 * R / τ₀.re := by rw [le_div_iff₀ h0]; nlinarith
    exact_mod_cast this.trans ((le_max_right _ _).trans hN)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
