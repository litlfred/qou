/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.QCalculus.LiOneOne.DepthReduction

/-!
# The derivative of `Li_{1,1}` in its first argument

With `hasDerivAt_liOneOne` this gives the total differential
`d Li_{1,1} = log (1 - y) dlog (1 - x) + log (1 - x y) (dlog x - dlog (1 - x)) + log (1 - x y) dlog (1 - y)`,
from which the symbol of `Li_{1,1}` is read off.

Archimedean step: T1 hasDerivAt_liOneOne_fst
-/

set_option autoImplicit false

namespace QOU.MathlibExt

/-- `∂/∂x Li_{1,1}(x, y) = log (1 - x y) (1 / x + 1 / (1 - x)) - log (1 - y) / (1 - x)` for `‖y‖ < 1`,
`‖x y‖ < 1` and `x ≠ 0, 1`. -/
theorem hasDerivAt_liOneOne_fst {x y : ℂ} (hy : ‖y‖ < 1) (hxy : ‖x * y‖ < 1) (hx0 : x ≠ 0)
    (hx1 : x ≠ 1) :
    HasDerivAt (fun x => ∑' n, liOneOneCoeff x n * y ^ n)
      (Complex.log (1 - x * y) * (1 / x + 1 / (1 - x)) - Complex.log (1 - y) / (1 - x)) x := by
  have re1 : ∀ w : ℂ, ‖w‖ < 1 → 0 < (1 - w).re := fun w hw => by
    have := (Complex.re_le_norm w).trans_lt hw
    rw [Complex.sub_re, Complex.one_re]; linarith
  have ev : (fun x => ∑' n, liOneOneCoeff x n * y ^ n) =ᶠ[nhds x] fun x => cLiTwoExt (y * (x - 1) / (1 - y))
      - cLiTwoExt (y / (y - 1)) - cLiTwoExt (x * y) := by
    filter_upwards [(isOpen_lt (continuous_id.mul continuous_const).norm continuous_const).mem_nhds
      hxy] with z hz using (hasSum_liOneOne hy hz).tsum_eq
  refine HasDerivAt.congr_of_eventuallyEq ?_ ev
  have hy1 : 1 - y ≠ 0 := fun h => by have := re1 y hy; simp [h] at this
  have hx1' : 1 - x ≠ 0 := sub_ne_zero.2 hx1.symm
  have e1 : 1 - y * (x - 1) / (1 - y) = (1 - x * y) / (1 - y) := by
    rw [eq_div_iff hy1, sub_mul, div_mul_cancel₀ _ hy1]; ring
  obtain ⟨l1, s1⟩ := log_div_of_re_pos (re1 _ hxy) (re1 _ hy)
  obtain ⟨D1, d1, m1, -⟩ := exists_hasDerivAt_cLiTwoExt (z := y * (x - 1) / (1 - y)) (by rwa [e1])
  obtain ⟨D3, d3, m3, -⟩ := exists_hasDerivAt_cLiTwoExt (z := x * y) (Or.inl (re1 _ hxy))
  have f1 : HasDerivAt (fun x => y * (x - 1) / (1 - y)) (y * 1 / (1 - y)) x :=
    (((hasDerivAt_id x).sub_const 1).const_mul y).div_const _
  have f3 : HasDerivAt (fun x => x * y) (1 * y) x := (hasDerivAt_id x).mul_const y
  refine (((d1.comp x f1).sub_const _).sub (d3.comp x f3)).congr_deriv ?_
  rw [e1, l1] at m1
  have k1 : D1 * (y * 1 / (1 - y)) * (1 - x) = Complex.log (1 - x * y) - Complex.log (1 - y) := by
    have : D1 * (y * 1 / (1 - y)) * (1 - x) = -(D1 * (y * (x - 1) / (1 - y))) := by ring
    rw [this, m1, neg_neg]
  have k1' := (eq_div_iff hx1').2 k1
  have k3 : D3 * (1 * y) = -Complex.log (1 - x * y) / x := by
    rw [eq_div_iff hx0, ← m3]; ring
  rw [k1', k3]
  ring

end QOU.MathlibExt
