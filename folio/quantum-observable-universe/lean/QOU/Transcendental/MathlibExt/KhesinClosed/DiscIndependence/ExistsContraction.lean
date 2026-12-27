import QOU.Transcendental.MathlibExt.KhesinClosed.DiscIndependence.CellEq

/-!
# The number of crossings does not depend on the disc: `exists_contraction`

One step towards `linking`; see `DiscIndependence.lean`.

Archimedean step: T2 exists_contraction
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

/-- Every piece of the curve is regular in every chart that contains it. -/
def PReg {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (I : ModelWithCorners ℝ
    KhesinCorrected.E3 H) (b : ℝ → M) : Prop :=
  ∀ u v : ℝ, 0 ≤ u → u < v → v ≤ 1 → MReg I 1 (piece b u v)

/-- A closed curve in a simply connected space contracts. -/
lemma exists_contraction {M : Type*} [TopologicalSpace M] [SimplyConnectedSpace M] {b : ℝ → M}
    (hb : ContinuousOn b (Icc 0 1)) (hbc : b 1 = b 0) :
    ∃ Φ : ℝ × ℝ → M, Continuous Φ ∧ (∀ t ∈ Icc (0 : ℝ) 1, Φ (0, t) = b t) ∧
      (∀ τ, Φ (τ, 1) = Φ (τ, 0)) ∧ ∀ t, Φ (1, t) = b 0 := by
  let p : Path (b 0) (b 0) :=
    { toFun := fun t => b t
      continuous_toFun := hb.restrict
      source' := by simp
      target' := by simp [hbc] }
  obtain ⟨F⟩ := SimplyConnectedSpace.paths_homotopic p (Path.refl (b 0))
  let π : ℝ → unitInterval := projIcc 0 1 zero_le_one
  have hπ : Continuous π := continuous_projIcc
  have h0 : π 0 = 0 := projIcc_left _
  have h1 : π 1 = 1 := projIcc_right _
  refine ⟨fun q => F (π q.1, π q.2), by fun_prop, fun t ht => ?_, fun τ => ?_, fun t => ?_⟩
  · change F (π 0, π t) = b t
    rw [h0, F.apply_zero]
    have : π t = ⟨t, ht⟩ := projIcc_of_mem _ ht
    rw [this]; rfl
  · change F (π τ, π 1) = F (π τ, π 0)
    rw [h0, h1, F.target, F.source]
  · change F (π 1, π t) = b 0
    rw [h1, F.apply_one]; rfl

end MathlibExt.KhesinClosed
