/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.Contraction

/-!
# First cohomology of a split extension with contractible kernel

`1 → 𝓛 → 𝓔 → 𝒢 → 1` is an extension of presheaves of groups on a topological space with a
section `s : 𝒢 → 𝓔` that is a homomorphism (`SplitExtension`). No group is assumed commutative
and the kernel is not assumed central.

* `SplitExtension.exists_lift`: every 1-cocycle of `𝒢` lifts to a 1-cocycle of `𝓔`, so there is no
  obstruction class.
* `SplitExtension.rel_section`: if the Čech complex of `𝓛` has a contraction that commutes with
  conjugation by `𝓔` (`Equivariant`), then every 1-cocycle `γ` of `𝓔` is gauge equivalent to
  `s(p(γ))`.
* `SplitExtension.rel_iff`: in that case two 1-cocycles of `𝓔` are gauge equivalent exactly when
  their images in `𝒢` are.
* `SplitExtension.map_bijective`: if this holds on every admissible cover, then
  `Ȟ¹(X, 𝓔) → Ȟ¹(X, 𝒢)` is a bijection.

Proof of the second item. Put `m = s(p(γ))` and `n = γ m⁻¹`, with values in the kernel. The cocycle
rule for `γ` reads `nᵢₖ = nᵢⱼ · mᵢⱼ nⱼₖ mᵢⱼ⁻¹`. Contracting the index `k` gives `hᵢ = Pₖ(nᵢₖ)` with
`hᵢ = nᵢⱼ · mᵢⱼ hⱼ mᵢⱼ⁻¹`, that is `hᵢ mᵢⱼ = γᵢⱼ hⱼ`.

No `sorry`, no axiom, no empirical input.

-- Ref: [frenkel1957] non-abelian H¹ (bean qou-plof)
-/

set_option autoImplicit false

universe w u

open CategoryTheory Opposite TopologicalSpace CategoryTheory.PresheafOfGroups

namespace CentralExtension.Cech

open CechGerbe

variable {X : Type u} [TopologicalSpace X] {I : Type w} {U : I → Opens X}

/-- An extension of presheaves of groups with a section that is a homomorphism. -/
structure SplitExtension (𝓛 𝓔 𝒢 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}) where
  /-- The inclusion of the kernel. -/
  ι : 𝓛 ⟶ 𝓔
  /-- The projection. -/
  p : 𝓔 ⟶ 𝒢
  /-- The section. -/
  s : 𝒢 ⟶ 𝓔
  p_s (T : (Opens X)ᵒᵖ) (g : 𝒢.obj T) : p.app T (s.app T g) = g
  injective (T : (Opens X)ᵒᵖ) : Function.Injective (ι.app T)
  exact (T : (Opens X)ᵒᵖ) (e : 𝓔.obj T) : p.app T e = 1 ↔ ∃ v, ι.app T v = e

namespace SplitExtension

variable {𝓛 𝓔 𝒢 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}} (S : SplitExtension 𝓛 𝓔 𝒢)

theorem map_p_s (γ : OneCocycle 𝒢 U) : mapOneCocycle S.p (mapOneCocycle S.s γ) = γ := by
  refine oneCocycle_ext' (OneCochain.ext ?_)
  funext i j T a b
  exact S.p_s _ _

/-- **There is no obstruction**: every 1-cocycle of the quotient lifts to a 1-cocycle. -/
theorem exists_lift (γ : OneCocycle 𝒢 U) : ∃ γ' : OneCocycle 𝓔 U, mapOneCocycle S.p γ' = γ :=
  ⟨mapOneCocycle S.s γ, S.map_p_s γ⟩

