import MathlibExt.TripleChains
import QOU.Transcendental.MathlibExt.SingularNaturality
import Mathlib.Topology.Homotopy.Contractible

/-!
# Pairs of subspaces

For `P ⊆ W ⊆ X`, the relative chains of the pair `(W, P)` are quasi-isomorphic to `C^W/C^P`
inside `X` (`quasiIso_sub_pair`). A contractible subspace `U ∋ x₀` has `C^U/C^{x₀}` acyclic
(`isZero_rel_contractible`): the pair `(U, x₀)` is homotopy equivalent to `(pt, pt)`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularPairs

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains

universe u

variable (k : Type u) [CommRing k] {X : Type u} [TopologicalSpace X]

/-- The inclusion of a subspace. -/
abbrev val (W : Set X) : C(W, X) := ⟨Subtype.val, continuous_subtype_val⟩

theorem carries_val_top (W : Set X) :
    Carries (sing k (val W)) (topCpx k (singular W)) (onSetCpx k (inS W)) := fun n y _ => by
  refine Finsupp.supported_comap_lmapDomain k k _ _ ?_
  exact (Finsupp.mem_supported k y).2 fun σ _ => ⟨(), by rintro _ ⟨t, rfl⟩; exact Subtype.prop _⟩

theorem subHom_val_top (W : Set X) :
    subHom (sing k (val W)) (carries_val_top k W) = (topIso k (singular W)).hom ≫ (subIso k W).hom :=
  by
  ext n : 1
  exact ModuleCat.hom_ext (LinearMap.ext fun y => Subtype.ext rfl)

/-- **Relative chains of a pair of subspaces.** For `P ⊆ W ⊆ X`, the chains of the pair
`(W, P)` are quasi-isomorphic to `C^W / C^P` inside `X`. -/
theorem quasiIso_sub_pair {P W : Set X} (hPW : P ⊆ W) :
    QuasiIso (relHom (sing k (val W)) (carries_inS k (val W) (A := {w : W | (w : X) ∈ P})
      (B := P) fun _ h => h) (carries_val_top k W)) := by
  refine relHom_quasiIso _ (onSet_le_top _) (show Le (onSetCpx k (inS P)) (onSetCpx k (inS W)) from
    onSet_mono fun _ ⟨_, h⟩ => ⟨(), h.trans hPW⟩) _ _ ?_ ?_
  · let g : C({w : W | (w : X) ∈ P}, P) := ⟨fun x => ⟨x.1.1, x.2⟩, by fun_prop⟩
    let gi : C(P, {w : W | (w : X) ∈ P}) := ⟨fun x => ⟨⟨x.1, hPW x.2⟩, x.2⟩, by fun_prop⟩
    let e : ContinuousMap.HomotopyEquiv {w : W | (w : X) ∈ P} P :=
      (Homeomorph.mk ⟨g, gi, fun _ => rfl, fun _ => rfl⟩ g.continuous gi.continuous).toHomotopyEquiv
    have h : subHom (sing k (val W)) (carries_inS k (val W) (A := {w : W | (w : X) ∈ P})
        (B := P) fun _ h => h) = (subIso k _).inv ≫ (sing k e.toFun).toHom ≫ (subIso k P).hom := by
      rw [Iso.eq_inv_comp]
      exact subIso_natural k (val W) (fun _ h => h) e.toFun fun _ => rfl
    rw [h]
    haveI := quasiIso_sing k e
    infer_instance
  · rw [subHom_val_top]
    infer_instance

/-- The relative chains of `(Y, Y)` vanish. -/
theorem isZero_rel_univ (Y : Type u) [TopologicalSpace Y] (i : ℕ) :
    IsZero ((relCpx (onSetCpx k (inS (univ : Set Y))) (topCpx k (singular Y))).homology i) := by
  refine ShortComplex.isZero_homology_of_isZero_X₂ _ ?_
  refine (ModuleCat.isZero_iff_subsingleton).2 ⟨fun a b => ?_⟩
  have h0 : ∀ y : (relCpx (onSetCpx k (inS (univ : Set Y))) (topCpx k (singular Y))).X i, y = 0 :=
    fun y => by
      induction y using Submodule.Quotient.induction_on with
      | H x =>
        refine (Submodule.Quotient.mk_eq_zero _).2 ?_
        exact (Finsupp.mem_supported k _).2 fun σ _ => ⟨(), subset_univ _⟩
  rw [h0 a, h0 b]

/-- **A contractible subspace is acyclic relative to a point.** If `U ⊆ X` is contractible and
`x₀ ∈ U`, then `C^U / C^{x₀}` has zero homology. -/
theorem isZero_rel_contractible {U : Set X} [ContractibleSpace U] {x₀ : X} (hx : x₀ ∈ U) (i : ℕ) :
    IsZero ((relCpx (onSetCpx k (inS {x₀})) (onSetCpx k (inS U))).homology i) := by
  haveI := quasiIso_sub_pair k (P := {x₀}) (W := U) (singleton_subset_iff.2 hx)
  let P' : Set U := {w : U | (w : X) ∈ ({x₀} : Set X)}
  refine IsZero.of_iso ?_ (isoOfQuasiIsoAt (relHom (sing k (val U))
    (carries_inS k (val U) (A := P') (B := {x₀}) fun _ h => h) (carries_val_top k U)) i).symm
  obtain ⟨e⟩ := ContractibleSpace.hequiv U PUnit.{u + 1}
  let g : C(P', (univ : Set PUnit.{u + 1})) := ⟨fun _ => ⟨PUnit.unit, trivial⟩, by fun_prop⟩
  let gi : C((univ : Set PUnit.{u + 1}), P') := ⟨fun _ => ⟨⟨x₀, hx⟩, rfl⟩, by fun_prop⟩
  let eA : ContinuousMap.HomotopyEquiv P' (univ : Set PUnit.{u + 1}) :=
    (Homeomorph.mk ⟨g, gi, fun x => Subtype.ext (Subtype.ext x.2.symm), fun _ => rfl⟩
      g.continuous gi.continuous).toHomotopyEquiv
  haveI := quasiIso_relHom k e eA (fun _ _ => trivial) fun _ => rfl
  exact IsZero.of_iso (isZero_rel_univ k PUnit.{u + 1} i) (isoOfQuasiIsoAt (relHom (sing k e.toFun)
    (carries_inS k e.toFun (A := P') (B := univ) fun _ _ => trivial) (carries_top k e.toFun)) i)

end MathlibExt.SingularPairs

end
