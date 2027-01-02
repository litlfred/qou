import QOU.Core.QuantumUniverseThreeAxioms
import MathlibExt.UniversalFrame

/-!
# The quantum universe

`StrandUniverse` is the quantum universe of the paper: a braided category with

1. **Time**: a time operator, natural in every object and compatible with pairs;
2. **Frame**: a Hopf object `A`, the aether, whose frame `X ⟶ A ⊗ X` is universal among the natural families
   `B ⊗ X ⟶ D ⊗ X` and determines its operations.

* `time_unit`: `T` is the identity on the unit object, by the rule for the time of a pair.
* `StrandUniverse.exchange`: exchanging `a` and `b` in `f(ab)` costs one turn of `b`, for every `f : A ⟶ 𝟙`.
* `StrandUniverse.exchange_left`, `StrandUniverse.traces_eq`: if a turn can be moved across `f(ab)`, it can be put on
  `a`, and a loop on a subobject where the pairing is perfect has one value.
* `toThreeAxiom`: with a normalised invariant integral whose pairing keeps time, it is a universe with a chosen
  frame, `ThreeAxiomUniverse`.
* `aether_unique`: any two universal frames on the same category have isomorphic aethers, by exactly one isomorphism
  that carries one frame to the other.

The integral is part of a quantum observable universe (`CompactQuantumMetrics/UniverseModels.lean`). The graded modules of an abelian
group are an example over every commutative ring (`CompactQuantumMetrics/GradedModulesQuantumUniverse.lean`), and so are the
comodules of `O_q(SU(2))` (`CompactQuantumMetrics/OqSU2StrandUniverse.lean`).

LaTeX: `def:quantum-universe`, `prop:strands-determine-aether`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj ComonObj MathlibExt.TimeSymmetric MathlibExt.UniversalFrame

namespace QOU.Core.FunctorialModels

universe u v

