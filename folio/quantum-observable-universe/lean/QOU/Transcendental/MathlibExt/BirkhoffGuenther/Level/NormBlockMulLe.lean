import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Laurent
import MathlibExt.BirkhoffGuenther.NormalForm

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `norm_blockMul_le`

A step of `Level`.

Archimedean step: T2 norm_blockMul_le
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

theorem norm_blockMul_le (x y : ι → ι → R) : ‖blockMul x y‖ ≤ Fintype.card ι * ‖x‖ * ‖y‖ := by
  refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i =>
    (pi_norm_le_iff_of_nonneg (by positivity)).2 fun j => ?_
  refine (norm_sum_le_of_le (n := fun _ => ‖x‖ * ‖y‖) _ fun l _ => ?_).trans (le_of_eq ?_)
  · exact (norm_mul_le _ _).trans
      (mul_le_mul ((norm_le_pi_norm (x i) l).trans (norm_le_pi_norm x i))
      ((norm_le_pi_norm (y l) j).trans (norm_le_pi_norm y l)) (norm_nonneg _) (norm_nonneg _))
  · rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_assoc]

end MathlibExt.BirkhoffGuenther
