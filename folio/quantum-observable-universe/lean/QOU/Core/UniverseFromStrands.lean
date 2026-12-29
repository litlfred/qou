import QOU.Core.QuantumUniverseThreeAxioms
import MathlibExt.UniversalFrame

/-!
# The quantum universe

`StrandUniverse` is the quantum universe of the paper. Its aether is not chosen: the frame `X ⟶ A ⊗ X` is universal among the
natural families `B ⊗ X ⟶ D ⊗ X`. Its axioms are

1. **Time**: a time operator, which can be moved across every pairing `X ⊗ Y ⟶ 𝟙`;
2. **Frame**: a Hopf object `A` with a universal frame that is compatible with its operations;
3. **Haar**: a left-invariant functional `A ⟶ 𝟙` with invertible value on the unit.

* `toThreeAxiom`: it is a quantum universe with a chosen frame, `ThreeAxiomUniverse`. Nothing about the integral
  and time is assumed, since `UniversalFrame.exchange` proves the exchange rule.
* `aether_unique`: any two such universes on the same category have isomorphic aethers, by exactly one
  isomorphism that carries one frame to the other.

The graded modules of an abelian group are an example over every commutative ring
(`QOU/Core/GradedModulesQuantumUniverse.lean`). The comodules of `O_q(SU(2))` are an example over every commutative ring that has a Haar functional
(`CompactQuantumMetrics/OqSU2StrandUniverse.lean`).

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

/-- **Quantum universe**: time, the universal frame, and an invariant integral. -/
structure StrandUniverse where
  /-- The category of systems and processes. -/
  C : Type u
  [cat : Category.{v} C]
  [mon : MonoidalCategory C]
  [braided : BraidedCategory C]
  /-- **Time**: the time operator. -/
  [time : MathlibExt.BalancedCategory C]
  /-- Time can be moved across every pairing. -/
  time_moves : TimeMoves C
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
  /-- **Haar**: the integral. -/
  integral : A ⟶ 𝟙_ C
  integral_left : LeftInvariant integral
  integral_unit : IsIso (η[A] ≫ integral)

namespace StrandUniverse

attribute [instance] cat mon braided time hopf integral_unit

variable (U : StrandUniverse.{u, v})

/-- Exchanging the two factors of `f(ab)` costs one turn of time, for every functional `f` on the aether. -/
theorem exchange (f : U.A ⟶ 𝟙_ U.C) : Exchange (μ[U.A] ≫ f) :=
  MathlibExt.UniversalFrame.exchange U.frame_universal U.frame_mul (U.time_moves _)

/-- **Every quantum universe is one with a chosen frame**: the two rules of the integral with time follow. -/
def toThreeAxiom : ThreeAxiomUniverse.{u, v} where
  C := U.C
  A := U.A
  frame := { app := U.frame.app, naturality := fun _ _ f => U.frame.nat f }
  frame_coassoc := U.frame_comul
  frame_counit := U.frame_counit
  integral := U.integral
  integral_left := U.integral_left
  integral_unit := U.integral_unit
  exchange := U.exchange U.integral
  selfAdjoint := U.time_moves _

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
frame; every time operator of the category is the same on it; an integral is the same as a projection onto the
vacuum channels; and, if time can be moved across every pairing and the frame of a pair is given by the product `μ`,
exchanging the factors of `f(ab)` costs one turn of time, and time can be moved from `a` to `b`, for every map `f`. -/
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
    ∀ [MathlibExt.BalancedCategory C] [MonObj A], TimeMoves C →
      (∀ X Y, δ.app (X ⊗ Y) = (δ.app X ⊗ₘ δ.app Y) ≫ tensorμ A X A Y ≫ μ[A] ▷ (X ⊗ Y)) →
        ∀ f : A ⟶ 𝟙_ C, Exchange (μ[A] ≫ f) ∧ SelfAdjoint (μ[A] ≫ f) := by
  refine ⟨aether_unique h, h.exists_comon, ⟨h.existsUnique_two _ fun f g => δ.nat _,
    δ.app (𝟙_ C) ≫ (ρ_ A).hom, ?_, fun e he => ?_⟩, h.time_unique, fun d e f hd => h.invariant_iff hd f,
    fun ht hm f => ⟨MathlibExt.UniversalFrame.exchange h hm (ht _), ht _⟩⟩
  · simp [← unitors_equal]
  · dsimp only at he
    rw [← he]; simp [← unitors_equal]

end QOU.Core.FunctorialModels
