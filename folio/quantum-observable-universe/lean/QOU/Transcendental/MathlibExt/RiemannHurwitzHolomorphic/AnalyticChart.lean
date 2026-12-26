import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions

/-!
# A holomorphic map is analytic in charts

A holomorphic map `π : S → Y` of Riemann surfaces is an analytic function in the preferred charts at any
two points, wherever it is defined there (`analyticAt_chart`).

Archimedean step: T3 analyticAt_chart
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Manifold

variable {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

/-- **A holomorphic map is analytic in charts.** -/
theorem analyticAt_chart [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] {π : S → Y}
    (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (a : S) (b : Y) (z : S) (hz : z ∈ (chartAt ℂ a).source)
    (hπz : π z ∈ (chartAt ℂ b).source) :
    AnalyticAt ℂ (fun w => chartAt ℂ b (π ((chartAt ℂ a).symm w))) (chartAt ℂ a z) := by
  set φ := chartAt ℂ a
  set ψ := chartAt ℂ b
  have hWo : IsOpen (φ.target ∩ φ.symm ⁻¹' (π ⁻¹' ψ.source)) :=
    φ.continuousOn_symm.isOpen_inter_preimage φ.open_target
      (ψ.open_source.preimage hπ.continuous)
  have hd : DifferentiableOn ℂ (fun w => ψ (π (φ.symm w)))
      (φ.target ∩ φ.symm ⁻¹' (π ⁻¹' ψ.source)) := by
    rintro w ⟨hw, hw'⟩
    have h := hπ (φ.symm w)
    rw [mdifferentiableAt_iff_of_mem_source (x := a) (y := b) (φ.map_target hw) hw'] at h
    have hd := h.2
    simp only [mfld_simps] at hd
    rw [φ.right_inv hw] at hd
    exact (hd.differentiableAt (by simp)).differentiableWithinAt
  exact hd.analyticAt (hWo.mem_nhds ⟨φ.map_source hz, by simpa [φ.left_inv hz] using hπz⟩)

end MathlibExt.RiemannHurwitzHolomorphic
