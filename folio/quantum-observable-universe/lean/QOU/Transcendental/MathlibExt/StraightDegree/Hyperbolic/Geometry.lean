import MathlibExt.StraightDegree.Geometry
import QOU.Transcendental.HyperbolicVolume.Cocycle

/-!
# Hyperbolic 3-space as a geometry

Archimedean step: T3 full

The hyperboloid of Hermitian matrices, seen from the origin in the hyperplane where the last entry is `1`: the point
`(z, t)` of the upper half space has coordinates `(|z|² + t², Re z, Im z, 1)`. The image is the open set
`w₀ > w₁² + w₂²` of the hyperplane, so the geometry fills the hyperplane locally (`full`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- The point of `H³` with given coordinates in the hyperplane, continuously extended. -/
def back (w : Fin 4 → ℝ) : ℂ × ℝ := (⟨w 1, w 2⟩, Real.sqrt (w 0 - (w 1 ^ 2 + w 2 ^ 2)))

/-- The coordinates determine the point. -/
def geomInd : IsInducing fun p : H3 => rowV (liftH p) := by
  have hb : back ∘ (fun p : H3 => rowV (liftH p)) = H3.coords := funext fun p => by
    have h : ‖p.z‖ ^ 2 = p.z.re ^ 2 + p.z.im ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
    refine Prod.ext rfl ?_
    show Real.sqrt (‖p.z‖ ^ 2 + p.t ^ 2 - (p.z.re ^ 2 + p.z.im ^ 2)) = p.t
    rw [h, add_sub_cancel_left, Real.sqrt_sq p.pos.le]
  have hbc : Continuous back := by
    refine Continuous.prodMk ?_ (Real.continuous_sqrt.comp (by fun_prop))
    have : (fun w : Fin 4 → ℝ => (⟨w 1, w 2⟩ : ℂ)) = fun w => (w 1 : ℂ) + (w 2 : ℂ) * Complex.I :=
      funext fun w => Complex.mk_eq_add_mul_I _ _
    rw [this]; fun_prop
  have hc := H3.isOpenEmbedding_coords.continuous
  have h1 : Continuous fun p : H3 => p.z := continuous_fst.comp hc
  have h2 : Continuous fun p : H3 => p.t := continuous_snd.comp hc
  refine .of_comp (continuous_pi fun i => ?_) hbc (hb ▸ H3.isOpenEmbedding_coords.isInducing)
  fin_cases i
  · exact (h1.norm.pow 2).add (h2.pow 2)
  · exact Complex.continuous_re.comp h1
  · exact Complex.continuous_im.comp h1
  · exact continuous_const

/-- **Hyperbolic 3-space as a geometry**: the hyperboloid of Hermitian matrices, seen from the origin
in the hyperplane where the last entry is `1`. Its geodesic simplices are the hyperbolic ones. -/
def geom : Geom 3 H3 where
  L p := rowV (liftH p)
  φ := LinearMap.proj 3
  φ_L _ := rfl
  ind := geomInd

/-- Hyperbolic 3-space fills the hyperplane locally. -/
theorem full : geom.Full := fun p => by
  have h : ‖p.z‖ ^ 2 = p.z.re ^ 2 + p.z.im ^ 2 := by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
  refine ⟨{w | 0 < w 0 - (w 1 ^ 2 + w 2 ^ 2)}, isOpen_lt continuous_const (by fun_prop), ?_,
    fun w hw hw3 => ⟨⟨⟨w 1, w 2⟩, Real.sqrt (w 0 - (w 1 ^ 2 + w 2 ^ 2)), Real.sqrt_pos.2 hw⟩, ?_⟩⟩
  · show 0 < ‖p.z‖ ^ 2 + p.t ^ 2 - (p.z.re ^ 2 + p.z.im ^ 2)
    rw [h, add_sub_cancel_left]
    exact pow_pos p.pos 2
  · funext i
    fin_cases i
    · show ‖(⟨w 1, w 2⟩ : ℂ)‖ ^ 2 + Real.sqrt (w 0 - (w 1 ^ 2 + w 2 ^ 2)) ^ 2 = w 0
      rw [Real.sq_sqrt (le_of_lt hw), ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
    · rfl
    · rfl
    · exact (show w 3 = 1 from hw3).symm

end MathlibExt.StraightDegree.Hyperbolic
