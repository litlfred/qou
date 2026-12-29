/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonPartialTrace
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

set_option autoImplicit false

/-!
# Modular categories

Turaev's definition of a modular category, over any commutative ring `R`: an `R`-linear ribbon
category with a finite family `V` of objects such that

1. every `V i` has only scalar endomorphisms, `R ≅ End (V i)`;
2. the unit object is in the family, and so is the dual of every `V i`;
3. the family dominates: the identity of every object is a finite sum of morphisms that factor
   through the `V i`;
4. the matrix of Hopf-link invariants `S i j = sR (V i) (V j)` is invertible.

No direct sums, no kernels and no ground field are asked for. Invertibility is stated by an explicit
inverse `W`; one side is enough over a commutative ring, and one side is what the proofs use.

## What follows from the definition

* `IsModularFamily.isUnit_dim`: the dimension of every `V i` is a unit;
* `IsModularFamily.hom_eq_zero`: there is no nonzero morphism between `V i` and `V j` for `i ≠ j`.
  The circles coloured by the family tell the two strands apart;
* `IsModularFamily.exists_iso_of_simple`: over a local ring every object with only scalar
  endomorphisms is isomorphic to some `V i`, and
  `IsModularFamily.unique_of_iso`: to exactly one.

So the family is the complete list of simple objects without repetition, a consequence and not part
of the definition.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. II §1
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory RibbonTrace

section Factoring

variable {C : Type*} [Category C] [Preadditive C]

/-- The endomorphisms of `X` that are finite sums of morphisms factoring through a family `V`. -/
def factoring {I : Type*} (V : I → C) (X : C) : AddSubgroup (X ⟶ X) :=
  AddSubgroup.closure {h | ∃ (i : I) (f : X ⟶ V i) (g : V i ⟶ X), h = f ≫ g}

variable {I : Type*} {V : I → C}

