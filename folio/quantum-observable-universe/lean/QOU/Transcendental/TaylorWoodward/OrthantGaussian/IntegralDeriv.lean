/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegralSplit

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integral_deriv`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

/-- **Integration by parts in the coordinate `k`.** -/
theorem integral_deriv (k : Fin (n + 1)) {F F' : (Fin (n + 1) → ℝ) → ℝ} (hF' : Integrable F' (orthant (n + 1)))
    (hd : ∀ y t, HasDerivAt (fun t => F (k.insertNth t y)) (F' (k.insertNth t y)) t)
    (h0 : ∀ y : Fin n → ℝ, (∀ i, 0 < y i) → Tendsto (fun t => F (k.insertNth t y)) atTop (𝓝 0)) :
    ∫ s, F' s ∂orthant (n + 1) = -∫ y, F (k.insertNth 0 y) ∂orthant n := by
  obtain ⟨e, i⟩ := integral_split k hF'
  rw [e, ← integral_neg]
  refine integral_congr_ae ?_
  filter_upwards [i, ae_pos n] with y hy yp
  rw [integral_Ioi_of_hasDerivAt_of_tendsto' (fun t _ => hd y t) hy (h0 y yp), zero_sub]

end parts

end

end MathlibExt.OrthantGaussian
