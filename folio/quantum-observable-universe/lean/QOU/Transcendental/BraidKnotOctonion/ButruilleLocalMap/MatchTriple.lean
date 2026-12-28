import MathlibExt.ThreeSymmetricIdentification
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.AlgebraPair

/-!
# Isotropy of dimension three contains a simply transitive algebra

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_subalgebra_of_finrank_three`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames MathlibExt.ThreeSymmetric MathlibExt.LocalAction

/-- **Isotropy of dimension three contains a simply transitive algebra.** The algebra is
`𝔰𝔬(3) × 𝔰𝔬(3) × 𝔰𝔬(3)` with the diagonal as isotropy, and the first two factors are a
complement of the diagonal. -/
theorem exists_subalgebra_of_finrank_three {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {S : NKStructure M} {x : M} (hx : S.nablaJ x ≠ 0)
    {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt S x) (endoAt S x) Γ)
    {L : Type} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap S x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : finrank ℝ (LinearMap.ker (projTangent j)) = 3) :
    ∃ (L' : LieSubalgebra ℝ L) (j' : L' →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)), IsAlgebraMap S x Γ j' ∧
      Function.Injective j' ∧ (Function.Surjective fun a => (j' a).1) ∧
      finrank ℝ (LinearMap.ker (projTangent j')) ≤ 1 := by
  obtain ⟨ι, Λ, h⟩ := hj.exists_pair hx G inj sur
  obtain ⟨s, hs⟩ := exists_sq_eq_three
  letI : Invertible (3 : ℝ) := invertibleOfNonzero three_ne_zero
  letI : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  obtain ⟨φ, U, m, hm, h1, -, -⟩ := h.triple finrank_euclideanSpace_fin hs hd
  -- the isotropy is the diagonal
  have diag (a : L) : (j a).1 = 0 ↔ ∀ i, φ a i = φ a 0 := by
    rw [← mem_fixed_cyclic ℝ, ← proj_eq_zero_iff (cyclic_cube ℝ), h1]
    exact (U.map_eq_zero_iff).symm
  have ma (a b : L) : φ (a + b) = φ a + φ b := φ.toLinearEquiv.map_add a b
  have ms (a b : L) : φ (a - b) = φ a - φ b := φ.toLinearEquiv.map_sub a b
  have mc (c : ℝ) (a : L) : φ (c • a) = c • φ a := φ.toLinearEquiv.map_smul c a
  have m0 : φ 0 = 0 := φ.toLinearEquiv.map_zero
  let L' : LieSubalgebra ℝ L :=
    { carrier := {a | φ a 2 = 0}
      add_mem' := fun {a b} ha hb => by
        change φ (a + b) 2 = 0
        rw [ma, Triple.add_apply, show φ a 2 = 0 from ha, show φ b 2 = 0 from hb, add_zero]
      zero_mem' := by change φ 0 2 = 0; rw [m0]; rfl
      smul_mem' := fun c a ha => by
        change φ (c • a) 2 = 0
        rw [mc]
        change c • φ a 2 = 0
        rw [show φ a 2 = 0 from ha, smul_zero]
      lie_mem' := fun {a b} ha _ => by
        change φ ⁅a, b⁆ 2 = 0
        rw [LieEquiv.map_lie, Triple.lie_apply, show φ a 2 = 0 from ha, zero_lie] }
  refine ⟨L', j ∘ₗ (L'.incl : L' →ₗ[ℝ] L), ⟨fun a => hj.mem _, fun a b => hj.lie _ _⟩,
    inj.comp Subtype.val_injective,
    fun v => ?_, ?_⟩
  · obtain ⟨a, ha⟩ := sur v
    let d : L := φ.symm (fun _ => φ a 2 : Triple (So3 ℝ))
    have hd' : φ d = (fun _ => φ a 2 : Triple (So3 ℝ)) := φ.apply_symm_apply _
    refine ⟨⟨a - d, ?_⟩, ?_⟩
    · change φ (a - d) 2 = 0
      rw [ms, Triple.sub_apply, hd', sub_self]
    · change (j (a - d)).1 = v
      rw [map_sub, Prod.fst_sub, (diag d).mpr fun i => by rw [hd'], sub_zero]
      exact ha
  · have : LinearMap.ker (projTangent (j ∘ₗ (L'.incl : L' →ₗ[ℝ] L))) = ⊥ := by
      refine (Submodule.eq_bot_iff _).mpr fun a ha => Subtype.ext ?_
      have h2 := (diag a.1).mp ha
      have h3 : φ a.1 2 = 0 := a.2
      refine φ.injective (funext fun i => ?_)
      change φ a.1 i = φ (0 : L) i
      rw [h2 i, ← h2 2, h3, m0]
      rfl
    rw [this, finrank_bot]
    exact zero_le_one

end QOU.Eightfold.ButruilleNK