theorem comp_mem_factoring {X X' : C} {u : X' ⟶ X'} (hu : u ∈ factoring V X') (a : X ⟶ X')
    (b : X' ⟶ X) : a ≫ u ≫ b ∈ factoring V X := by
  induction hu using AddSubgroup.closure_induction with
  | mem u hu =>
    obtain ⟨i, f, g, rfl⟩ := hu
    exact AddSubgroup.subset_closure ⟨i, a ≫ f, g ≫ b, by simp⟩
  | zero => simp [(factoring V X).zero_mem]
  | add u v _ _ hu hv =>
    rw [Preadditive.add_comp, Preadditive.comp_add]
    exact (factoring V X).add_mem hu hv
  | neg u _ hu =>
    rw [Preadditive.neg_comp, Preadditive.comp_neg]
    exact (factoring V X).neg_mem hu

/-- Members are dominated. -/
theorem id_mem_factoring (i : I) : 𝟙 (V i) ∈ factoring V (V i) :=
  AddSubgroup.subset_closure ⟨i, 𝟙 _, 𝟙 _, by simp⟩

/-- Retracts of dominated objects are dominated. -/
theorem id_mem_factoring_of_retract {X X' : C} (h : 𝟙 X' ∈ factoring V X') (a : X ⟶ X') (b : X' ⟶ X)
    (hab : a ≫ b = 𝟙 X) : 𝟙 X ∈ factoring V X := by
  simpa [hab] using comp_mem_factoring h a b

/-- Direct sums of dominated objects are dominated. -/
theorem id_mem_factoring_of_split {W P Q : C} (h : IsSplit W P Q) (hP : 𝟙 P ∈ factoring V P)
    (hQ : 𝟙 Q ∈ factoring V Q) : 𝟙 W ∈ factoring V W := by
  obtain ⟨i₁, r₁, i₂, r₂, -, -, hW⟩ := h
  rw [← hW]
  refine (factoring V W).add_mem ?_ ?_
  · simpa using comp_mem_factoring hP r₁ i₁
  · simpa using comp_mem_factoring hQ r₂ i₂

variable [MonoidalCategory C] [MonoidalPreadditive C]

/-- If all `V i ⊗ Y` are dominated, then `X ⊗ Y` is dominated whenever `X` is. -/
theorem id_mem_factoring_tensor {X Y : C} (hV : ∀ i, 𝟙 (V i ⊗ Y) ∈ factoring V (V i ⊗ Y))
    (hX : 𝟙 X ∈ factoring V X) : 𝟙 (X ⊗ Y) ∈ factoring V (X ⊗ Y) := by
  have key : ∀ u ∈ factoring V X, u ▷ Y ∈ factoring V (X ⊗ Y) := by
    intro u hu
    induction hu using AddSubgroup.closure_induction with
    | mem u hu =>
      obtain ⟨i, f, g, rfl⟩ := hu
      simpa using comp_mem_factoring (hV i) (f ▷ Y) (g ▷ Y)
    | zero => simp [(factoring V (X ⊗ Y)).zero_mem]
    | add u v _ _ hu hv =>
      rw [MonoidalPreadditive.add_whiskerRight]; exact (factoring V (X ⊗ Y)).add_mem hu hv
    | neg u _ hu =>
      have : (-u) ▷ Y = -(u ▷ Y) := by
        rw [eq_neg_iff_add_eq_zero, ← MonoidalPreadditive.add_whiskerRight, neg_add_cancel,
          MonoidalPreadditive.zero_whiskerRight]
      rw [this]; exact (factoring V (X ⊗ Y)).neg_mem hu
  simpa using key _ hX

end Factoring

variable (R : Type*) [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- **A modular family** in a ribbon category (Turaev, II.1.4). -/
structure IsModularFamily {I : Type*} [Fintype I] [DecidableEq I] (V : I → C) : Prop where
  /-- Every member has only scalar endomorphisms. -/
  simple : ∀ i, Function.Bijective fun r : R => r • 𝟙 (V i)
  /-- The unit is a member. -/
  unit_mem : ∃ i, Nonempty (V i ≅ 𝟙_ C)
  /-- Duals of members are members. -/
  dual_mem : ∀ i, ∃ j, Nonempty (V j ≅ (V i)ᘁ)
  /-- The family dominates the category. -/
  dominates : ∀ X, 𝟙 X ∈ factoring V X
  /-- The matrix of Hopf links is invertible. -/
  nondegenerate : ∃ S W : I → I → R, (∀ i j, sR (V i) (V j) = S i j • 𝟙 (𝟙_ C)) ∧
    ∀ i k, ∑ j, S i j * W j k = if i = k then 1 else 0

variable (C) in
/-- **A modular category**: a ribbon category with a modular family. -/
def IsModularCategory : Prop :=
  ∃ (n : ℕ) (V : Fin n → C), IsModularFamily R V

namespace IsModularFamily

variable {R} {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} (h : IsModularFamily R V)
include h

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- Scalar endomorphisms of the unit determine the scalar. -/
theorem unit_injective : Function.Injective fun r : R => r • 𝟙 (𝟙_ C) := by
  obtain ⟨i, ⟨e⟩⟩ := h.unit_mem
  intro r s hrs
  apply (h.simple i).1
  have hrs : r • 𝟙 (𝟙_ C) = s • 𝟙 (𝟙_ C) := hrs
  have := congrArg (fun f => e.hom ≫ f ≫ e.inv) hrs
  simpa [Linear.smul_comp, Linear.comp_smul] using this

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- The dimension of every member is a scalar. -/
theorem exists_dim (i : I) : ∃ d : R, dimR (V i) = d • 𝟙 (𝟙_ C) := by
  obtain ⟨j, ⟨e⟩⟩ := h.unit_mem
  obtain ⟨d, hd⟩ := (h.simple j).2 (e.hom ≫ dimR (V i) ≫ e.inv)
  refine ⟨d, ?_⟩
  have hd : d • 𝟙 (V j) = e.hom ≫ dimR (V i) ≫ e.inv := hd
  have := congrArg (fun f => e.inv ≫ f ≫ e.hom) hd
  simpa [Linear.smul_comp, Linear.comp_smul] using this.symm

/-- **The dimension of every member is a unit**: the row of `S` at `i` is a multiple of it. -/
theorem isUnit_dim {i : I} {d : R} (hd : dimR (V i) = d • 𝟙 (𝟙_ C)) : IsUnit d := by
  obtain ⟨S, W, hS, hW⟩ := h.nondegenerate
  choose s hs using fun j => (h.simple i).2 (openHopf (V i) (V j))
  have hSd : ∀ j, S i j = d * s j := fun j => by
    apply h.unit_injective
    show S i j • 𝟙 (𝟙_ C) = (d * s j) • 𝟙 (𝟙_ C)
    rw [← hS, sR_eq_smul_dimR (hs j).symm, hd, smul_smul, mul_comm]
  have := hW i i
  rw [if_pos rfl] at this
  refine IsUnit.of_mul_eq_one (a := _) (∑ j, s j * W j i) ?_
  rw [Finset.mul_sum, ← this]
  exact Finset.sum_congr rfl fun j _ => by rw [hSd, mul_assoc]

/-- **Different members have no morphisms between them**: a morphism slides through circles, the
circles act by different scalars, and the inverse of `S` detects the difference. -/
theorem hom_eq_zero {i j : I} (hij : i ≠ j) (f : V i ⟶ V j) : f = 0 := by
  obtain ⟨S, W, hS, hW⟩ := h.nondegenerate
  obtain ⟨di, hdi⟩ := h.exists_dim i
  obtain ⟨dj, hdj⟩ := h.exists_dim j
  choose s hs using fun k => (h.simple i).2 (openHopf (V i) (V k))
  choose t ht using fun k => (h.simple j).2 (openHopf (V j) (V k))
  have hsl : ∀ k, s k • f = t k • f := fun k => by
    have := openHopf_naturality f (V k)
    rw [← hs k, ← ht k] at this
    simpa [Linear.smul_comp, Linear.comp_smul] using this
  have hSi : ∀ k, S i k = di * s k := fun k => by
    apply h.unit_injective
    show S i k • 𝟙 (𝟙_ C) = (di * s k) • 𝟙 (𝟙_ C)
    rw [← hS, sR_eq_smul_dimR (hs k).symm, hdi, smul_smul, mul_comm]
  have hSj : ∀ k, S j k = dj * t k := fun k => by
    apply h.unit_injective
    show S j k • 𝟙 (𝟙_ C) = (dj * t k) • 𝟙 (𝟙_ C)
    rw [← hS, sR_eq_smul_dimR (ht k).symm, hdj, smul_smul, mul_comm]
  have h1 : (∑ k, S i k * W k j) = 0 := by rw [hW, if_neg hij]
  have h2 : (∑ k, S j k * W k j) = 1 := by rw [hW, if_pos rfl]
  have key : ∀ k, dj • (S i k * W k j) • f = di • (S j k * W k j) • f := fun k => by
    rw [hSi, hSj, smul_smul, smul_smul]
    calc _ = (dj * di * W k j) • s k • f := by rw [smul_smul]; congr 1; ring
      _ = (dj * di * W k j) • t k • f := by rw [hsl]
      _ = _ := by rw [smul_smul]; congr 1; ring
  have h3 : dj • (∑ k, S i k * W k j) • f = di • (∑ k, S j k * W k j) • f := by
    rw [Finset.sum_smul, Finset.sum_smul, Finset.smul_sum, Finset.smul_sum]
    exact Finset.sum_congr rfl fun k _ => key k
  rw [h1, h2, zero_smul, smul_zero, one_smul] at h3
  exact ((h.isUnit_dim hdi).smul_eq_zero).1 h3.symm

/-- Members of the family are isomorphic only when they are equal. -/
theorem unique_of_iso [Nontrivial R] {i j : I} (e : V i ≅ V j) : i = j := by
  by_contra hij
  have h0 : 𝟙 (V i) = 0 := by rw [← e.hom_inv_id, h.hom_eq_zero hij e.hom, Limits.zero_comp]
  refine one_ne_zero (α := R) ((h.simple i).1 ?_)
  show (1 : R) • 𝟙 (V i) = (0 : R) • 𝟙 (V i)
  rw [h0, smul_zero, smul_zero]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **Over a local ring the family contains every simple object**: an object with only scalar
endomorphisms is isomorphic to a member. -/
theorem exists_iso_of_simple [IsLocalRing R] {X : C}
    (hX : Function.Bijective fun r : R => r • 𝟙 X) : ∃ i, Nonempty (V i ≅ X) := by
  by_contra hne
  push_neg at hne
  -- the scalars that are not units form an additive subgroup containing every factoring morphism
  have key : ∀ f ∈ factoring V X, ∃ r : R, r ∈ IsLocalRing.maximalIdeal R ∧ f = r • 𝟙 X := by
    intro f hf
    refine AddSubgroup.closure_induction (p := fun f _ => ∃ r : R,
      r ∈ IsLocalRing.maximalIdeal R ∧ f = r • 𝟙 X) ?_ ?_ ?_ ?_ hf
    · rintro _ ⟨i, a, b, rfl⟩
      obtain ⟨r, hr⟩ := hX.2 (a ≫ b)
      have hr : r • 𝟙 X = a ≫ b := hr
      refine ⟨r, ?_, hr.symm⟩
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
      rintro ⟨u, rfl⟩
      obtain ⟨s, hs⟩ := (h.simple i).2 (b ≫ a)
      have hs : s • 𝟙 (V i) = b ≫ a := hs
      -- `b ≫ a = s` and `a ≫ b = u`, so `s` acts on `a` as `u`
      have e1 : s • a = (u : R) • a := by
        calc s • a = a ≫ (s • 𝟙 (V i)) := by rw [Linear.comp_smul, Category.comp_id]
          _ = (a ≫ b) ≫ a := by rw [hs, Category.assoc]
          _ = _ := by rw [← hr, Linear.smul_comp, Category.id_comp]
      have e2 : s = u := hX.1 (by
        show s • 𝟙 X = (u : R) • 𝟙 X
        have : (s * u) • 𝟙 X = ((u : R) * u) • 𝟙 X := by
          rw [mul_smul, mul_smul, hr, ← Linear.smul_comp, e1, Linear.smul_comp]
        have h2 := congrArg (fun f => ((u⁻¹ : Rˣ) : R) • f) this
        simpa [smul_smul, mul_comm, mul_left_comm] using h2)
      refine (hne i).false ⟨b, ((u⁻¹ : Rˣ) : R) • a, ?_, ?_⟩
      · rw [Linear.comp_smul, ← hs, e2, smul_smul, Units.inv_mul, one_smul]
      · rw [Linear.smul_comp, ← hr, smul_smul, Units.inv_mul, one_smul]
    · exact ⟨0, Ideal.zero_mem _, by rw [zero_smul]⟩
    · rintro _ _ _ _ ⟨r, hr, rfl⟩ ⟨s, hs, rfl⟩
      exact ⟨r + s, Ideal.add_mem _ hr hs, by rw [add_smul]⟩
    · rintro _ _ ⟨r, hr, rfl⟩
      exact ⟨-r, neg_mem hr, by rw [neg_smul]⟩
  obtain ⟨r, hr, h1⟩ := key _ (h.dominates X)
  have : r = 1 := hX.1 (by show r • 𝟙 X = (1 : R) • 𝟙 X; rw [one_smul, ← h1])
  exact (IsLocalRing.mem_maximalIdeal r).1 hr (this ▸ isUnit_one)

end IsModularFamily

end MathlibExt
