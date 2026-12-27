/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCover
import QOU.Core.Cech.CoefficientChange

/-!
# A contraction of the Čech complex kills `H¹` and `H²`

A sheaf is *fine* when sections over the pieces `T ∩ Uᵢ` can be glued into a section over `T`
by a weighted sum. `Contraction 𝒜 U` records just what the Čech argument uses: a homomorphism
`P : ∏ᵢ 𝒜(T ∩ Uᵢ) → 𝒜(T)`, compatible with restriction in `T`, that sends the restrictions of
one section `a` back to `a`. For continuous real functions, `P` is the sum weighted by a
partition of unity.

Given `P`, the usual homotopy formulas split every cocycle:

* `Contraction.exists_split_one`: `γⱼₖ = hⱼ⁻¹ hₖ` with `hⱼ = P (i ↦ γᵢⱼ)`;
* `Contraction.split_two`: `cⱼₖₗ = bⱼₖ bₖₗ bⱼₗ⁻¹` with `bⱼₖ = P (i ↦ cᵢⱼₖ)`.

So for a central extension `𝒜 → 𝓔 → 𝒢` with `𝓔` contractible, every 2-cocycle of `𝒜` is the
obstruction of some 1-cocycle of `𝒢` (`exists_obstruction_eq`).

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2010] acyclic coverings, §5 (beans qou-tx5g, qou-dm62)
-/

set_option autoImplicit false

universe w u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

variable {X : Type u} [TopologicalSpace X] {I : Type w}

