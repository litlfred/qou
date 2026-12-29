import QOU.Transcendental.MathlibExt.StraightDegree.SumVolume
import QOU.Transcendental.MathlibExt.StraightDegree.SignedVolume

/-!
# Volume and the `ℓ¹` norm

Archimedean step: T3 Quot.volume_le

If all geodesic simplices have volume at most `v`, then `Vol(M) ≤ v ‖z‖₁` for each real cycle `z`
whose class at each point is that of a marking simplex.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  {p : C(Y, M)}
  (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν)

include h hν hf in
/-- **Volume and the `ℓ¹` norm.** If the geodesic simplices have volume at most `v`, a fundamental
cycle `z` has `Vol(M) ≤ v · ‖z‖₁`. -/
theorem Geom.Quot.volume_le [T2Space M] [CompactSpace M] {μ : Measure M} (hμ : Descends p ν μ)
    {v : ℝ} (hv : ∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v) (hv0 : 0 ≤ v)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : ∀ y, ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls) :
    μ univ ≤ ENNReal.ofReal (v * z.1.sum fun _ a => |a|) := by
  choose lft hl using fun σ : C(Δ (m + 1), M) => exists_lift h.cov h.surj σ
  obtain ⟨h1, h2⟩ := h.sum_svol_eq hν hf hμ z hz lft hl MeasurableSet.univ
  rw [preimage_univ] at h1
  rw [← ENNReal.ofReal_toReal h2, ← h1]
  refine ENNReal.ofReal_le_ofReal ?_
  rw [Finsupp.sum, Finsupp.sum, Finset.mul_sum]
  refine Finset.sum_le_sum fun σ _ => (le_abs_self _).trans ?_
  rw [abs_mul, mul_comm v]
  refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  rw [Geom.svol_univ, abs_mul, abs_of_nonneg ENNReal.toReal_nonneg]
  have h1 : (ν (g.hull (vts (lft σ)))).toReal ≤ v := ENNReal.toReal_le_of_le_ofReal hv0 (hv _)
  have h2 : ∀ s : SignType, |((s : ℤ) : ℝ)| ≤ 1 := fun s => by cases s <;> simp
  exact (mul_le_mul (h2 _) h1 ENNReal.toReal_nonneg zero_le_one).trans (one_mul v).le

end MathlibExt.StraightDegree
