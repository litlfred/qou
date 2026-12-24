import QOU.Transcendental.MathlibExt.GrossKoblitz.NormUniformizerLtOne

/-!
# Gross–Koblitz formula: `norm_pow_le_factorial`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_pow_le_factorial
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]

/-- `π^k / k!` is integral. -/
theorem norm_pow_le_factorial {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (k : ℕ) :
    ‖ϖ‖ ^ k ≤ ‖(k.factorial : ℚ_[p])‖ := by
  have h0 : p - 1 ≠ 0 := by have := hp.out.one_lt; omega
  refine (pow_le_pow_iff_left₀ (by positivity) (norm_nonneg _) h0).mp ?_
  rw [← pow_mul, mul_comm, pow_mul, norm_uniformizer_pow hϖ, norm_factorial, Padic.norm_p, ← pow_mul]
  refine pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀
    (by exact_mod_cast hp.out.one_lt.le)) ?_
  rw [mul_comm, sub_one_mul_padicValNat_factorial]; exact Nat.sub_le _ _

end MoritaGamma