/-- Time can be moved across every pairing: `e(T x, y) = e(x, T y)`. -/
def TimeMoves (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    [MathlibExt.BalancedCategory C] : Prop :=
  ∀ {X Y : C} (e : X ⊗ Y ⟶ 𝟙_ C), MathlibExt.BalancedCategory.twist X ▷ Y ≫ e =
    X ◁ MathlibExt.BalancedCategory.twist Y ≫ e

/-- **The empty strand has no time.** A natural automorphism that satisfies the rule for the time of a pair is the
identity on the unit object, so the field `twist_unit` of `BalancedCategory` is not a further condition. -/
theorem time_unit {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] (T : ∀ X : C, X ⟶ X)
    [IsIso (T (𝟙_ C))] (hn : ∀ {X Y : C} (f : X ⟶ Y), T X ≫ f = f ≫ T Y)
    (ht : ∀ X Y : C, T (X ⊗ Y) = (β_ X Y).hom ≫ (β_ Y X).hom ≫ (T X ⊗ₘ T Y)) : T (𝟙_ C) = 𝟙 (𝟙_ C) := by
  have hb : (β_ (𝟙_ C) (𝟙_ C)).hom ≫ (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 (𝟙_ C ⊗ 𝟙_ C) := by
    rw [braiding_tensorUnit_left, ← unitors_inv_equal, Iso.hom_inv_id, Category.comp_id]
  have h2 : (T (𝟙_ C) ⊗ₘ T (𝟙_ C)) ≫ (λ_ (𝟙_ C)).hom = (λ_ (𝟙_ C)).hom ≫ T (𝟙_ C) ≫ T (𝟙_ C) := by
    rw [tensorHom_def, Category.assoc, leftUnitor_naturality, unitors_equal, rightUnitor_naturality_assoc]
  have h1 := hn (λ_ (𝟙_ C)).hom
  rw [ht, reassoc_of% hb, h2, cancel_epi] at h1
  exact (cancel_epi (T (𝟙_ C))).1 (h1.trans (Category.comp_id _).symm)

/-- **Quantum universe**: time and the universal frame. -/
structure StrandUniverse where
  /-- The category of systems and processes. -/
  C : Type u
  [cat : Category.{v} C]
  [mon : MonoidalCategory C]
  [braided : BraidedCategory C]
  /-- **Time**: the time operator. -/
  [time : MathlibExt.BalancedCategory C]
  /-- The aether. -/
  A : C
  [hopf : HopfObj A]
  /-- **Frame**: how the aether sees every object. -/
  frame : Frame A
  /-- Every natural family `B ⊗ X ⟶ D ⊗ X` comes from exactly one map `B ⊗ A ⟶ D`. -/
  frame_universal : Universal frame
  frame_comul : ∀ X : C, frame.app X ≫ A ◁ frame.app X = frame.app X ≫ Δ[A] ▷ X ≫ (α_ A A X).hom
  frame_counit : ∀ X : C, frame.app X ≫ ε[A] ▷ X ≫ (λ_ X).hom = 𝟙 X
  frame_mul : ∀ X Y : C, frame.app (X ⊗ Y) =
    (frame.app X ⊗ₘ frame.app Y) ≫ tensorμ A X A Y ≫ μ[A] ▷ (X ⊗ Y)

namespace StrandUniverse

attribute [instance] cat mon braided time hopf

variable (U : StrandUniverse.{u, v})

/-- **Exchange.** Exchanging the two factors of `f(ab)` costs one turn of the second, for every map `f` on the aether. -/
theorem exchange (f : U.A ⟶ 𝟙_ U.C) :
    U.A ◁ MathlibExt.BalancedCategory.twist U.A ≫ (β_ U.A U.A).hom ≫ μ[U.A] ≫ f = μ[U.A] ≫ f :=
  exchange_right U.frame_universal U.frame_mul f

/-- If a turn can be moved across the pairing `f(ab)`, the cost can be paid by the first factor. -/
theorem exchange_left {f : U.A ⟶ 𝟙_ U.C} (hf : SelfAdjoint (μ[U.A] ≫ f)) : Exchange (μ[U.A] ≫ f) :=
  MathlibExt.UniversalFrame.exchange U.frame_universal U.frame_mul hf

/-- The same on a strand `j : B ⟶ A`, if a turn can be moved across the pairing on `B`. -/
theorem exchange_restrict_left {f : U.A ⟶ 𝟙_ U.C} {B : U.C} (j : B ⟶ U.A) (hf : SelfAdjoint ((j ⊗ₘ j) ≫ μ[U.A] ≫ f)) :
    Exchange ((j ⊗ₘ j) ≫ μ[U.A] ≫ f) := by
  have h : B ◁ MathlibExt.BalancedCategory.twist B ≫ (β_ B B).hom ≫ (j ⊗ₘ j) ≫ μ[U.A] ≫ f = (j ⊗ₘ j) ≫ μ[U.A] ≫ f := by
    have h2 : B ◁ MathlibExt.BalancedCategory.twist B ≫ (j ⊗ₘ j) =
        (j ⊗ₘ j) ≫ U.A ◁ MathlibExt.BalancedCategory.twist U.A := by
      rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
        MathlibExt.BalancedCategory.twist_naturality, Category.id_comp, Category.comp_id]
    rw [← BraidedCategory.braiding_naturality_assoc, reassoc_of% h2, U.exchange f]
  unfold Exchange
  rw [BraidedCategory.braiding_naturality_left_assoc, ← hf, ← BraidedCategory.braiding_naturality_right_assoc, h]

/-- **A loop has one value.** Let `j : B ⟶ A` be a strand on which the pairing `f(ab)` is perfect, with coevaluation `c`,
and let a turn move across it. Then the left and right closures of every `g : B ⟶ B` agree. -/
theorem traces_eq {f : U.A ⟶ 𝟙_ U.C} {B : U.C} (j : B ⟶ U.A)
    {c : 𝟙_ U.C ⟶ B ⊗ B}
    (hl : B ◁ c ≫ (α_ B B B).inv ≫ ((j ⊗ₘ j) ≫ μ[U.A] ≫ f) ▷ B = (ρ_ B).hom ≫ (λ_ B).inv)
    (hr : c ▷ B ≫ (α_ B B B).hom ≫ B ◁ ((j ⊗ₘ j) ≫ μ[U.A] ≫ f) = (λ_ B).hom ≫ (ρ_ B).inv)
    (hf : SelfAdjoint ((j ⊗ₘ j) ≫ μ[U.A] ≫ f)) (g : B ⟶ B) :
    c ≫ g ▷ B ≫ (j ⊗ₘ j) ≫ μ[U.A] ≫ f = c ≫ B ◁ g ≫ (j ⊗ₘ j) ≫ μ[U.A] ≫ f :=
  MathlibExt.TimeSymmetric.traces_eq hl hr (U.exchange_restrict_left j hf) hf g

/-- With an invariant integral that has an invertible value on the unit and whose pairing keeps time, a quantum universe
is a universe with a chosen frame. -/
def toThreeAxiom (I : U.A ⟶ 𝟙_ U.C) (hI : LeftInvariant I) [hu : IsIso (η[U.A] ≫ I)]
    (hs : SelfAdjoint (μ[U.A] ≫ I)) : ThreeAxiomUniverse.{u, v} where
  C := U.C
  A := U.A
  frame := { app := U.frame.app, naturality := fun _ _ f => U.frame.nat f }
  frame_coassoc := U.frame_comul
  frame_counit := U.frame_counit
  integral := I
  integral_left := hI
  integral_unit := hu
  exchange := U.exchange_left hs
  selfAdjoint := hs

end StrandUniverse

/-- **The aether is determined by its strands**: two universal frames of one category are carried to each other by
exactly one isomorphism. -/
theorem aether_unique {C : Type u} [Category.{v} C] [MonoidalCategory C] {A A' : C} {δ : Frame A}
    {δ' : Frame A'} (h : Universal δ) (h' : Universal δ') :
    ∃! i : A ≅ A', ∀ X, δ.app X ≫ i.hom ▷ X = δ'.app X := by
  obtain ⟨g, hg, -⟩ := h.existsUnique_one δ'.app δ'.nat
  obtain ⟨g', hg', -⟩ := h'.existsUnique_one δ.app δ.nat
  refine ⟨⟨g, g', h.ext_one fun X => ?_, h'.ext_one fun X => ?_⟩, hg, fun j hj => Iso.ext (h.ext_one fun X => ?_)⟩
  · rw [comp_whiskerRight, reassoc_of% hg X, hg' X, id_whiskerRight, Category.comp_id]
  · rw [comp_whiskerRight, reassoc_of% hg' X, hg X, id_whiskerRight, Category.comp_id]
  · exact (hj X).trans (hg X).symm

/-- **What the strands determine.** For a universal frame of a braided category: the aether is determined up to
exactly one isomorphism; its coproduct and counit, its product and its unit are the only maps compatible with the
frame; every time operator of the category is the same on it; a map `f : A ⟶ 𝟙` is left-invariant exactly if every strand is sent
by `f` into its vacuum channels; and, if the frame of a pair is given by the product `μ`, exchanging the factors of `f(ab)` costs one turn of
the second, for every map `f`, and one turn of the first if a turn can be moved across `f(ab)`. -/
theorem strands_determine {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {A : C}
    {δ : Frame A} (h : Universal δ) :
    (∀ {A' : C} {δ' : Frame A'}, Universal δ' → ∃! i : A ≅ A', ∀ X, δ.app X ≫ i.hom ▷ X = δ'.app X) ∧
    (∃ c : ComonObj A,
      ((∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ c.comul ▷ X ≫ (α_ A A X).hom) ∧
        ∀ d : A ⟶ A ⊗ A, (∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ d ▷ X ≫ (α_ A A X).hom) → d = c.comul) ∧
      (∀ X, δ.app X ≫ c.counit ▷ X ≫ (λ_ X).hom = 𝟙 X) ∧
        ∀ e : A ⟶ 𝟙_ C, (∀ X, δ.app X ≫ e ▷ X ≫ (λ_ X).hom = 𝟙 X) → e = c.counit) ∧
    ((∃! m : A ⊗ A ⟶ A, ∀ X Y, (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ m ▷ (X ⊗ Y) = δ.app (X ⊗ Y)) ∧
      ∃! e : 𝟙_ C ⟶ A, (λ_ (𝟙_ C)).inv ≫ e ▷ 𝟙_ C = δ.app (𝟙_ C)) ∧
    (∀ T₁ T₂ : MathlibExt.BalancedCategory C, T₁.twist A = T₂.twist A) ∧
    (∀ (d : A ⟶ A ⊗ A) (e : 𝟙_ C ⟶ A) (f : A ⟶ 𝟙_ C),
      (∀ X, δ.app X ≫ A ◁ δ.app X = δ.app X ≫ d ▷ X ≫ (α_ A A X).hom) →
        (d ≫ A ◁ f ≫ (ρ_ A).hom = f ≫ e ↔ ∀ X, endo δ f X ≫ δ.app X = endo δ f X ≫ (λ_ X).inv ≫ e ▷ X)) ∧
    ∀ [MathlibExt.BalancedCategory C] [MonObj A],
      (∀ X Y, δ.app (X ⊗ Y) = (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ μ[A] ▷ (X ⊗ Y)) →
        ∀ f : A ⟶ 𝟙_ C, A ◁ MathlibExt.BalancedCategory.twist A ≫ (β_ A A).hom ≫ μ[A] ≫ f = μ[A] ≫ f ∧
          (SelfAdjoint (μ[A] ≫ f) → Exchange (μ[A] ≫ f)) := by
  refine ⟨aether_unique h, h.exists_comon, ⟨h.existsUnique_two _ fun f g => δ.nat _,
    δ.app (𝟙_ C) ≫ (ρ_ A).hom, ?_, fun e he => ?_⟩, h.time_unique, fun d e f hd => h.invariant_iff hd f,
    fun hm f => ⟨exchange_right h hm f, MathlibExt.UniversalFrame.exchange h hm⟩⟩
  · simp [← unitors_equal]
  · dsimp only at he
    rw [← he]; simp [← unitors_equal]

end QOU.Core.FunctorialModels
