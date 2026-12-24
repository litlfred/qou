import MathlibExt.SubspaceExcision
import MathlibExt.CycleClass

/-!
# Local homology and open embeddings

Let `f : X → Y` be an open embedding into a T₁ space and `k` a commutative ring. Then
`H_i(X, X ∖ x; k) → H_i(Y, Y ∖ f x; k)` is an isomorphism (`isIso_pushHS`), and it sends the class of
a relative cycle to the class of its image (`pushHS_relCls`).

**Why.** `f` is a homeomorphism onto an open subset `W`, and `H_i(W, W ∖ y) → H_i(Y, Y ∖ y)` is an
isomorphism by excision.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.EmbeddingLocalHomology

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.SingularPairs MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.SubspaceExcision MathlibExt.CycleClass

variable (k : Type) [CommRing k] {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

section push

variable (f : C(X, Y)) {A : Set X} {B : Set Y} (h : MapsTo f A B)

/-- The map `H_i(X, A) → H_i(Y, B)` induced by a map of pairs. -/
def pushHS (i : ℕ) : relHS k X A i ⟶ relHS k Y B i :=
  HomologicalComplex.homologyMap (relHom (sing k f) (carries_inS k f h) (carries_top k f)) i

include h in
theorem push_mem_relCyc {n : ℕ} {c : SC (singular X) k (n + 1)}
    (hc : c ∈ relCyc (onSetCpx k (inS A)) n) :
    (sing k f).g (n + 1) c ∈ relCyc (onSetCpx k (inS B)) n := by
  show sbd n _ ∈ (onSetCpx k (inS B)).N n
  rw [(sing k f).comm]
  exact carries_inS k f h n hc

/-- On classes of relative cycles, the induced map pushes chains forward. -/
theorem pushHS_relCls {n : ℕ} (c : relCyc (onSetCpx k (inS A)) n) :
    pushHS k f h (n + 1) (relCls _ n c) =
      relCls _ n ⟨(sing k f).g (n + 1) c.1, push_mem_relCyc k f h c.2⟩ :=
  homologyMap_cls n _ _

end push

/-- The inclusion of an open subset is an isomorphism on local homology. -/
theorem quasiIso_val [T1Space Y] {W : Set Y} (hW : IsOpen W) {y : Y} (hy : y ∈ W) :
    QuasiIso (relHom (sing k (val W)) (carries_inS k (val W) (A := {w : W | (w : Y) ∈ W ∩ {y}ᶜ})
      (B := {y}ᶜ) fun _ h => h.2) (carries_top k (val W))) := by
  haveI := quasiIso_sub_pair k (P := W ∩ {y}ᶜ) (W := W) inter_subset_left
  haveI := quasiIso_open k hW (isClosed_singleton (x := y)) (singleton_subset_iff.2 hy)
  have hc : relHom (sing k (val W)) (carries_inS k (val W) (A := {w : W | (w : Y) ∈ W ∩ {y}ᶜ})
      (B := {y}ᶜ) fun _ h => h.2) (carries_top k (val W)) =
      relHom (sing k (val W)) (carries_inS k (val W) (A := {w : W | (w : Y) ∈ W ∩ {y}ᶜ})
        (B := W ∩ {y}ᶜ) fun _ h => h) (carries_val_top k W) ≫
      relMap (leIn k (inter_subset_right : W ∩ {y}ᶜ ⊆ {y}ᶜ)) (onSet_le_top (inS W)) := by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun z => ?_)
    induction z using Submodule.Quotient.induction_on with
    | H z => rfl
  rw [hc]
  exact quasiIso_comp _ _

/-- **Open embeddings are isomorphisms on local homology.** -/
theorem isIso_pushHS [T1Space Y] (f : C(X, Y)) (hf : Topology.IsOpenEmbedding f) (x : X)
    (h : MapsTo f {x}ᶜ {f x}ᶜ) (i : ℕ) : IsIso (pushHS k f h i) := by
  let W := range f
  let e : X ≃ₜ W := hf.isEmbedding.toHomeomorph
  have hy : f x ∈ W := mem_range_self x
  let P : Set W := {w | (w : Y) ∈ W ∩ {f x}ᶜ}
  have hAB : MapsTo e.toHomotopyEquiv.toFun {x}ᶜ P := fun a ha => ⟨mem_range_self a, h ha⟩
  let g : C(({x}ᶜ : Set X), P) := ⟨fun a => ⟨e a, hAB a.2⟩, by fun_prop⟩
  let gi : C(P, ({x}ᶜ : Set X)) := ⟨fun w => ⟨e.symm w, fun he => w.2.2 (by
    have h1 : e.symm w = x := he
    have h2 : (w : W) = e x := by rw [← h1, e.apply_symm_apply]
    exact congrArg Subtype.val h2)⟩, by fun_prop⟩
  let eA : ContinuousMap.HomotopyEquiv ({x}ᶜ : Set X) P :=
    (Homeomorph.mk ⟨g, gi, fun w => Subtype.ext (by simp [g, gi]),
      fun y => Subtype.ext (by simp [g, gi])⟩ g.continuous gi.continuous).toHomotopyEquiv
  haveI := quasiIso_relHom k e.toHomotopyEquiv eA hAB fun _ => rfl
  haveI := quasiIso_val k hf.isOpen_range hy
  have hc : relHom (sing k f) (carries_inS k f h) (carries_top k f) =
      relHom (sing k e.toHomotopyEquiv.toFun) (carries_inS k e.toHomotopyEquiv.toFun hAB)
        (carries_top k e.toHomotopyEquiv.toFun) ≫
      relHom (sing k (val W)) (carries_inS k (val W) (A := P) (B := {f x}ᶜ) fun _ h => h.2)
        (carries_top k (val W)) := by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun z => ?_)
    induction z using Submodule.Quotient.induction_on with
    | H z =>
      refine congrArg (Submodule.Quotient.mk) (Subtype.ext ?_)
      exact Finsupp.mapDomain_comp (v := z.1) (f := (MathlibExt.SingularSubspace.compHom (e.toHomotopyEquiv.toFun)).f (n := n))
        (g := (MathlibExt.SingularSubspace.compHom (val W)).f (n := n))
  haveI : QuasiIso (relHom (sing k f) (carries_inS k f h) (carries_top k f)) := by
    rw [hc]; exact quasiIso_comp _ _
  exact inferInstanceAs (IsIso (HomologicalComplex.homologyMap _ i))

end MathlibExt.EmbeddingLocalHomology
