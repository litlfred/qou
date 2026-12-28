import QOU.Transcendental.HyperbolicVolume.Angled.Metric.LiftIdealTet
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.TetFacesVolume

/-!
# A complete structure of finitely many ideal tetrahedra has finite volume

The simplices lift to ideal tetrahedra in `ℍ³`. There are finitely many, each is a closed set of finite volume, and together
they cover the glued space.

Archimedean step: T3 finiteVolume_of_completeAtlas
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open Set QOU.Core.SimplexGluing QOU.FluidDynamics Topology

/-- **A hyperbolic structure `A` is complete with finite volume**: it is complete, as in `IsCompleteAtlas`, and a set of finite
volume in `ℍ³` covers the space under the covering that belongs to `A`. -/
def IsCompleteAtlasOfFiniteVolume {X : Type*} [TopologicalSpace X] (A : Set (OpenPartialHomeomorph X H3)) : Prop :=
  ∃ q : H3 → X, IsHyperbolicCover q ∧ (∀ e ∈ A, ∀ y, q y ∈ e.source →
    ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ z in 𝓝 y, e (q z) = g z) ∧
      ∃ F : Set H3, MeasurableSet F ∧ q '' F = univ ∧ H3.vol F < ⊤

/-- **A complete structure of finitely many ideal tetrahedra has finite volume.** -/
theorem finiteVolume_of_completeAtlas {T : Type*} [Finite T] {S : Glue T (Fin 4)} {a : T → Fin 3 → ℝ} (ha : ∀ i j, 0 < a i j)
    (hsum : ∀ i, a i 0 + a i 1 + a i 2 = Real.pi)
    {A : Set (OpenPartialHomeomorph (Glue.Space S ℝ 2) H3)}
    (hcover : ∀ x, ∃ e ∈ A, x ∈ e.source) {φ : T → Point (Fin 4) ℝ 2 → H3}
    (hφ : ∀ i, IsIdealTet (a i) (φ i))
    (hφA : ∀ e ∈ A, ∀ i x, Glue.pt S i x ∈ e.source →
      ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt S i y) = g (φ i y))
    (hA : IsCompleteAtlas A) : IsCompleteAtlasOfFiniteVolume A := by
  obtain ⟨q, hq, hqA⟩ := hA
  obtain ⟨ψ, hψ, hqψ⟩ := exists_lift_isIdealTet hcover hφ hφA hq hqA
  have h := fun i => vol_range_of_isIdealTet (ha i) (hsum i) (hψ i)
  haveI := Fintype.ofFinite T
  refine ⟨q, hq, hqA, ⋃ i, range (ψ i), (isClosed_iUnion_of_finite fun i => (h i).1).measurableSet, ?_, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    induction x using Quot.inductionOn with
    | h x =>
      obtain ⟨i, x⟩ := x
      exact ⟨ψ i x, mem_iUnion.2 ⟨i, x, rfl⟩, hqψ i x⟩
  · refine (MeasureTheory.measure_iUnion_fintype_le _ _).trans_lt ?_
    exact ENNReal.sum_lt_top.2 fun i _ => (h i).2.trans_lt ENNReal.ofReal_lt_top

end QOU.HyperbolicVolume.Angled
