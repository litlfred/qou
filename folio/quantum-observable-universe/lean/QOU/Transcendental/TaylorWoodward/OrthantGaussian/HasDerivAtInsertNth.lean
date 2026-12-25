/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegralDeriv

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `hasDerivAt_insertNth`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

theorem hasDerivAt_insertNth (k i : Fin (n + 1)) (y : Fin n → ℝ) (t : ℝ) :
    HasDerivAt (fun t : ℝ => (k.insertNth t y : Fin (n + 1) → ℝ) i) (if i = k then 1 else 0) t := by
  rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
  · simpa using hasDerivAt_id' t
  · simpa [Fin.succAbove_ne] using hasDerivAt_const t (y j)

end parts

end

end MathlibExt.OrthantGaussian
