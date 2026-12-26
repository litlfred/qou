import MathlibExt.StraightDegree.Geometry
import QOU.Transcendental.HyperbolicVolume.Cocycle
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.VolumeForm
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Hyperbolic 3-space as a geometry

Archimedean step: T3 full

The hyperboloid of Hermitian matrices, seen from the origin, in the hyperplane where the last entry is `1`: the point
`(z, t)` of the upper half space is the vector `(|z|² + t², z, 1)` of `ℝ × ℂ × ℝ`. The image is the open set
`a > |z|²` of the hyperplane, so the geometry fills the hyperplane locally (`full`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- **Hyperbolic 3-space as a geometry**: the hyperboloid of Hermitian matrices, seen from the origin
in the hyperplane where the last entry is `1`. Its geodesic simplices are the hyperbolic ones. -/
def geom : Geom 3 (ℝ × ℂ × ℝ) H3 where
  L := liftH
  φ := (LinearMap.snd ℝ ℂ ℝ).comp (LinearMap.snd ℝ ℝ (ℂ × ℝ))
  φ_L _ := rfl
  ind := by
    -- the inverse map sends `(a, z, c)` to `(z, √(a - |z|²))`
    let back : ℝ × ℂ × ℝ → ℂ × ℝ := fun w => (w.2.1, Real.sqrt (w.1 - ‖w.2.1‖ ^ 2))
    have hb : back ∘ liftH = H3.coords := funext fun p => by
      refine Prod.ext rfl ?_
      show Real.sqrt (‖p.z‖ ^ 2 + p.t ^ 2 - ‖p.z‖ ^ 2) = p.t
      rw [add_sub_cancel_left, Real.sqrt_sq p.pos.le]
    have hbc : Continuous back := (continuous_fst.comp continuous_snd).prodMk
      (Real.continuous_sqrt.comp (by fun_prop))
    have hc := H3.isOpenEmbedding_coords.continuous
    have h1 : Continuous fun p : H3 => p.z := continuous_fst.comp hc
    have h2 : Continuous fun p : H3 => p.t := continuous_snd.comp hc
    exact .of_comp (((h1.norm.pow 2).add (h2.pow 2)).prodMk (h1.prodMk continuous_const)) hbc
      (hb ▸ H3.isOpenEmbedding_coords.isInducing)
  rank := by
    rw [Module.finrank_prod, Module.finrank_prod, Module.finrank_self, Complex.finrank_real_complex]
  ω := volForm
  ω_ne h := by
    have h1 : det4 eV = 0 := congrArg (fun f => f eV) h
    simp [det4, d4, eV] at h1

/-- Hyperbolic 3-space fills the hyperplane locally. -/
theorem full : geom.Full := fun p => by
  refine ⟨{w | 0 < w.1 - ‖w.2.1‖ ^ 2}, isOpen_lt continuous_const (by fun_prop), ?_,
    fun w hw hw3 => ⟨⟨w.2.1, Real.sqrt (w.1 - ‖w.2.1‖ ^ 2), Real.sqrt_pos.2 hw⟩, ?_⟩⟩
  · show 0 < ‖p.z‖ ^ 2 + p.t ^ 2 - ‖p.z‖ ^ 2
    rw [add_sub_cancel_left]
    exact pow_pos p.pos 2
  · refine Prod.ext ?_ (Prod.ext rfl (show w.2.2 = 1 from hw3).symm)
    show ‖w.2.1‖ ^ 2 + Real.sqrt (w.1 - ‖w.2.1‖ ^ 2) ^ 2 = w.1
    rw [Real.sq_sqrt (le_of_lt hw), add_sub_cancel]

end MathlibExt.StraightDegree.Hyperbolic
