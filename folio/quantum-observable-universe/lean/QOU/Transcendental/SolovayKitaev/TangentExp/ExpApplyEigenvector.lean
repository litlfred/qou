import QOU.Transcendental.SolovayKitaev.TangentExp.ExistsMemEqExp

/-!
# exp apply eigenvector

The exponential of an operator on an eigenvector.

One step of `TangentExp.lean`.

Archimedean step: T3 `exp_apply_eigenvector`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- The exponential of an operator on an eigenvector. -/
theorem exp_apply_eigenvector (T : E →L[ℂ] E) {v : E} {z : ℂ} (h : T v = z • v) :
    (NormedSpace.exp ℂ T) v = Complex.exp z • v := by
  have : CompleteSpace E := FiniteDimensional.complete ℂ E
  have hpow : ∀ n : ℕ, (T ^ n) v = z ^ n • v := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', ContinuousLinearMap.mul_apply, ih, map_smul, h, smul_smul, pow_succ]
  have h1 := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) T).mapL (ContinuousLinearMap.apply ℂ E v)
  have h2 := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) z).smul_const v
  rw [← Complex.exp_eq_exp_ℂ] at h2
  refine h1.unique ?_
  convert h2 using 2 with n
  show ((n.factorial : ℂ)⁻¹ • T ^ n) v = _
  rw [ContinuousLinearMap.smul_apply, hpow, smul_smul, smul_eq_mul]

end Operators

end QOU.InformationTheory
