import MathlibExt.RelativeMayerVietoris
import MathlibExt.AffineSimplicialEmbedding
import MathlibExt.ChainNaturality

/-!
# Small chains inside a sieve, and excision inside a union

`MathlibExt.RelativeChains.quasiIso_inclLe_top` compares the `S`-small chains with all chains when
every simplex satisfies the Lebesgue condition for `S`. Here only the simplices of a sieve `V ⊇ S`
are assumed to satisfy it, and the conclusion is that `C^S → C^V` is a quasi-isomorphism
(`quasiIso_inclLe`). For sieves `A`, `B` inside `V` such that every simplex of `V` is Lebesgue for
`A ∪ B`, the map `C^A / C^{A ∩ B} → C^V / C^B` is a quasi-isomorphism (`quasiIso_excision`). For a
space, `A`, `B`, `V` are the simplices in two open sets and in their union, which need not be the
whole space.

**Why.** The simplices of `V` form an affine simplicial set of their own (`sub`), with the chains
`C^V` as its full complex, and the Lebesgue condition for `S` is the same there.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LocalSmallChains

open CategoryTheory Finsupp MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains MathlibExt.TripleChains
  MathlibExt.AffineSimplicialEmbedding MathlibExt.ChainNaturality

universe u

variable {k : Type u} [CommRing k] {Y : AffineSimplicial.{u}}

/-- The simplices of a sieve, as an affine simplicial set. -/
def sub (V : Sieve Y) : AffineSimplicial.{u} where
  S n := {σ : Y.S n // V.P σ}
  act w σ := ⟨Y.act w σ.1, V.act_mem w σ.2⟩
  act_vert σ := Subtype.ext (Y.act_vert σ.1)
  act_act u v σ := Subtype.ext (Y.act_act u v σ.1)

/-- The inclusion of the simplices of a sieve. -/
def subHomY (V : Sieve Y) : Hom (sub V) Y := ⟨Subtype.val, fun _ _ => rfl⟩

/-- A sieve on `Y`, restricted to the simplices of `V`. -/
def pull (V S : Sieve Y) : Sieve (sub V) := ⟨fun σ => S.P σ.1, fun w _ h => S.act_mem w h⟩

variable {S V : Sieve Y}

theorem carries_pull : Carries (cmapOf (k := k) (subHomY V)) (onSetCpx k (pull V S))
    (onSetCpx k S) := fun _ _ hy =>
  supported_comap_lmapDomain k k _ _ (supported_mono (fun _ h => h) hy)

theorem subG_bijective (hS : ∀ {n} (σ : Y.S n), S.P σ → V.P σ) (n : ℕ) :
    Function.Bijective (subG (cmapOf (k := k) (subHomY V)) (carries_pull (S := S)) n) := by
  have hinj : Function.Injective ((subHomY V).f (n := n)) := Subtype.val_injective
  refine ⟨fun y z h => Subtype.ext (mapDomain_injective hinj (congrArg Subtype.val h)),
    fun y => ?_⟩
  have hy : ∀ σ ∈ (y : SC Y k n).support, S.P σ := fun σ hσ => (mem_supported k _).1 y.2 hσ
  refine ⟨⟨comapDomain _ (y : SC Y k n) hinj.injOn, (mem_supported k _).2 fun σ hσ =>
    hy σ.1 ?_⟩, Subtype.ext ?_⟩
  · rw [Finset.mem_coe, comapDomain_support] at hσ
    exact Finset.mem_preimage.1 hσ
  · exact mapDomain_comapDomain _ hinj _ fun σ hσ => ⟨⟨σ, hS σ (hy σ hσ)⟩, rfl⟩

variable (k) in
/-- Chains on a smaller sieve. -/
theorem leS (hS : ∀ {n} (σ : Y.S n), S.P σ → V.P σ) : Le (onSetCpx k S) (onSetCpx k V) :=
  onSet_mono hS

/-- **Small chains inside a sieve.** If `S ⊆ V` and every simplex of `V` is Lebesgue for `S`, then
`C^S → C^V` is a quasi-isomorphism. -/
theorem quasiIso_inclLe (hS : ∀ {n} (σ : Y.S n), S.P σ → V.P σ)
    (hL : ∀ {n : ℕ} (σ : Y.S n), V.P σ → ∃ r, Leb S σ r) :
    QuasiIso (inclLe (leS k hS)) := by
  have hL' : ∀ {n : ℕ} (σ : (sub V).S n), ∃ r, Leb (pull V S) σ r := fun σ =>
    (hL σ.1 σ.2).imp fun _ h => h
  let e := fullCpxIsoOnSet (subHomY V) V (fun _ => Subtype.val_injective)
    (fun σ => ⟨fun h => ⟨⟨σ, h⟩, rfl⟩, fun ⟨τ, h⟩ => h ▸ τ.2⟩) k
  let j := subHom (cmapOf (k := k) (subHomY V)) (carries_pull (S := S))
  have hj : ∀ n, IsIso (j.f n) := fun n => by
    exact (LinearEquiv.ofBijective _ (subG_bijective hS n)).toModuleIso.isIso_hom
  haveI : IsIso j := HomologicalComplex.Hom.isIso_of_components j
  have h : j ≫ inclLe (leS k hS) =
      (smallHomotopyEquiv (k := k) hL').hom ≫ e.hom := by
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)
  rw [← quasiIso_iff_comp_left j, h]
  haveI := (smallHomotopyEquiv (k := k) hL').quasiIso_hom
  exact quasiIso_comp (smallHomotopyEquiv (k := k) hL').hom e.hom

variable {A B : Sieve Y}

/-- **Excision inside a union.** If `A, B ⊆ V` and every simplex of `V` is Lebesgue for `A ∪ B`,
then `C^A / C^{A ∩ B} → C^V / C^B` is a quasi-isomorphism. -/
theorem quasiIso_excision (hA : ∀ {n} (σ : Y.S n), A.P σ → V.P σ)
    (hB : ∀ {n} (σ : Y.S n), B.P σ → V.P σ)
    (hL : ∀ {n : ℕ} (σ : Y.S n), V.P σ → ∃ r, Leb (B.sup A) σ r) :
    QuasiIso (relMap (le_inf_left (k := k) B A)
      (leS k hA)) := by
  have hsup : ∀ {n} (σ : Y.S n), (B.sup A).P σ → V.P σ := fun σ h => h.elim (hB σ) (hA σ)
  have h1 := relMap_quasiIso_of_bijective (le_inf_left (k := k) B A) (le_sup_right' B A)
    (excision_bijective B A)
  have h2 : QuasiIso (relMap (le_refl' (onSetCpx k B))
      (leS k hsup)) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃
      (relSCMap (le_sup_left' (k := k) B A) (leS k hB) (le_refl' _) (leS k hsup))
      (relSC_shortExact _) (relSC_shortExact _)
      (by
        show QuasiIso (inclLe _)
        rw [inclLe_refl]
        infer_instance)
      (quasiIso_inclLe hsup hL)
  have hcomp := relMap_comp (le_inf_left (k := k) B A) (le_sup_right' B A)
    (le_refl' (onSetCpx k B)) (leS k hsup)
  rw [show (relMap (le_inf_left (k := k) B A) (leS k hA)) = _ from
    hcomp.symm]
  infer_instance

end MathlibExt.LocalSmallChains

end
