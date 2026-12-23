import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# Symmetries preserve the signed volume

Archimedean step: T3 Sym.svol

A symmetry `f` with `f⁻¹ B = B` preserves the signed volume over `B`: substitute `f` in the
integral.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} [MeasurableSpace Y] [BorelSpace Y]
  {ν : Measure Y}

/-- A symmetry preserves the signed volume over an invariant set. -/
theorem Geom.Sym.svol {f : Y ≃ₜ Y} (hf : g.Sym ν f) {B : Set Y} (hB : f ⁻¹' B = B)
    (v : Fin (d + 1) → Y) : g.svol ν B (f ∘ v) = g.svol ν B v := by
  rw [Geom.svol, ← hf.1.setIntegral_preimage_emb f.measurableEmbedding, hB]
  exact integral_congr_ae (Eventually.of_forall fun y => congrArg _ (hf.2 v y))

end MathlibExt.StraightDegree
