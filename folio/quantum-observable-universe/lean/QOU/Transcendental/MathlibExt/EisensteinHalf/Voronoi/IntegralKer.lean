import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.ContinuousKer

/-!
# Voronoi's formula at spectral parameter ½: `integral_ker`

A step of `Voronoi`.

Archimedean step: T2 integral_ker
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

theorem integral_ker {a : ℂ} (ha : 0 < a.re) (u v : ℝ) :
    ∫ x in u..v, ker a x = (log (a + I * v) + log (a - I * v)) -
      (log (a + I * u) + log (a - I * u)) := by
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x : ℝ =>
    log (a + I * x) + log (a - I * x)) (fun x _ => ?_) ((continuous_ker ha).intervalIntegrable _ _)
  have hi : HasDerivAt (fun x : ℝ => I * (x : ℂ)) I x := by
    simpa using (hasDerivAt_id x).ofReal_comp.const_mul I
  have h1 := (hi.const_add a).clog_real (x := x) (mem_slitPlane_iff.2 (.inl (by simpa using ha)))
  have h2 := (hi.const_sub a).clog_real (x := x) (mem_slitPlane_iff.2 (.inl (by simpa using ha)))
  refine (h1.add h2).congr_deriv ?_
  have e1 : a + I * x ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
  have e2 : a - I * x ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
  have e3 : a ^ 2 + (x : ℂ) ^ 2 = (a + I * x) * (a - I * x) := by
    linear_combination (x : ℂ) ^ 2 * I_sq
  rw [ker, e3]
  field_simp
  linear_combination -2 * (x : ℂ) * I_sq

end MathlibExt.EisensteinHalf
