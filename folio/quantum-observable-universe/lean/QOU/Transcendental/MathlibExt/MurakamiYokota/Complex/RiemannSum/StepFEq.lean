import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.RiemannSum.IntegralStepF

/-!
# Riemann sums with a logarithmic singularity: `stepF_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `stepF_eq`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace MathlibExt.MurakamiYokota

theorem stepF_eq (b : ℝ) {h : ℝ} {T : Finset ℕ} {x : ℝ} {j : ℕ} (hj : j ∈ T)
    (hx : x ∈ Ioc (((j : ℝ) - 1) * h) (j * h)) (hh : 0 < h) :
    stepF b h T x = Real.log |cosF b (j * h)| := by
  unfold stepF
  rw [Finset.sum_eq_single_of_mem j hj, indicator_of_mem hx]
  intro i _ hij
  refine indicator_of_notMem (fun hi => hij ?_) _
  have h1 : ((i : ℝ) - 1) < j := lt_of_mul_lt_mul_right (hi.1.trans_le hx.2) hh.le
  have h2 : ((j : ℝ) - 1) < i := lt_of_mul_lt_mul_right (hx.1.trans_le hi.2) hh.le
  have h3 : (i : ℝ) < j + 1 := by linarith
  have h4 : (j : ℝ) < i + 1 := by linarith
  have h3' : i < j + 1 := by exact_mod_cast h3
  have h4' : j < i + 1 := by exact_mod_cast h4
  omega

end MathlibExt.MurakamiYokota
