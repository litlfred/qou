import QOU.Transcendental.Observations.DipoleStates.DipoleNorm

/-!
# DipoleStates: `inner_expL2_toLp`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 inner_expL2_toLp
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleStates

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombDipoleResolvent QOU.Observations.BetheLogSeries
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap
open QOU.Transcendental.Observations.CoulombSpectrum
open QOU.Transcendental.Observations.DipoleWeakResolvent
open QOU.Transcendental.Observations.LogMomentIntegrable
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {p : ℝ}

/-- `⟨e^{−qr} Q, g⟩` for a real square-integrable `g`. -/
theorem inner_expL2_toLp {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) {g : ℝ → ℝ}
    (hg : MemLp (fun r => (g r : ℂ)) 2 (volume.restrict (Ioi 0))) :
    ⟪expL2 hq Q, hg.toLp _⟫ = ((∫ r in Ioi (0:ℝ), expPoly q Q r * g r : ℝ) : ℂ) := by
  rw [L2.inner_def, ← integral_complex_ofReal]
  refine integral_congr_ae ?_
  filter_upwards [(expPoly_memLp hq Q).coeFn_toLp, hg.coeFn_toLp] with r h1 h2
  rw [expL2, h1, h2]
  simp [mul_comm]

end QOU.Transcendental.Observations.DipoleStates
