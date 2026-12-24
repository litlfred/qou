import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.EventuallySplit
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoAOf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoBOf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoCrit
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoRate

/-!
# The critical point depends continuously on the colours

The other steps are in the modules of `CriticalContinuity/`, one theorem in each.

Archimedean step: T3 rate_eq_of_isMaxOn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem rate_eq_of_isMaxOn {θ : Fin 6 → ℝ} {x y : ℝ}
    (hx : x ∈ racahInterval θ ∧ IsMaxOn (phase θ) (racahInterval θ) x)
    (hy : y ∈ racahInterval θ ∧ IsMaxOn (phase θ) (racahInterval θ) y) :
    rate (aOf θ x) (bOf θ x) = rate (aOf θ y) (bOf θ y) := by
  rw [← sixJRate_eq, ← sixJRate_eq, sixJRate, sixJRate]
  have h1 : phase θ x ≤ phase θ y := hy.2 hx.1
  have h2 : phase θ y ≤ phase θ x := hx.2 hy.1
  rw [le_antisymm h1 h2]

end QOU.HyperbolicVolume.TruncatedTetrahedron
