import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `QCltFMN`, step 9 of 12: `rate_eq`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `rate_eq`
-/

namespace QOU.Observations.QCltFMN


variable {N D A : ℝ}

/-- The right-hand side of Corollary 30 without its constant, `V` the variance. -/
noncomputable def rate (V N D A : ℝ) : ℝ := A ^ 3 / (√(V / (N * D))) ^ 3 * √(D / N)

/-- The rate in terms of `√V`. -/
theorem rate_eq {V : ℝ} (hV : 0 < V) (hN : 0 < N) (hD : 0 < D) :
    rate V N D A = N * D ^ 2 * A ^ 3 / √V ^ 3 := by
  have hND : 0 < N * D := by positivity
  have h1 : √(D / N) = D / √(N * D) := by
    rw [show D / N = D ^ 2 / (N * D) by field_simp, Real.sqrt_div (by positivity),
      Real.sqrt_sq hD.le]
  have h2 : √(N * D) ^ 2 = N * D := Real.sq_sqrt hND.le
  have h3 : 0 < √(N * D) := Real.sqrt_pos.2 hND
  have h4 : 0 < √V := Real.sqrt_pos.2 hV
  rw [rate, h1, Real.sqrt_div hV.le]
  field_simp
  rw [h2]; ring

end QOU.Observations.QCltFMN
