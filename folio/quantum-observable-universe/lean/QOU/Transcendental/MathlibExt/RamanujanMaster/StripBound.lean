/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.PointwiseBound

/-!
# Uniform bound in a vertical strip

The constant of the pointwise bound is continuous in `Re s`, so it is bounded on a compact strip.

Archimedean step: T3 `Admissible.strip_bound`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- A uniform bound in a closed vertical strip, away from the real axis. -/
theorem Admissible.strip_bound (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) (n : ℕ)
    {a b : ℝ} (h0 : 0 < a + n) (h1 : b < δ) :
    ∃ K : ℝ, ∀ s : ℂ, a ≤ s.re → s.re ≤ b → (n = 0 ∨ 1 ≤ |s.im|) →
      ‖R φ x n n s‖ ≤ K * Real.exp (-((angle A - A) * |s.im|)) := by
  have hc : ContinuousOn (fun σ : ℝ => cG A (σ + n) * (C * Real.exp (-(P * σ))) * x ^ (-σ))
      (Icc a b) := by
    intro σ hσ
    have hpos : 0 < σ + n := by linarith [hσ.1]
    have hG : ContinuousAt Real.Gamma (σ + n) :=
      (Real.differentiableAt_Gamma fun m => by
        have : (0 : ℝ) ≤ m := m.cast_nonneg
        linarith).continuousAt
    have hG' : ContinuousAt (fun σ : ℝ => Real.Gamma (σ + n)) σ :=
      ContinuousAt.comp (f := fun σ : ℝ => σ + n) hG (by fun_prop)
    unfold cG
    refine ContinuousAt.continuousWithinAt ?_
    refine ((ContinuousAt.mul ?_ hG').mul (by fun_prop)).mul ?_
    · exact ContinuousAt.rpow (by fun_prop) (by fun_prop) (Or.inl H.basic.2.2.2.2.ne')
    · exact ContinuousAt.rpow (by fun_prop) (by fun_prop) (Or.inl hx.ne')
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn hc
  refine ⟨K, fun s ha hb hs => (H.norm_R_le hx n (by linarith) (by linarith)).trans ?_⟩
  gcongr
  have h2 := (le_abs_self _).trans (hK s.re ⟨ha, hb⟩)
  have hp : 1 ≤ ∏ j ∈ Finset.range n, ‖s + (j : ℂ)‖ := by
    rcases hs with rfl | hs
    · simp
    · have h1 := Finset.prod_le_prod₀ (s := Finset.range n) (f := fun _ => (1 : ℝ))
        (g := fun j : ℕ => ‖s + (j : ℂ)‖) (fun _ _ => zero_le_one) (fun j _ => by
          refine hs.trans ?_
          simpa using abs_im_le_norm (s + (j : ℂ)))
      simpa using h1
  have hK0 : 0 ≤ K := (abs_nonneg _).trans (hK s.re ⟨ha, hb⟩)
  rw [div_le_iff₀ (by linarith)]
  nlinarith

end Complex.RamanujanMaster
