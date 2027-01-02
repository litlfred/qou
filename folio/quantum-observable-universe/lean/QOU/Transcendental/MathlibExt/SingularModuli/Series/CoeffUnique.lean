import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerContinuousAt

/-!
# Power series with coefficients in a ring: `coeff_unique`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `coeff_unique`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem coeff_unique {a b : ℕ → ℂ} (h : ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => a n * z ^ n) (f z))
    (h' : ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => b n * z ^ n) (f z)) : a = b := by
  have e := (hasFPowerSeriesOnBall h).hasFPowerSeriesAt.eq_formalMultilinearSeries
    (hasFPowerSeriesOnBall h').hasFPowerSeriesAt
  funext n
  have := congrArg (fun T => T fun _ => (1 : ℂ)) (congrFun e n)
  simpa using this

end

end MathlibExt.SingularModuli
