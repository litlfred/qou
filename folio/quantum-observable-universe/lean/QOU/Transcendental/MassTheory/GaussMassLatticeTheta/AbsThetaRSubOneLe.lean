import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.ThetaRInv

/-!
# `GaussMassLatticeTheta`, step 3 of 9: `abs_thetaR_sub_one_le`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T3 abs_thetaR_sub_one_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-- `|θ(u) − 1| ≤ 2e^{−πu}/(1 − e^{−πu})` for `u > 0`. -/
theorem abs_thetaR_sub_one_le (u : ℝ) (hu : 0 < u) :
    |thetaR u - 1| ≤ 2 / (1 - Real.exp (-π * u)) * Real.exp (-π * u) := by
  have h := norm_jacobiTheta_sub_one_le (τ := I * u) (by simp [hu])
  rw [jacobiTheta_I_mul] at h
  have him : (I * (u : ℂ)).im = u := by simp
  rw [him] at h
  have : ‖(thetaR u : ℂ) - 1‖ = |thetaR u - 1| := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
  rwa [this] at h

end GaussMassLatticeTheta
end QOU.Archimedean
