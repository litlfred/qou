import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.SumTau

/-!
# The jump of the double series: `sum_tau_neg`

A step of `Reflect`.

Archimedean step: T2 sum_tau_neg
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- `Σ_{j<N} τ(-a + ij)`. -/
theorem sum_tau_neg {a : ℂ} (ha : 0 < a.re) (N : ℕ) :
    ∑ j ∈ Finset.range N, tau (-a + I * j) =
      ∑ j ∈ Finset.range N, (I / (-a + I * j) / 2 + I / (-a + I * (j + 1 : ℕ)) / 2) -
        (log (a - I * N) - log a) := by
  have hr : ∀ j : ℕ, 0 < (a - I * j).re := fun j => by simpa using ha
  induction N with
  | zero => simp
  | succ N ih =>
    have h0 : a - I * N ≠ 0 := fun h => by have := hr N; rw [h] at this; simp at this
    have h0' : -a + I * N ≠ 0 := fun h => h0 (by linear_combination -h)
    have h1 : 1 + I / (-a + I * N) = (a - I * (N + 1 : ℕ)) / (a - I * N) := by
      field_simp; push_cast; ring
    rw [Finset.sum_range_succ, ih, Finset.sum_range_succ, tau_eq, h1,
      log_div_of_re_pos (hr _) (hr _)]
    rw [show -a + I * N + I = -a + I * (N + 1 : ℕ) by push_cast; ring]
    ring

end MathlibExt.EisensteinHalf
