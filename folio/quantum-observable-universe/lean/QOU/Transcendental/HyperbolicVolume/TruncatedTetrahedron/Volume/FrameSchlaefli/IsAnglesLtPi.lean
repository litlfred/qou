import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameVolume
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.SurfaceDerivative

/-!
# Schläfli's formula for truncated tetrahedra: `IsAngles.lt_pi`

A step of `FrameSchlaefli.lean`.

Archimedean step: T3 IsAngles.lt_pi
-/

set_option autoImplicit false

open MeasureTheory QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

theorem IsAngles.lt_pi {α : Fin 6 → ℝ} (h : IsAngles α) (e : Fin 6) : α e < Real.pi := by
  have t0 : α 0 + α 1 + α 2 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 0
  have t1 : α 0 + α 4 + α 5 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 1
  have t2 : α 3 + α 1 + α 5 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 2
  have h0 := h.1 0; have h1 := h.1 1; have h2 := h.1 2
  have h3 := h.1 3; have h4 := h.1 4; have h5 := h.1 5
  fin_cases e <;> simp <;> linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