/-- A contraction of the kernel that commutes with conjugation by sections of `𝓔`. -/
def Equivariant (K : Contraction 𝓛 U) : Prop :=
  ∀ (T : Opens X) (e : 𝓔.obj (op T)) (f f' : ∀ i, 𝓛.obj (op (T ⊓ U i))),
    (∀ i, S.ι.app _ (f' i) = 𝓔.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op e * S.ι.app _ (f i) *
      (𝓔.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op e)⁻¹) →
    S.ι.app _ (K.P T f') = e * S.ι.app _ (K.P T f) * e⁻¹

variable {S}

/-- **Every 1-cocycle of the middle term comes from the section**, up to a change of gauge. -/
theorem rel_section {K : Contraction 𝓛 U} (hK : S.Equivariant K) (γ : OneCocycle 𝓔 U) :
    OneCocycleRel (mapOneCocycle S.s (mapOneCocycle S.p γ)) γ := by
  let m := mapOneCocycle S.s (mapOneCocycle S.p γ)
  have hker : ∀ (i j : I) (T : Opens X) (a : T ⟶ U i) (b : T ⟶ U j),
      ∃ v, S.ι.app (op T) v = γ.ev i j a b * (m.ev i j a b)⁻¹ := fun i j T a b => by
    refine (S.exact _ _).1 ?_
    rw [map_mul, map_inv]
    change _ * (S.p.app _ (S.s.app _ (S.p.app _ (γ.ev i j a b))))⁻¹ = 1
    rw [S.p_s, mul_inv_cancel]
  choose n hn using hker
  have n_map : ∀ (i j : I) {T T' : Opens X} (φ : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j),
      𝓛.map φ.op (n i j T' a b) = n i j T (φ ≫ a) (φ ≫ b) := fun i j T T' φ a b => by
    apply S.injective
    rw [NatTrans.naturality_apply, hn, hn, map_mul, map_inv, γ.ev_precomp, m.ev_precomp]
  refine ⟨fun i => S.ι.app _ (K.P (U i) fun k => n i k _ (homOfLE inf_le_left) (homOfLE inf_le_right)),
    fun i j T a b => ?_⟩
  have hres : ∀ (l : I) (c : T ⟶ U l), 𝓔.map c.op (S.ι.app _ (K.P (U l) fun k =>
      n l k _ (homOfLE inf_le_left) (homOfLE inf_le_right))) =
        S.ι.app _ (K.P T fun k => n l k (T ⊓ U k) (homOfLE (inf_le_left.trans (leOfHom c)))
          (homOfLE inf_le_right)) := fun l c => by
    rw [← NatTrans.naturality_apply, K.naturality]
    exact congrArg (fun f => S.ι.app _ (K.P T f)) (funext fun k => n_map l k _ _ _)
  rw [hres i a, hres j b]
  change _ = _ * m.ev i j a b * _
  -- conjugate the family with first index `j` by `m i j`
  let f' : ∀ k, 𝓛.obj (op (T ⊓ U k)) := fun k =>
    (𝓛.map (homOfLE (inf_le_left : T ⊓ U k ≤ T)).op (n i j T a b))⁻¹ *
      n i k (T ⊓ U k) (homOfLE (inf_le_left.trans (leOfHom a))) (homOfLE inf_le_right)
  have hf' := hK T (m.ev i j a b) (fun k => n j k (T ⊓ U k)
    (homOfLE (inf_le_left.trans (leOfHom b))) (homOfLE inf_le_right)) f' fun k => by
      have hγ := γ.ev_trans i j k (homOfLE (inf_le_left.trans (leOfHom a) : T ⊓ U k ≤ U i))
        (homOfLE (inf_le_left.trans (leOfHom b))) (homOfLE inf_le_right)
      have hm := m.ev_trans i j k (homOfLE (inf_le_left.trans (leOfHom a) : T ⊓ U k ≤ U i))
        (homOfLE (inf_le_left.trans (leOfHom b))) (homOfLE inf_le_right)
      rw [map_mul, map_inv, n_map, hn, hn, hn, m.ev_precomp]
      change (γ.ev i j (homOfLE _) (homOfLE _) * (m.ev i j (homOfLE _) (homOfLE _))⁻¹)⁻¹ * _ =
        m.ev i j (homOfLE _) (homOfLE _) * _ * (m.ev i j (homOfLE _) (homOfLE _))⁻¹
      rw [← hγ, ← hm]
      group
  have hsplit : K.P T (fun k => n i k (T ⊓ U k) (homOfLE (inf_le_left.trans (leOfHom a)))
      (homOfLE inf_le_right)) = n i j T a b * K.P T f' := by
    conv_rhs => rw [← K.restrict T (n i j T a b)]
    rw [← K.map_mul]
    exact congrArg _ (funext fun k => (mul_inv_cancel_left _ _).symm)
  rw [hsplit, map_mul, hf', hn]
  group

/-- Gauge equivalence in the middle term is gauge equivalence in the quotient. -/
theorem rel_iff {K : Contraction 𝓛 U} (hK : S.Equivariant K) (γ γ' : OneCocycle 𝓔 U) :
    OneCocycleRel γ γ' ↔ OneCocycleRel (mapOneCocycle S.p γ) (mapOneCocycle S.p γ') :=
  ⟨oneCocycleRel_map S.p, fun h => oneCocycleRel_trans (oneCocycleRel_symm (rel_section hK γ))
    (oneCocycleRel_trans (oneCocycleRel_map S.s h) (rel_section hK γ'))⟩

/-- **`Ȟ¹` of a split extension with contractible kernel is `Ȟ¹` of the quotient.** -/
theorem map_bijective {Y : Opens X} {Cov : Cover.{w} Y → Prop}
    (hK : ∀ 𝒰 : Cover.{w} Y, Cov 𝒰 → ∃ K : Contraction 𝓛 𝒰.obj, S.Equivariant K) :
    Function.Bijective (CechH1.map (Cov := Cov) S.p) := by
  refine Function.bijective_iff_has_inverse.2 ⟨CechH1.map S.s, ?_, ?_⟩
  · rintro ⟨x⟩
    obtain ⟨K, h⟩ := hK x.cov x.adm
    exact Quot.sound (.coh x.cov x.adm _ _ (rel_section h x.c))
  · rintro ⟨x⟩
    exact congrArg (cechH1Class x.cov x.adm) (S.map_p_s x.c)

end SplitExtension

end CentralExtension.Cech
