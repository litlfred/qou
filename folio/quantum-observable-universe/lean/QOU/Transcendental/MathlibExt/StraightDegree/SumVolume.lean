import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCount
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCochain

/-!
# The signed volumes sum to the volume

Archimedean step: T3 Quot.sum_svol_eq

If the class at each point of a real cycle `z = ∑ aσ σ` of a compact quotient `M` is that of a
marking simplex, then `∑ aσ vol(σ) = Vol(A)` for every measurable set `A`, where `vol(σ)` is the
signed volume over the preimage of `A` of the straightening of a lift of `σ`.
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
/-- **The signed volumes of a fundamental cycle sum to the volume.** -/
theorem Geom.Quot.sum_svol_eq [T2Space M] [CompactSpace M] {μ : Measure M} (hμ : Descends p ν μ)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : ∀ y, ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls)
    (lft : C(Δ (m + 1), M) → C(Δ (m + 1), Y)) (hl : ∀ σ, p.comp (lft σ) = σ) {A : Set M} (hA : MeasurableSet A) :
    (z.1.sum fun σ a => a * g.svol ν (p ⁻¹' A) (vts (lft σ))) = (μ A).toReal ∧ μ A ≠ ⊤ := by
  obtain ⟨I, hI⟩ := h.exists_cochain
  obtain ⟨h1, h2⟩ := h.count hν hf hI hμ z hz hA
  refine ⟨?_, h2⟩
  rw [← h1]
  conv_rhs => rw [← Finsupp.sum_single z.1, Finsupp.sum, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  symm
  have := hI A (lft σ)
  rw [show p.comp (lft σ) = σ from hl σ] at this
  rw [← smul_single_one, map_smul, smul_eq_mul]
  exact congrArg _ this

end MathlibExt.StraightDegree
