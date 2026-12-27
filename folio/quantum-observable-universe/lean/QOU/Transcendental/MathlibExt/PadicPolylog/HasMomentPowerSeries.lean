/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentIterate
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentNormLe

/-!
# The integral on the open unit disc

Archimedean step: T3 `HasMoment.hasSum_of_norm_lt_one`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- For `‖z‖ < 1` the integral of `g` is `∑_a g(a) z^a`. -/
theorem HasMoment.hasSum_of_norm_lt_one {g : C(ℤ_[p], ℤ_[p])} {z u m : R} (hz : ‖z‖ < 1)
    (hu : ‖u‖ ≤ 1) (h : u * (1 - z) = 1) (hm : HasMoment g z u m) :
    HasSum (fun a : ℕ => coeff p R (g a) * z ^ a) m := by
  have hs : Summable fun a : ℕ => coeff p R (g a) * z ^ a := by
    refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
    rw [Nat.cofinite_eq_atTop]
    refine squeeze_zero_norm (fun k => ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg z) hz)
    rw [mul_comm]
    exact (norm_mul_le_left (by rw [norm_coeff]; exact PadicInt.norm_le_one _)).trans
      (_root_.norm_pow_le z k)
  refine (hs.hasSum_iff_tendsto_nat).2 ?_
  rw [← tendsto_sub_nhds_zero_iff]
  refine squeeze_zero_norm (fun N => ?_)
    (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg z) hz).mul_const ‖g‖)
  obtain ⟨m', hm'⟩ := exists_hasMoment (translate N g) hz.le hu
  have e : ∑ a ∈ range N, coeff p R (g a) * z ^ a - m = -(z ^ N * m') := by
    linear_combination -hm.iterate hz.le hu h N hm'
  rw [e, norm_neg]
  refine (norm_mul_le _ _).trans (mul_le_mul (_root_.norm_pow_le z N) ?_ (norm_nonneg _)
    (by positivity))
  refine (hm'.norm_le hz.le hu).trans ?_
  exact (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x => g.norm_coe_le_norm _

end MathlibExt.PadicPolylog
