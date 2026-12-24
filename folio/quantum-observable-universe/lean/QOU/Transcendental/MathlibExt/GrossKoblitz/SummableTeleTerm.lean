import QOU.Transcendental.MathlibExt.GrossKoblitz.TendstoIndex

/-!
# Gross–Koblitz formula: `summable_teleTerm`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 summable_teleTerm
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem summable_teleTerm (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) (x : ℤ_[p]) :
    Summable (teleTerm p a k x) := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop, tendsto_zero_iff_norm_tendsto_zero]
  refine squeeze_zero (fun _ => norm_nonneg _) (norm_teleTerm_le hp2 ha k x) ?_
  simpa only [mul_zero, Function.comp_def] using
    ((tendsto_coeffBound hp2).comp (tendsto_index a k)).const_mul ((p : ℝ) ^ (2 * k + 2))

end MoritaGamma
