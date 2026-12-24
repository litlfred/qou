import QOU.Transcendental.MathlibExt.StraightDegree.IntegrableDegree
import MathlibExt.StraightDegree.DegreeGerm

/-!
# The signed volume is a cocycle

Archimedean step: T3 sum_svol

The alternating sum of the signed volumes of the faces of a tuple of `d + 2` points is zero, over
any set `B`.

**Why.** Integrate the cocycle identity of the degree, which holds off finitely many null
hyperplanes.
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

theorem Geom.sum_svol (hν : g.NullPlanes ν) (hf : g.FinHull ν) (B : Set Y) (u : Fin (d + 2) → Y) :
    ∑ j : Fin (d + 2), (-1 : ℝ) ^ (j : ℕ) * g.svol ν B (u ∘ j.succAbove) = 0 := by
  simp only [Geom.svol, ← integral_const_mul]
  rw [← integral_finset_sum _ fun j _ => ((g.integrable_dg hf _).restrict).const_mul _]
  refine integral_eq_zero_of_ae (ae_restrict_of_ae ?_)
  have hl : g.Generic (ae ν) := fun ψ hψ => ae_iff.2 (by simpa using hν ψ hψ)
  filter_upwards [hl.sum_dg u] with y hy
  show ∑ j : Fin (d + 2), (-1 : ℝ) ^ (j : ℕ) * (g.dg (u ∘ j.succAbove) y : ℝ) = 0
  exact_mod_cast hy

end MathlibExt.StraightDegree
