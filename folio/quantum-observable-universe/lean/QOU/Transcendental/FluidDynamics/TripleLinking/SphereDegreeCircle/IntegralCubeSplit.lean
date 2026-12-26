import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `integral_cube_split`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `integral_cube_split`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Fubini on the cube, with the coordinate `i` split off. -/
lemma integral_cube_split {h : E3 → ℝ} (hh : Continuous h) (i : Fin 3) :
    ∫ x in Icc (0 : E3) 1, h x = ∫ s in Icc (0 : ℝ) 1, ∫ y in Icc (0 : Fin 2 → ℝ) 1, h (i.insertNth s y) := by
  let e := (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm
  have he : MeasurePreserving e := (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm
  have hs : e ⁻¹' Icc (0 : E3) 1 = Icc (0 : ℝ) 1 ×ˢ Icc (0 : Fin 2 → ℝ) 1 := by
    ext ⟨s, y⟩
    show i.insertNth s y ∈ Icc (0 : E3) 1 ↔ _
    rw [Fin.insertNth_mem_Icc]; rfl
  have hc : Continuous fun q : ℝ × (Fin 2 → ℝ) => h (i.insertNth q.1 q.2) := hh.comp (Continuous.finInsertNth i continuous_fst continuous_snd)
  rw [← he.setIntegral_preimage_emb e.measurableEmbedding, hs, Measure.volume_eq_prod, setIntegral_prod]
  · rfl
  · exact hc.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)

end QOU.TripleLinking
