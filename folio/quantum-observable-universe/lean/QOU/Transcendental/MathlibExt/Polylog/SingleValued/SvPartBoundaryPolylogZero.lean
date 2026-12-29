import QOU.Transcendental.MathlibExt.Polylog.SingleValued.TendstoPolylogBoundary
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogConj

/-!
# `SingleValued`, `svPart_boundaryPolylog_zero`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 svPart_boundaryPolylog_zero
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- `Re (u / (1 - u)) = -1/2` on the unit circle. -/
theorem svPart_boundaryPolylog_zero {n : ℕ} (hn : ¬Even n) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    svPart n (boundaryPolylog 0 u) = -(1 / 2) := by
  have hs : u.re * u.re + u.im * u.im = 1 := by
    rw [← normSq_apply, normSq_eq_norm_sq, hu, one_pow]
  have hr : 1 - u.re ≠ 0 := by
    have h2 := one_sub_mem_slitPlane hu h1
    intro h
    have h3 : u.im = 0 := by nlinarith [mul_self_nonneg u.im]
    rw [mem_slitPlane_iff] at h2
    simp [h, h3] at h2
  rw [svPart, if_neg hn, reLm_coe, boundaryPolylog, div_re]
  have h4 : normSq (1 - u) = 2 * (1 - u.re) := by rw [normSq_apply]; simp; linear_combination hs
  rw [h4]
  simp
  field_simp
  linear_combination -hs

end Polylog
