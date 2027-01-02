/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalPairing
import MathlibExt.InternalEndFrobenius

set_option autoImplicit false

/-!
# Pair production by two processes

Let `X` have a dual `X'` with cup `η : 𝟙 ⟶ X ⊗ X'` and cap `ε : X' ⊗ X ⟶ 𝟙`. A process `f` on `X`
bends to the point `name f = η ≫ f ▷ X'` of `X ⊗ X'`: a strand and its partner, opened from the
vacuum, with `f` on the strand.

* `pairOf P Q`: bend both processes and close the two inner strands with the cap;
* `pairOf_eq_name`, `legs_eq_name`: the result is the cup with the product on one leg, and also the
  cup with one process on each leg;
* `pairOf_injective`: the pair determines the product;
* `pairOf_shared_edge`: an edge crossed in both directions drops out;
* `partner_forced`: the process on the partner strand that keeps the empty pair is the inverse;
* `charge_cancels`, `charge_scalar`: an automorphism of the identity functor that respects the
  tensor product acts trivially on every pair, so its values on the two legs are inverse;
* `name_eq_smul_iff`: the pair is a multiple of the empty cup if and only if the product is a scalar;
* `along_odd`, `pair_along_exchange`: the pairing of two processes on the same object along an odd
  number of exchanges is their product times a central factor, which is the twist for one exchange;
* `along_even`: along an even number it is the first process times a central factor;
* `absorb`, `absorb_statement`: absorbing the pair by a process closes one strand through all three;
* `map_name`: a monoidal functor carries the pair to the pair.
-/

namespace MathlibExt.PairProduction

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory
open InternalEndFrobenius CategoricalPairing CategoricalTime RibbonTrace

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Monoidal

variable {X : C} (X' : C) [ExactPairing X X']

/-- The pair made by two processes: bend each one, then cap the two inner strands. -/
def pairOf (P Q : X ⟶ X) : 𝟙_ C ⟶ X ⊗ X' :=
  (λ_ (𝟙_ C)).inv ≫ (name X' P ⊗ₘ name X' Q) ≫ mul X X'

/-- **Two bent processes and one cap give the cup with the product on one leg.** -/
theorem pairOf_eq_name (P Q : X ⟶ X) : pairOf X' P Q = name X' (Q ≫ P) := name_mul X' P Q

/-- Two empty processes give the empty cup. -/
theorem pairOf_id : pairOf X' (𝟙 X) (𝟙 X) = η_ X X' := by
  rw [pairOf_eq_name]; simp [name]

