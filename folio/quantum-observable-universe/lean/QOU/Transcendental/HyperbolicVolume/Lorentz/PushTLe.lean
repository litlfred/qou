import QOU.Transcendental.HyperbolicVolume.Lorentz.NullEqSmul

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `pushT_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `pushT_le`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

section Push
variable {X O : ℝ × ℂ × ℝ}

/-! ### Pushing a vertex out to the sphere at infinity -/

/-- The first `s ≥ 0` at which `X − s O` leaves the future cone. -/
noncomputable def pushT (X O : ℝ × ℂ × ℝ) : ℝ := (Bf X O - Real.sqrt (disc X O)) / Q O

/-- If `X − s₀ O` is not timelike, then the discriminant is `≥ 0` and `pushT ≤ s₀`. -/
theorem pushT_le (hO : 0 < Q O) (s₀ : ℝ) (h : Q (X - s₀ • O) ≤ 0) :
    0 ≤ disc X O ∧ pushT X O ≤ s₀ := by
  have h1 := Q_push_mul (X := X) (O := O) s₀
  have hle : (Q O * s₀ - Bf X O) ^ 2 ≤ disc X O := by nlinarith
  refine ⟨le_trans (sq_nonneg _) hle, ?_⟩
  have := Real.abs_le_sqrt hle
  rw [pushT, div_le_iff₀ hO]
  linarith [le_abs_self (Q O * s₀ - Bf X O), neg_abs_le (Q O * s₀ - Bf X O)]

end Push
end QOU.HyperbolicVolume
