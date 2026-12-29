import QOU.Transcendental.MathlibExt.QDiffSummation.HasSumLaurentComplex
import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeffComp
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# The Laurent expansion of a function with values in a Banach space

Archimedean step: T1 hasSum_laurent
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- A function holomorphic on `ℂ \ {0}` is the sum of its Laurent series. -/
theorem hasSum_laurent {f : ℂ → E} (hf : DifferentiableOn ℂ f {0}ᶜ) {z : ℂ} (hz : z ≠ 0) :
    HasSum (fun n : ℤ => z ^ n • laurentCoeff f n) (f z) := by
  have hs : Summable fun n : ℤ => z ^ n • laurentCoeff f n := by
    refine Summable.of_norm ((summable_of_bounds (fun n => norm_nonneg (laurentCoeff f n))
      (fun r hr => exists_norm_laurentCoeff_le hf hr) (norm_pos_iff.2 hz)).congr fun n => ?_)
    rw [norm_smul, norm_zpow, mul_comm]
  obtain ⟨s, hs⟩ := hs
  suffices s = f z from this ▸ hs
  refine (SeparatingDual.eq_iff_forall_dual_eq (R := ℂ)).2 fun ℓ => ?_
  refine (ℓ.hasSum hs).unique ((hasSum_laurent_complex (f := fun w => ℓ (f w))
    (ℓ.differentiable.comp_differentiableOn hf) hz).congr_fun fun n => ?_)
  rw [laurentCoeff_comp ℓ hf, map_smul, smul_eq_mul]

end MathlibExt.QDiffSummation