/-- **The pair forgets nothing**: it determines the product. -/
theorem pairOf_injective {P Q P₁ Q₁ : X ⟶ X} :
    pairOf X' P Q = pairOf X' P₁ Q₁ ↔ Q ≫ P = Q₁ ≫ P₁ := by
  rw [pairOf_eq_name, pairOf_eq_name]; exact (nameEquiv X').apply_eq_iff_eq

/-- Every neutral pair is made in this way. -/
theorem exists_pairOf (x : 𝟙_ C ⟶ X ⊗ X') : ∃ P Q : X ⟶ X, pairOf X' P Q = x :=
  ⟨unname X' x, 𝟙 X, by rw [pairOf_eq_name, Category.id_comp]; exact (nameEquiv X').right_inv x⟩

/-- A chain of three bent processes: the pair of `P` with the product of `Q` and `R` is the pair of
the product of `P` and `Q` with `R`. -/
theorem pairOf_chain (P Q R : X ⟶ X) : pairOf X' P (R ≫ Q) = pairOf X' (Q ≫ P) R := by
  rw [pairOf_eq_name, pairOf_eq_name, Category.assoc]

/-- **A shared edge cancels.** Two processes that meet along an invertible edge `c`, crossed in
opposite directions, make the pair of the outer processes. -/
theorem pairOf_shared_edge (a b : X ⟶ X) (c : X ≅ X) :
    pairOf X' (c.inv ≫ b) (a ≫ c.hom) = pairOf X' b a := by
  rw [pairOf_eq_name, pairOf_eq_name]; simp

omit [ExactPairing X X'] in
/-- **Total charge zero.** An endomorphism of the identity functor that is the identity on the unit
and multiplicative on `X ⊗ X'` fixes every pair. -/
theorem charge_cancels (a : 𝟭 C ⟶ 𝟭 C) (h1 : a.app (𝟙_ C) = 𝟙 _)
    (h2 : a.app (X ⊗ X') = a.app X ⊗ₘ a.app X') (x : 𝟙_ C ⟶ X ⊗ X') :
    x ≫ (a.app X ⊗ₘ a.app X') = x := by
  have h := a.naturality x
  simp only [Functor.id_map, h1] at h
  rw [← h2]
  exact h.trans (Category.id_comp x)

/-- A monoidal functor carries a bent process to the bent process. -/
theorem map_name {D : Type*} [Category D] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal]
    (f : X ⟶ X) :
    F.map (name X' f) ≫ Functor.OplaxMonoidal.δ F X X'
      = (F.map (η_ X X') ≫ Functor.OplaxMonoidal.δ F X X') ≫ F.map f ▷ F.obj X' := by
  rw [name, F.map_comp, Category.assoc, Category.assoc, Functor.OplaxMonoidal.δ_natural_left]

/-- **Bending loses nothing**: processes on `X` and points of `X ⊗ X'` are in bijection. -/
theorem bent_statement : Function.Bijective (fun f : X ⟶ X => name X' f) := (nameEquiv X').bijective

/-- **Transcription.** A monoidal functor carries the pair of two processes to the cup with the
product of their images on the strand. -/
theorem map_pairOf {D : Type*} [Category D] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal]
    (P Q : X ⟶ X) :
    F.map (pairOf X' P Q) ≫ Functor.OplaxMonoidal.δ F X X'
      = (F.map (η_ X X') ≫ Functor.OplaxMonoidal.δ F X X') ≫ (F.map Q ≫ F.map P) ▷ F.obj X' := by
  rw [pairOf_eq_name, map_name, F.map_comp]

end Monoidal

section Dual

variable [RightRigidCategory C]

/-- **One process on each leg.** The second process sits on the partner strand through its mate. -/
theorem legs_eq_name {X : C} (P Q : X ⟶ X) : η_ X Xᘁ ≫ (P ⊗ₘ Qᘁ) = pairOf Xᘁ P Q := by
  rw [pairOf_eq_name, name, tensorHom_def', ← Category.assoc, coevaluation_comp_rightAdjointMate,
    Category.assoc, comp_whiskerRight]

/-- **The pair of two processes**, every item of the proposition: it is the cup with the product on
the strand; it is the cup with one process on each leg; it determines the product and nothing more;
every point of `X ⊗ Xᘁ` is such a pair; a middle process may go to either side; and an invertible
edge crossed in opposite directions drops out. -/
theorem pair_statement {X : C} :
    (∀ P Q : X ⟶ X, pairOf Xᘁ P Q = name Xᘁ (Q ≫ P)) ∧
    (∀ P Q : X ⟶ X, pairOf Xᘁ P Q = η_ X Xᘁ ≫ (P ⊗ₘ Qᘁ)) ∧
    (∀ P Q P₁ Q₁ : X ⟶ X, pairOf Xᘁ P Q = pairOf Xᘁ P₁ Q₁ ↔ Q ≫ P = Q₁ ≫ P₁) ∧
    (∀ x : 𝟙_ C ⟶ X ⊗ Xᘁ, ∃ P Q : X ⟶ X, pairOf Xᘁ P Q = x) ∧
    (∀ P Q R : X ⟶ X, pairOf Xᘁ P (R ≫ Q) = pairOf Xᘁ (Q ≫ P) R) ∧
    (∀ (a b : X ⟶ X) (c : X ≅ X), pairOf Xᘁ (c.inv ≫ b) (a ≫ c.hom) = pairOf Xᘁ b a) :=
  ⟨pairOf_eq_name Xᘁ, fun P Q => (legs_eq_name P Q).symm, fun _ _ _ _ => pairOf_injective Xᘁ,
    exists_pairOf Xᘁ, pairOf_chain Xᘁ, pairOf_shared_edge Xᘁ⟩

/-- **The partner of a process is its inverse.** Running `P` on the strand and `Q` on the partner
leaves the empty pair unchanged exactly when `Q` followed by `P` is the identity. -/
theorem partner_forced {X : C} (P Q : X ⟶ X) :
    η_ X Xᘁ ≫ (P ⊗ₘ Qᘁ) = η_ X Xᘁ ↔ Q ≫ P = 𝟙 X := by
  rw [legs_eq_name, ← pairOf_id Xᘁ, pairOf_injective, Category.comp_id]

/-- Running `P` on the strand and its inverse on the partner conjugates the process of a pair. -/
theorem legs_conj {X : C} (e : X ≅ X) (f : X ⟶ X) :
    name Xᘁ f ≫ (e.hom ⊗ₘ (e.inv)ᘁ) = name Xᘁ (e.inv ≫ f ≫ e.hom) := by
  have h : η_ X Xᘁ ≫ X ◁ (e.inv)ᘁ = η_ X Xᘁ ≫ e.inv ▷ Xᘁ := coevaluation_comp_rightAdjointMate _
  rw [name, name, tensorHom_def', Category.assoc, ← whisker_exchange_assoc, reassoc_of% h]
  simp

end Dual

section Linear

variable {R : Type*} [CommRing R] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
  [MonoidalLinear R C] {X : C} (X' : C) [ExactPairing X X']

theorem name_smul (r : R) (f : X ⟶ X) : name X' (r • f) = r • name X' f := by
  simp [name, MonoidalLinear.smul_whiskerRight]

theorem name_add (f g : X ⟶ X) : name X' (f + g) = name X' f + name X' g := by
  simp [name, MonoidalPreadditive.add_whiskerRight]

theorem name_sum {ι : Type*} (s : Finset ι) (g : ι → (X ⟶ X)) :
    name X' (∑ i ∈ s, g i) = ∑ i ∈ s, name X' (g i) :=
  map_sum (AddMonoidHom.mk' (name X') (name_add X')) g s

/-- **Inactive pairs.** A pair is `r` times the empty cup exactly when its process is the scalar
`r`. -/
theorem name_eq_smul_iff (r : R) (f : X ⟶ X) : name X' f = r • η_ X X' ↔ f = r • 𝟙 X := by
  have h : r • η_ X X' = name X' (r • 𝟙 X) := by rw [name_smul]; simp [name]
  rw [h]; exact (nameEquiv X').apply_eq_iff_eq

omit [ExactPairing X X'] in
/-- If the charge acts on the two legs by scalars, their product acts trivially on every pair. -/
theorem charge_scalar (a : 𝟭 C ⟶ 𝟭 C) (h1 : a.app (𝟙_ C) = 𝟙 _)
    (h2 : a.app (X ⊗ X') = a.app X ⊗ₘ a.app X') {c c' : R} (hc : a.app X = c • 𝟙 X)
    (hc' : a.app X' = c' • 𝟙 X') (x : 𝟙_ C ⟶ X ⊗ X') : (c * c') • x = x := by
  have h := charge_cancels X' a h1 h2 x
  have h3 : ((c • 𝟙 X) ⊗ₘ (c' • 𝟙 X')) = (c * c') • 𝟙 (X ⊗ X') := by
    simp [tensorHom_def, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
      smul_smul, mul_comm]
  rw [hc, hc', h3] at h
  simpa using h

omit [ExactPairing X X'] in
/-- **Total charge zero**, both items: the charge fixes every pair, and if it acts on the two legs
by scalars then their product fixes every pair. -/
theorem charge_statement (a : 𝟭 C ⟶ 𝟭 C) (h1 : a.app (𝟙_ C) = 𝟙 _)
    (h2 : a.app (X ⊗ X') = a.app X ⊗ₘ a.app X') (x : 𝟙_ C ⟶ X ⊗ X') :
    x ≫ (a.app X ⊗ₘ a.app X') = x ∧
    ∀ c c' : R, a.app X = c • 𝟙 X → a.app X' = c' • 𝟙 X' → (c * c') • x = x :=
  ⟨charge_cancels X' a h1 h2 x, fun _ _ hc hc' => charge_scalar X' a h1 h2 hc hc' x⟩

/-- **When nothing is made.** The pair of two processes is `r` times the empty cup exactly when
their product is the scalar `r`. -/
theorem pairOf_eq_smul_iff (r : R) (P Q : X ⟶ X) :
    pairOf X' P Q = r • η_ X X' ↔ Q ≫ P = r • 𝟙 X := by
  rw [pairOf_eq_name, name_eq_smul_iff]

/-- **Two four-term processes make sixteen pairs**, one for each choice of a word from each. -/
theorem pairOf_sum {ι κ : Type*} (s : Finset ι) (t : Finset κ) (p : ι → R) (r : κ → R)
    (a : ι → (X ⟶ X)) (b : κ → (X ⟶ X)) :
    pairOf X' (∑ i ∈ s, p i • a i) (∑ j ∈ t, r j • b j)
      = ∑ i ∈ s, ∑ j ∈ t, (p i * r j) • pairOf X' (a i) (b j) := by
  simp only [pairOf_eq_name]
  rw [Preadditive.comp_sum, name_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Preadditive.sum_comp, name_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Linear.smul_comp, Linear.comp_smul, smul_smul, name_smul, mul_comm]

end Linear

section Ribbon

variable [BraidedCategory C] [RightRigidCategory C] [RibbonCategory C]

/-- `n` exchanges of two strands of the same object. -/
def exchanges (X : C) (n : ℤ) : Aut (X ⊗ X) := Aut.of (β_ X X) ^ n

omit [RightRigidCategory C] [RibbonCategory C] in
/-- `2n` exchanges are `n` meetings. -/
theorem exchange_zpow (n : ℤ) (X : C) :
    Aut.of (β_ X X) ^ (2 * n) = meetingAut X X ^ n := by
  have h : Aut.of (β_ X X) ^ (2 : ℤ) = meetingAut X X := zpow_two _
  rw [zpow_mul, h]

omit [RightRigidCategory C] [RibbonCategory C] in
/-- An odd number of exchanges carries a process on the second strand to the first. -/
theorem exchanges_odd_right (n : ℤ) {X : C} (f : X ⟶ X) :
    (exchanges X (2 * n + 1)).asIso.hom ≫ X ◁ f = f ▷ X ≫ (exchanges X (2 * n + 1)).asIso.hom := by
  have hm := meetings_naturality n f (𝟙 X)
  have h : exchanges X (2 * n + 1) = Aut.of (β_ X X) * meetingAut X X ^ n := by
    rw [exchanges, add_comm, zpow_add, zpow_one, exchange_zpow]
  have h' : (exchanges X (2 * n + 1)).asIso.hom = (meetingAut X X ^ n).asIso.hom ≫ (β_ X X).hom := by
    rw [h]; rfl
  rw [tensorHom_id] at hm
  rw [h', Category.assoc, ← braiding_naturality_left, ← Category.assoc, hm, Category.assoc]

omit [RightRigidCategory C] [RibbonCategory C] in
/-- An odd number of exchanges carries a process on the first strand to the second. -/
theorem exchanges_odd_left (n : ℤ) {X : C} (f : X ⟶ X) :
    (exchanges X (2 * n + 1)).asIso.hom ≫ f ▷ X = X ◁ f ≫ (exchanges X (2 * n + 1)).asIso.hom := by
  have hm := meetings_naturality n (𝟙 X) f
  have h : exchanges X (2 * n + 1) = Aut.of (β_ X X) * meetingAut X X ^ n := by
    rw [exchanges, add_comm, zpow_add, zpow_one, exchange_zpow]
  have h' : (exchanges X (2 * n + 1)).asIso.hom = (meetingAut X X ^ n).asIso.hom ≫ (β_ X X).hom := by
    rw [h]; rfl
  rw [id_tensorHom] at hm
  rw [h', Category.assoc, ← braiding_naturality_right, ← Category.assoc, hm, Category.assoc]

/-- The central factor of an odd number of exchanges. -/
noncomputable def oddFactor (X : C) (n : ℤ) : X ⟶ X := ptrR (exchanges X (2 * n + 1)).asIso.hom

/-- The factor of one exchange is the twist. -/
theorem oddFactor_zero (X : C) : oddFactor X 0 = twist X := by
  rw [oddFactor, ← ptrR_braiding]; simp [exchanges]

/-- The factor commutes with every process. -/
theorem oddFactor_central (n : ℤ) {X : C} (f : X ⟶ X) : oddFactor X n ≫ f = f ≫ oddFactor X n := by
  rw [oddFactor, ← ptrR_comp_whiskerRight, exchanges_odd_left, ← ptrR_comp_comm,
    exchanges_odd_right, ptrR_whiskerRight_comp]

/-- **Odd exchanges multiply the two processes**, up to a central factor. -/
theorem along_odd (n : ℤ) {X : C} (P Q : X ⟶ X) :
    along (exchanges X (2 * n + 1)).asIso.hom P Q = (Q ≫ P) ≫ oddFactor X n := by
  rw [along, tensorHom_def', ← Category.assoc, exchanges_odd_right,
    ptrR_comp_whiskerRight, ptrR_whiskerRight_comp, ← oddFactor, Category.assoc,
    oddFactor_central, Category.assoc]

/-- **Even exchanges do not multiply them**: the second process enters only through a factor
that commutes with everything and depends only on its conjugacy class. -/
theorem along_even (n : ℤ) {X : C} (P Q : X ⟶ X) :
    along (exchanges X (2 * n)).asIso.hom P Q = P ≫ along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q ∧
    (∀ f : X ⟶ X, along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q ≫ f
      = f ≫ along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q) ∧
    (∀ e : X ≅ X, along (exchanges X (2 * n)).asIso.hom (𝟙 X) (e.hom ≫ Q ≫ e.inv)
      = along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q) := by
  have hE : exchanges X (2 * n) = meetingAut X X ^ n := exchange_zpow n X
  have key : ∀ f : X ⟶ X, f ▷ X ≫ (exchanges X (2 * n)).asIso.hom
      = (exchanges X (2 * n)).asIso.hom ≫ f ▷ X := by
    intro f
    have hm := meetings_naturality n f (𝟙 X)
    rw [tensorHom_id] at hm
    rw [hE]; exact hm.symm
  have key' : ∀ f : X ⟶ X, X ◁ f ≫ (exchanges X (2 * n)).asIso.hom
      = (exchanges X (2 * n)).asIso.hom ≫ X ◁ f := by
    intro f
    have hm := meetings_naturality n (𝟙 X) f
    rw [id_tensorHom] at hm
    rw [hE]; exact hm.symm
  refine ⟨along_eq_comp' _ P Q (key P), fun f => ?_, fun e => ?_⟩
  · rw [← along_eq_comp, along_eq_comp' _ f Q (key f)]
  · simp only [along, id_tensorHom, MonoidalCategory.whiskerLeft_comp]
    rw [← Category.assoc, ← Category.assoc, ptrR_comp_comm, ← Category.assoc, ← Category.assoc,
      key']
    simp only [Category.assoc]
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, e.inv_hom_id]
    simp

/-- **The pairing with one exchange, bent into a pair**, is the pair with one twist on its strand. -/
theorem pair_along_exchange {X : C} (P Q : X ⟶ X) :
    name Xᘁ (along (β_ X X).hom P Q) = pairOf Xᘁ P Q ≫ twist X ▷ Xᘁ := by
  rw [along_exchange, pairOf_eq_name, name, name, Category.assoc, ← comp_whiskerRight,
    Category.assoc, twist_naturality]

/-- **Absorption.** Closing the pair through a process `S` gives the trace of the three processes in
order. -/
theorem absorb {X : C} (P Q S : X ⟶ X) :
    pairOf Xᘁ P Q ≫ S ▷ Xᘁ ≫ twist X ▷ Xᘁ ≫ rcap X = trR (Q ≫ P ≫ S) := by
  rw [pairOf_eq_name, name, trR, rcap]
  simp

/-- **One exchange, odd numbers, even numbers**: every item of the proposition. -/
theorem exchange_statement {X : C} (P Q : X ⟶ X) :
    (along (β_ X X).hom P Q = Q ≫ twist X ≫ P ∧
      name Xᘁ (along (β_ X X).hom P Q) = pairOf Xᘁ P Q ≫ twist X ▷ Xᘁ) ∧
    (∀ n : ℤ, along (exchanges X (2 * n + 1)).asIso.hom P Q = (Q ≫ P) ≫ oddFactor X n ∧
      ∀ f : X ⟶ X, oddFactor X n ≫ f = f ≫ oddFactor X n) ∧
    (∀ n : ℤ, along (exchanges X (2 * n)).asIso.hom P Q = P ≫ along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q ∧
      (∀ f : X ⟶ X, along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q ≫ f
        = f ≫ along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q) ∧
      (∀ e : X ≅ X, along (exchanges X (2 * n)).asIso.hom (𝟙 X) (e.hom ≫ Q ≫ e.inv)
        = along (exchanges X (2 * n)).asIso.hom (𝟙 X) Q)) :=
  ⟨⟨along_exchange P Q, pair_along_exchange P Q⟩,
    fun n => ⟨along_odd n P Q, oddFactor_central n⟩, fun n => along_even n P Q⟩

/-- **Production, scattering and annihilation are one closed diagram.** -/
theorem absorb_statement {X : C} (P Q S : X ⟶ X) :
    pairOf Xᘁ P Q ≫ S ▷ Xᘁ ≫ twist X ▷ Xᘁ ≫ rcap X = trR (Q ≫ P ≫ S) ∧
    trR (Q ≫ P ≫ S) = trR (P ≫ S ≫ Q) ∧
    trR (Q ≫ P ≫ S) = trR (S ≫ Q ≫ P) := by
  refine ⟨absorb P Q S, ?_, ?_⟩
  · rw [trR_comp_comm, Category.assoc]
  · rw [← Category.assoc, trR_comp_comm]

end Ribbon

end MathlibExt.PairProduction
