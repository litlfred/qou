import QOU.Transcendental.QCalculus.ExtendedBloch.RogZeroPt

/-!
# The five-term relation over the upper half plane, and its lifts: `defect_ofReal`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

section Real

variable {x y : ℝ} (h0 : 0 < y) (hyx : y < x) (h1 : x < 1)
include h0 hyx h1

/-! ### The real base points -/

/-- At a real configuration the principal logarithms satisfy the linear relations. -/
theorem defect_ofReal : defect (zeroLift (x : ℂ) y) = 0 := by
  have hx : 0 < x := h0.trans hyx
  have h1y : 0 < 1 - y := by linarith
  have h1x : 0 < 1 - x := by linarith
  have hxy : 0 < x - y := by linarith
  obtain ⟨t, ht, t0, t1, t2, t3, t4⟩ := five_ofReal h0 hyx h1
  have la : ∀ i, (zeroLift (x : ℂ) y i).2.1 = (Real.log (t i) : ℂ) := fun i => by
    change log (five (x : ℂ) y i) = _
    rw [(ht i).1, ofReal_log (ht i).2.1.le]
  have lb : ∀ i, (zeroLift (x : ℂ) y i).2.2 = ((-Real.log (1 - t i) : ℝ) : ℂ) := fun i => by
    change -log (1 - five (x : ℂ) y i) = _
    rw [(ht i).1, ofReal_neg, ofReal_log (by linarith [(ht i).2.2])]
    push_cast; rfl
  have e2 : 1 - y / x = (x - y) / x := by field_simp
  have e3 : 1 - y * (1 - x) / (x * (1 - y)) = (x - y) / (x * (1 - y)) := by
    field_simp; ring
  have e4 : 1 - (1 - x) / (1 - y) = (x - y) / (1 - y) := by field_simp; ring
  funext j
  fin_cases j
  · change _ - (_ - _) = (0 : ℂ)
    rw [la, la, la, t0, t1, t2, Real.log_div h0.ne' hx.ne']
    push_cast; ring
  · change _ - (_ - _ + _ - _) = (0 : ℂ)
    rw [la, la, la, lb, lb, t0, t1, t3, Real.log_div (by positivity) (by positivity),
      Real.log_mul h0.ne' h1x.ne', Real.log_mul hx.ne' h1y.ne']
    push_cast; ring
  · change _ - (_ - _) = (0 : ℂ)
    rw [lb, lb, lb, t1, t2, t3, e2, e3, Real.log_div hxy.ne' (by positivity),
      Real.log_div hxy.ne' hx.ne', Real.log_mul hx.ne' h1y.ne']
    push_cast; ring
  · change _ - (_ - _) = (0 : ℂ)
    rw [la, lb, lb, t0, t1, t4, Real.log_div h1x.ne' h1y.ne']
    push_cast; ring
  · change _ - (_ - _ - _) = (0 : ℂ)
    rw [la, lb, lb, lb, t0, t1, t2, t4, e2, e4, Real.log_div hxy.ne' h1y.ne',
      Real.log_div hxy.ne' hx.ne']
    push_cast; ring

end Real

end ExtendedBloch
