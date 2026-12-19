import Mathlib.NumberTheory.ModularForms.JacobiTheta.OneVariable
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
/-!
# `GaussMassLatticeTheta`, step 1 of 9: `jacobiTheta_I_mul`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T1 jacobiTheta_I_mul
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace GaussMassLatticeTheta

open Real Complex

/-- The real theta sum `θ(s) = Σ_{n ∈ ℤ} e^{−π s n²}` (`q = e^{−πs}`, `θ = Σ q^{n²}`). -/
noncomputable def thetaR (s : ℝ) : ℝ := ∑' n : ℤ, Real.exp (-π * s * (n : ℝ) ^ 2)

theorem jacobiTheta_I_mul (s : ℝ) : jacobiTheta (I * s) = (thetaR s : ℂ) := by
  unfold jacobiTheta thetaR
  rw [Complex.ofReal_tsum]
  congr 1; funext n
  rw [Complex.ofReal_exp]; congr 1
  push_cast
  ring_nf; rw [I_sq]; ring

end GaussMassLatticeTheta
end QOU.Archimedean
