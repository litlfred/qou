import MathlibExt.ManifoldLocalHomology

/-!
# When the restriction to a point is an isomorphism

Let `B` be a closed subset of a T₁ space `X`, inside an open set `U`, and `x ∈ B`. If the inclusion
`U ∖ B → U ∖ {x}` is a homotopy equivalence, then the restriction
`H_i(X, X ∖ B) → H_i(X, X ∖ x)` is an isomorphism in every degree, for any commutative ring of
coefficients (`isIso_restrictHS`).

**Why.** By excision both groups are computed inside `U`, and there the five lemma applies to the
pairs `(U, U ∖ B) → (U, U ∖ x)`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SubspaceExcision

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology

variable (k : Type) [CommRing k] {X : Type} [TopologicalSpace X]

/-- Chains in a smaller subset. -/
theorem leIn {A B : Set X} (h : A ⊆ B) : Le (onSetCpx k (inS A)) (onSetCpx k (inS B)) :=
  onSet_mono fun _ ⟨_, hσ⟩ => ⟨(), hσ.trans h⟩

/-- An inclusion of subspaces that is a homotopy equivalence induces a quasi-isomorphism of the
chains inside `X`. -/
theorem quasiIso_inclLe_of_equiv {A B : Set X} (h : A ⊆ B) (e : ContinuousMap.HomotopyEquiv A B)
    (he : ∀ x, (e.toFun x : X) = x) : QuasiIso (inclLe (leIn k h)) := by
  have hs : inclLe (leIn k h) = (subIso k A).inv ≫ (sing k e.toFun).toHom ≫ (subIso k B).hom := by
    rw [Iso.eq_inv_comp, ← subIso_natural k (ContinuousMap.id X) (fun _ hx => h hx) e.toFun he]
    congr 1
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun y => Subtype.ext Finsupp.mapDomain_id.symm)
  rw [hs]
  haveI := quasiIso_sing k e
  infer_instance

/-- Excision to an open set `U` containing the closed set `B`:
`C^U / C^{U ∖ B} → C(X) / C^{X ∖ B}` is a quasi-isomorphism. -/
theorem quasiIso_open {U B : Set X} (hU : IsOpen U) (hB : IsClosed B) (hBU : B ⊆ U) :
    QuasiIso (relMap (leIn k (inter_subset_right : U ∩ Bᶜ ⊆ Bᶜ)) (onSet_le_top (inS U))) := by
  have h₁ := MathlibExt.SingularExcision.excision k (A := Bᶜ) (Z := Uᶜ) (by
    rw [hU.isClosed_compl.closure_eq, hB.isOpen_compl.interior_eq]
    exact compl_subset_compl.2 hBU)
  have hP : ∀ n, (onSetCpx k (inS (U ∩ Bᶜ))).N n = (onSetCpx k ((inS Bᶜ).inf (inS Uᶜᶜ))).N n :=
    fun n => (two_sets_eq k (fun σ => by rw [compl_compl, subset_inter_iff, and_comm]) n).symm
  have hQ : ∀ n, (onSetCpx k (inS U)).N n = (onSetCpx k (inS Uᶜᶜ)).N n :=
    one_set_eq k (compl_compl U).symm
  have h₂ := relMap_quasiIso_of_eq₂ k hP hQ
  have h := relMap_comp (fun n => (hP n).le) (fun n => (hQ n).le)
    (le_inf_left (k := k) (inS Bᶜ) (inS Uᶜᶜ)) (onSet_le_top (inS Uᶜᶜ))
  rw [show relMap (leIn k (inter_subset_right : U ∩ Bᶜ ⊆ Bᶜ)) (onSet_le_top (inS U)) = _ from
    h.symm]
  exact quasiIso_comp (hφ := h₂) (hφ' := h₁) _ _

/-- **Restriction to a point is an isomorphism** when `U ∖ B → U ∖ {x}` is a homotopy
equivalence. -/
theorem isIso_restrictHS [T1Space X] {U B : Set X} (hU : IsOpen U) (hB : IsClosed B) (hBU : B ⊆ U)
    {x : X} (hx : {x} ⊆ B) (e : ContinuousMap.HomotopyEquiv ↥(U ∩ Bᶜ) ↥(U ∩ {x}ᶜ))
    (he : ∀ y, (e.toFun y : X) = y) (i : ℕ) : IsIso (restrictHS k hx i) := by
  have hsub : U ∩ Bᶜ ⊆ U ∩ {x}ᶜ := inter_subset_inter_right _ (compl_subset_compl.2 hx)
  haveI := quasiIso_open k hU hB hBU
  haveI := quasiIso_open k hU isClosed_singleton (hx.trans hBU)
  haveI : QuasiIso (relMap (leIn k hsub) (le_refl' (onSetCpx k (inS U)))) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃
      (relSCMap (leIn k inter_subset_left) (leIn k inter_subset_left) (leIn k hsub) (le_refl' _))
      (relSC_shortExact _) (relSC_shortExact _) (quasiIso_inclLe_of_equiv k hsub e he)
      (by
        show QuasiIso (inclLe _)
        rw [inclLe_refl]
        infer_instance)
  have hsq : relMap (leIn k (inter_subset_right : U ∩ Bᶜ ⊆ Bᶜ)) (onSet_le_top (inS U)) ≫
      relMap (le_compl k hx) (le_refl' (topCpx k (singular X))) =
      relMap (leIn k hsub) (le_refl' (onSetCpx k (inS U))) ≫
        relMap (leIn k (inter_subset_right : U ∩ {x}ᶜ ⊆ {x}ᶜ)) (onSet_le_top (inS U)) := by
    rw [relMap_comp, relMap_comp]
  haveI : QuasiIso (relMap (le_compl k hx) (le_refl' (topCpx k (singular X)))) := by
    rw [← quasiIso_iff_comp_left
      (relMap (leIn k (inter_subset_right : U ∩ Bᶜ ⊆ Bᶜ)) (onSet_le_top (inS U))), hsq]
    exact quasiIso_comp _ _
  exact inferInstanceAs (IsIso (HomologicalComplex.homologyMap _ i))

end MathlibExt.SubspaceExcision

end
