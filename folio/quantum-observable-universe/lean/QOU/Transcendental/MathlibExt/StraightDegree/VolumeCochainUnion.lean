import QOU.Transcendental.MathlibExt.StraightDegree.IntegrableDegree

/-!
# The volume cochain is additive in the set

Archimedean step: T3 Quot.cochain_union

For disjoint `A` and `B`, with `B` measurable, the volume cochain over `A ∪ B` is the sum of those
over `A` and over `B`.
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
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  {p : C(Y, M)}
  (h : g.Quot ν p) (hf : g.FinHull ν)
  {I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ}
  (hI : ∀ A (τ : C(Δ d, Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
include h hf hI in
theorem Geom.Quot.cochain_union {A B : Set M} (hAB : Disjoint A B) (hB : MeasurableSet B)
    (y : SC (singular M) ℝ d) : I (A ∪ B) y = I A y + I B y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]; ring
  | single σ c =>
    obtain ⟨τ, rfl⟩ := exists_lift h.cov h.surj σ
    rw [← smul_single_one, map_smul, map_smul, map_smul]
    have e := fun A => hI A τ
    simp only [sg] at e
    rw [e, e, e, ← smul_add]
    congr 1
    simp only [Geom.svol, preimage_union]
    exact setIntegral_union (hAB.preimage p) (hB.preimage p.continuous.measurable)
      (g.integrable_dg hf _).integrableOn (g.integrable_dg hf _).integrableOn

end MathlibExt.StraightDegree