/-- Gluing of sections over `T ∩ Uᵢ`, natural in `T`, that inverts restriction. -/
structure Contraction (𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}) (U : I → Opens X) where
  /-- The gluing map. -/
  P (T : Opens X) : (∀ i, 𝒜.obj (op (T ⊓ U i))) → 𝒜.obj (op T)
  map_mul (T : Opens X) (f g : ∀ i, 𝒜.obj (op (T ⊓ U i))) :
    P T (fun i => f i * g i) = P T f * P T g
  naturality {T T' : Opens X} (φ : T ⟶ T') (f : ∀ i, 𝒜.obj (op (T' ⊓ U i))) :
    𝒜.map φ.op (P T' f) =
      P T fun i => 𝒜.map (homOfLE (inf_le_inf_right (U i) (leOfHom φ))).op (f i)
  restrict (T : Opens X) (a : 𝒜.obj (op T)) :
    P T (fun i => 𝒜.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op a) = a

namespace Contraction

variable {𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}} {U : I → Opens X} (K : Contraction 𝒜 U)

theorem map_one (T : Opens X) : K.P T (fun _ => 1) = 1 := by
  have h := K.map_mul T (fun _ => 1) (fun _ => 1)
  simp only [mul_one] at h
  exact (mul_eq_left.1 h.symm)

theorem map_inv (T : Opens X) (f : ∀ i, 𝒜.obj (op (T ⊓ U i))) :
    K.P T (fun i => (f i)⁻¹) = (K.P T f)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, ← K.map_mul]
  simp only [inv_mul_cancel]
  exact K.map_one T

/-- The section `P (i ↦ γᵢⱼ)` over `Uⱼ`. -/
def zeroCochain (γ : PresheafOfGroups.OneCocycle 𝒜 U) (j : I) : 𝒜.obj (op (U j)) :=
  K.P (U j) fun i => γ.ev i j (homOfLE inf_le_right) (homOfLE inf_le_left)

theorem map_zeroCochain (γ : PresheafOfGroups.OneCocycle 𝒜 U) (j : I) {T : Opens X}
    (b : T ⟶ U j) : 𝒜.map b.op (K.zeroCochain γ j) =
      K.P T fun i => γ.ev i j (homOfLE inf_le_right) (homOfLE (inf_le_left.trans (leOfHom b))) := by
  rw [zeroCochain, K.naturality]
  exact congrArg _ (funext fun i => γ.ev_precomp i j _ _ _)

include K in
/-- **Every 1-cocycle splits**, `γⱼₖ = hⱼ⁻¹ hₖ`. -/
theorem exists_split_one (γ : PresheafOfGroups.OneCocycle 𝒜 U) :
    ∃ h : ∀ j, 𝒜.obj (op (U j)), ∀ (j k : I) ⦃T : Opens X⦄ (b : T ⟶ U j) (d : T ⟶ U k),
      γ.ev j k b d = (𝒜.map b.op (h j))⁻¹ * 𝒜.map d.op (h k) := by
  refine ⟨K.zeroCochain γ, fun j k T b d => ?_⟩
  rw [K.map_zeroCochain γ j b, K.map_zeroCochain γ k d, ← K.map_inv, ← K.map_mul]
  conv_lhs => rw [← K.restrict T (γ.ev j k b d)]
  refine congrArg _ (funext fun i => ?_)
  rw [γ.ev_precomp, eq_inv_mul_iff_mul_eq]
  exact γ.ev_trans i j k _ _ _

include K in
/-- Over a contractible Čech complex every 1-cocycle is gauge equivalent to the trivial one. -/
theorem oneCocycleRel_one (γ : PresheafOfGroups.OneCocycle 𝒜 U) : OneCocycleRel 1 γ := by
  obtain ⟨h, hh⟩ := K.exists_split_one γ
  refine ⟨fun i => (h i)⁻¹, fun i j T a b => ?_⟩
  rw [hh, _root_.map_inv, _root_.map_inv, inv_inv]
  exact congrArg (· * _) (mul_one _).symm

/-- The 1-cochain `P (i ↦ cᵢⱼₖ)`. -/
def oneCochain (c : TwoCocycle U 𝒜) : PresheafOfGroups.OneCochain 𝒜 U where
  ev j k T b d := K.P T fun i => c.ev i j k (homOfLE inf_le_right)
    (homOfLE (inf_le_left.trans (leOfHom b))) (homOfLE (inf_le_left.trans (leOfHom d)))
  ev_precomp j k T T' φ b d := by
    rw [K.naturality]
    exact congrArg _ (funext fun i => c.ev_precomp i j k _ _ _ _)

/-- **Every 2-cocycle splits**, `cⱼₖₗ = bⱼₖ bₖₗ bⱼₗ⁻¹`. -/
theorem split_two (c : TwoCocycle U 𝒜) (j k l : I) ⦃T : Opens X⦄ (b : T ⟶ U j) (d : T ⟶ U k) (e : T ⟶ U l) :
    c.ev j k l b d e = (K.oneCochain c).ev j k b d * (K.oneCochain c).ev k l d e *
      ((K.oneCochain c).ev j l b e)⁻¹ := by
  change _ = K.P T _ * K.P T _ * (K.P T _)⁻¹
  rw [← K.map_mul, ← K.map_inv, ← K.map_mul]
  conv_lhs => rw [← K.restrict T (c.ev j k l b d e)]
  refine congrArg _ (funext fun i => ?_)
  rw [c.ev_precomp, eq_mul_inv_iff_mul_eq]
  exact (c.cocycle i j k l _ _ _ _).symm

include K in
/-- Over a contractible Čech complex every `H²` class is trivial. -/
theorem class_eq_one (hcomm : ∀ (T : (Opens X)ᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (c : TwoCocycle U 𝒜) : c.class = 1 :=
  (TwoCocycle.class_eq_one_iff hcomm c).2 ⟨K.oneCochain c, fun i j k _ a b d => K.split_two c i j k a b d⟩

/-- **The connecting map is onto.** If the Čech complex of the middle term of a central extension
is contractible, every 2-cocycle of the kernel is the obstruction to lifting some 1-cocycle of
the quotient. -/
theorem exists_obstruction_eq {𝓐 𝓔 𝒢 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}}
    (E : PresheafCentralExtension 𝓐 𝓔 𝒢) (K : Contraction 𝓔 U) (c : TwoCocycle U 𝓐) :
    ∃ (γ : PresheafOfGroups.OneCocycle 𝒢 U) (ξ : PresheafOfGroups.OneCochain 𝓔 U)
      (hξ : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        E.π.app (op T) (ξ.ev i j a b) = γ.ev i j a b),
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
        (E.obstruction γ ξ hξ).ev i j k a b d = c.ev i j k a b d := by
  have hs := K.split_two (c.map E.ι)
  have hs' : ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      E.ι.app (op T) (c.ev i j k a b d) * (K.oneCochain (c.map E.ι)).ev i k a d =
        (K.oneCochain (c.map E.ι)).ev i j a b * (K.oneCochain (c.map E.ι)).ev j k b d :=
    fun i j k T a b d => eq_mul_inv_iff_mul_eq.1 (hs i j k a b d)
  refine ⟨⟨mapOneCochain E.π (K.oneCochain (c.map E.ι)), fun i j k T a b d => ?_⟩,
    K.oneCochain (c.map E.ι), fun _ _ _ _ _ => rfl, fun i j k T a b d => ?_⟩
  · change E.π.app _ _ * E.π.app _ _ = E.π.app _ _
    rw [← _root_.map_mul, ← hs', _root_.map_mul, (E.exact _ _).2 ⟨_, rfl⟩, one_mul]
  · apply E.injective
    refine mul_right_cancel ((E.obstruction_spec _ _ _ i j k a b d).symm.trans ?_)
    exact (hs' i j k a b d).symm

end Contraction

/-! ### Splitting over a set of open sets -/

/-- The 1-cocycles of the cover `U` with values in `𝒜`, given over the open sets in `B`, split. -/
def SplitsOne (𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}) (U : I → Opens X) (B : Set (Opens X)) : Prop :=
  ∀ c : ∀ (i j : I) ⦃T : Opens X⦄, T ∈ B → (T ⟶ U i) → (T ⟶ U j) → 𝒜.obj (op T),
    (∀ (i j : I) ⦃T T' : Opens X⦄ (hT : T ∈ B) (hT' : T' ∈ B) (f : T ⟶ T') (a : T' ⟶ U i)
      (b : T' ⟶ U j), 𝒜.map f.op (c i j hT' a b) = c i j hT (f ≫ a) (f ≫ b)) →
    (∀ (i j k : I) ⦃T : Opens X⦄ (hT : T ∈ B) (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      c i j hT a b * c j k hT b d = c i k hT a d) →
    ∃ h : ∀ i, 𝒜.obj (op (U i)), ∀ (i j : I) ⦃T : Opens X⦄ (hT : T ∈ B) (a : T ⟶ U i)
      (b : T ⟶ U j), c i j hT a b = (𝒜.map a.op (h i))⁻¹ * 𝒜.map b.op (h j)

/-- The 2-cocycles of the cover `U` with values in `𝒜`, given over the open sets in `B`, split. -/
def SplitsTwo (𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}) (U : I → Opens X) (B : Set (Opens X)) : Prop :=
  ∀ c : ∀ (i j k : I) ⦃T : Opens X⦄, T ∈ B → (T ⟶ U i) → (T ⟶ U j) → (T ⟶ U k) → 𝒜.obj (op T),
    (∀ (i j k : I) ⦃T T' : Opens X⦄ (hT : T ∈ B) (hT' : T' ∈ B) (f : T ⟶ T') (a : T' ⟶ U i)
      (b : T' ⟶ U j) (d : T' ⟶ U k),
      𝒜.map f.op (c i j k hT' a b d) = c i j k hT (f ≫ a) (f ≫ b) (f ≫ d)) →
    (∀ (i j k l : I) ⦃T : Opens X⦄ (hT : T ∈ B) (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k)
      (e : T ⟶ U l), c i j k hT a b d * c i k l hT a d e = c j k l hT b d e * c i j l hT a b e) →
    ∃ β : PresheafOfGroups.OneCochain 𝒜 U, ∀ (i j k : I) ⦃T : Opens X⦄ (hT : T ∈ B)
      (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      c i j k hT a b d = β.ev i j a b * β.ev j k b d * (β.ev i k a d)⁻¹

/-- The members of the cover `U`, and their double and triple intersections, are in `B`. -/
structure MeetsIn (B : Set (Opens X)) (U : I → Opens X) : Prop where
  one (i : I) : U i ∈ B
  two (i j : I) : U i ⊓ U j ∈ B
  three (i j k : I) : U i ⊓ U j ⊓ U k ∈ B

theorem MeetsIn.univ (U : I → Opens X) : MeetsIn Set.univ U :=
  ⟨fun _ => trivial, fun _ _ => trivial, fun _ _ _ => trivial⟩

theorem Contraction.splitsOne {𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}} {U : I → Opens X}
    (K : Contraction 𝒜 U) : SplitsOne 𝒜 U Set.univ := fun c hc hc' => by
  obtain ⟨h, hh⟩ := K.exists_split_one
    { ev := fun i j T a b => c i j (Set.mem_univ T) a b
      ev_precomp := fun i j _ _ f a b => hc i j _ _ f a b
      ev_trans := fun i j k _ a b d => hc' i j k _ a b d }
  exact ⟨h, fun i j _ _ a b => hh i j a b⟩

theorem Contraction.splitsTwo {𝒜 : (Opens X)ᵒᵖ ⥤ GrpCat.{w}} {U : I → Opens X}
    (K : Contraction 𝒜 U) : SplitsTwo 𝒜 U Set.univ := fun c hc hc' => by
  let σ : TwoCocycle U 𝒜 :=
    { ev := fun i j k T a b d => c i j k (Set.mem_univ T) a b d
      ev_precomp := fun i j k _ _ f a b d => hc i j k _ _ f a b d
      cocycle := fun i j k l _ a b d e => hc' i j k l _ a b d e }
  exact ⟨K.oneCochain σ, fun i j k _ _ a b d => K.split_two σ i j k a b d⟩

end CentralExtension.Cech
