import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.AbsThetaRSubOneLe

/-!
# `GaussMassLatticeTheta`, step 4 of 9: `abs_sqrt_mul_thetaR_sub_one_le`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T3 abs_sqrt_mul_thetaR_sub_one_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-- **The q → 1 limit, with an exact error.** For `s > 0`,
`|√s·θ(s) − 1| ≤ 2e^{−π/s}/(1 − e^{−π/s})`. With `q = e^{−πs}`, `θ(s) = Σ q^{n²}` and
`−log q = πs`, this says `√(−log q / π) · Σ_n q^{n²} → 1` as `q → 1⁻`, with a remainder
`e^{−π²/(−log q)}` that is smaller than every power of `log q`. -/
theorem abs_sqrt_mul_thetaR_sub_one_le (s : ℝ) (hs : 0 < s) :
    |Real.sqrt s * thetaR s - 1| ≤ 2 / (1 - Real.exp (-π / s)) * Real.exp (-π / s) := by
  have h := abs_thetaR_sub_one_le (1 / s) (by positivity)
  rw [thetaR_inv s hs] at h
  have e : -π * (1 / s) = -π / s := by ring
  rwa [e] at h

end GaussMassLatticeTheta
end QOU.Archimedean
