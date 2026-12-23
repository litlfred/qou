import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# Complete reducibility for families of operators closed under adjoints

`exists_proj`: let `a_i` be operators on a finite-dimensional complex vector space `V`. Suppose that an injective map `L` from `V` to a Hermitian space carries `a_i` to
operators `a'_i`, and that every subspace stable under all `a'_i` is stable under their adjoints. Then every subspace of `V` stable under all `a_i` is the image of a
projection that commutes with them.

*Proof.* The orthogonal projection to `L(U)` commutes with all `a'_i`. ∎

Base field: `ℂ`, because the proof uses a positive Hermitian form.
-/

set_option autoImplicit false

open scoped InnerProductSpace

theorem exists_proj {V H I : Type*} [AddCommGroup V] [Module ℂ V] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
    {a : I → Module.End ℂ V} {a' : I → Module.End ℂ H} {L : V →ₗ[ℂ] H} (hL : Function.Injective L) (ha : ∀ i v, L (a i v) = a' i (L v))
    (hadj : ∀ P : Submodule ℂ H, (∀ i, ∀ v ∈ P, a' i v ∈ P) → ∀ i, ∀ v ∈ P, LinearMap.adjoint (a' i) v ∈ P)
    (U : Submodule ℂ V) (hU : ∀ i, ∀ v ∈ U, a i v ∈ U) :
    ∃ c : Module.End ℂ V, (∀ i, Commute c (a i)) ∧ (∀ v, c v ∈ U) ∧ ∀ v ∈ U, c v = v := by
  let P : Submodule ℂ H := U.map L
  have hP : ∀ i, ∀ v ∈ P, a' i v ∈ P := by
    rintro i _ ⟨v, hv, rfl⟩
    exact ⟨a i v, hU i v hv, ha i v⟩
  have hPo : ∀ i, ∀ v ∈ Pᗮ, a' i v ∈ Pᗮ := fun i v hv => (Submodule.mem_orthogonal _ _).2 fun u hu => by
    rw [← LinearMap.adjoint_inner_left]; exact (Submodule.mem_orthogonal _ _).1 hv _ (hadj P hP i u hu)
  let e : U ≃ₗ[ℂ] P := U.equivMapOfInjective L hL
  let p : H →ₗ[ℂ] P := (P.orthogonalProjection : H →L[ℂ] P).toLinearMap
  have hp : ∀ i v, p (a' i v) = ⟨a' i (p v), hP i _ (p v).2⟩ := fun i v => Subtype.ext (by
    refine Submodule.eq_orthogonalProjection_of_mem_of_inner_eq_zero (hP i _ (p v).2) fun w hw => ?_
    have h1 : v - p v ∈ Pᗮ := P.sub_starProjection_mem_orthogonal v
    have h2 := (Submodule.mem_orthogonal' _ _).1 (hPo i _ h1) w hw
    rwa [map_sub] at h2)
  have he : ∀ u : U, (e u : H) = L u := fun u => rfl
  have hc : ∀ v, L (e.symm (p (L v))).1 = (p (L v)).1 := fun v => by rw [← he, LinearEquiv.apply_symm_apply]
  refine ⟨U.subtype ∘ₗ e.symm.toLinearMap ∘ₗ p ∘ₗ L, fun i => LinearMap.ext fun v => hL ?_, fun v => (e.symm (p (L v))).2, fun v hv => hL ?_⟩
  · change L (e.symm (p (L (a i v)))).1 = L (a i (e.symm (p (L v))).1)
    rw [hc, ha, hp, ha, hc]
  · change L (e.symm (p (L v))).1 = L v
    rw [hc]
    exact Submodule.orthogonalProjection_eq_self_iff.2 ⟨v, hv, rfl⟩
