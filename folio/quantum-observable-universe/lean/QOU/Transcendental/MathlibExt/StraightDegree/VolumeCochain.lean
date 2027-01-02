import QOU.Transcendental.MathlibExt.StraightDegree.SymSignedVolume

/-!
# The volume cochain of a quotient

Archimedean step: T3 Quot.exists_cochain

For each set `A ⊆ M` there is a real cochain of `M` whose value on a simplex is the signed volume
over `A` of the straightening of any lift.

**Why.** Two lifts differ by a symmetry over `M`, and symmetries preserve the signed volume.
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
  {ν : Measure Y} {M : Type*} [TopologicalSpace M] {p : C(Y, M)}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The volume cochain of a quotient.** For every set `A ⊆ M` there is a real cochain whose value
on a simplex of `M` is the signed volume, over `A`, of the straightening of any lift. -/
theorem Geom.Quot.exists_cochain (h : g.Quot ν p) :
    ∃ I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ, ∀ A (τ : C(Δ d, Y)),
      I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ) := by
  choose lft hl using fun σ : C(Δ d, M) => exists_lift h.cov h.surj σ
  refine ⟨fun A => linearCombination ℝ fun σ => g.svol ν (p ⁻¹' A) (vts (lft σ)), fun A τ => ?_⟩
  rw [linearCombination_single, one_smul]
  have e : p.comp (lft (p.comp τ)) = p.comp τ := hl _
  obtain ⟨f, hf, hpf, hfy⟩ := h.deck _ _ (DFunLike.congr_fun e (vert d 0))
  have e2 : (f : C(Y, Y)).comp (lft (p.comp τ)) = τ :=
    lift_unique h.cov (t := vert d 0) (ContinuousMap.ext fun t => by
      simpa [hpf] using DFunLike.congr_fun e t) hfy
  rw [← hf.svol (B := p ⁻¹' A) (by ext z; simp [hpf])]
  congr 1
  conv_rhs => rw [← e2]
  rfl

end MathlibExt.StraightDegree
