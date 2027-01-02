import QOU.Transcendental.Observations.DipoleStates.DipoleLog

/-!
# DipoleStates: `dipole_states`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 dipole_states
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

variable {μ : Measure ℝ}

/-- The excitation energy `p² − (p/(n + 2))²` of the P level `n`. -/
noncomputable def gapP (p : ℝ) (n : ℕ) : ℝ := p ^ 2 - (p / (n + 2)) ^ 2

/-- The oscillator weight of the P level `n` in the 1s dipole. -/
noncomputable def weightP (hp : 0 < p) (n : ℕ) : ℝ := weight 1 (half_pos hp) (dipL2 hp) n

/-- **Completeness for the dipole**: any integral over the excitation energies is the sum over the
P levels plus the continuum from `p²` on. -/
theorem dipole_states {hp : 0 < p} (h : IsDipoleMeasure hp μ) {g : ℝ → ℝ}
    (hg : Integrable (fun E => g (E + p ^ 2)) μ) :
    HasSum (fun n => weightP hp n * g (gapP p n))
      (∫ E, g (E + p ^ 2) ∂μ - ∫ E in Ici 0, g (E + p ^ 2) ∂μ) := by
  have := hasSum_level (kapForm_ne hp) (half_pos hp) h hg
  have hlev : ∀ n, level 1 (p / 2) n + p ^ 2 = gapP p n := fun n => by
    have : (n : ℝ) + ((1:ℕ) + 1) = n + 2 := by push_cast; ring
    rw [level, scale, gapP, this]; push_cast; ring
  simp only [toL2_dipole, hlev] at this
  exact this

end QOU.Transcendental.Observations.DipoleStates
