import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `setIntegral_split`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `setIntegral_split`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- Integration over a product of an interval and the cube. -/
lemma setIntegral_split (F : E4 → ℝ) (hF : IntegrableOn F {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}) :
    ∫ q in {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}, F q =
      ∫ r in Ioo (0 : ℝ) 1, ∫ x in Icc (0 : E3) 1, F (WithLp.toLp 2 (Fin.cons r x)) := by
  let e : ℝ × E3 ≃ᵐ E4 := (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 4 => ℝ) 0).symm.trans (MeasurableEquiv.toLp 2 (Fin 4 → ℝ))
  have he : MeasurePreserving e := ((volume_preserving_piFinSuccAbove (fun _ : Fin 4 => ℝ) 0).symm _).trans ((EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 4)).symm _)
  have e1 : ∀ p : ℝ × E3, e p = WithLp.toLp 2 (Fin.cons p.1 p.2) := fun p => by
    show WithLp.toLp 2 (Fin.insertNth (α := fun _ => ℝ) 0 p.1 p.2) = _
    rw [Fin.insertNth_zero']
  have hs : e ⁻¹' {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1} = Ioo (0 : ℝ) 1 ×ˢ Icc (0 : E3) 1 := by
    ext p; rw [mem_preimage, e1]; rfl
  rw [← he.setIntegral_preimage_emb e.measurableEmbedding, hs, Measure.volume_eq_prod, setIntegral_prod]
  · simp only [e1]
  · rw [← hs, ← Measure.volume_eq_prod]
    exact (he.integrableOn_comp_preimage e.measurableEmbedding).2 hF

end QOU.TripleLinking
