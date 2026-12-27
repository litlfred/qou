/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Preadditive

/-!
# A Hecke self-braiding leaves no room for internal parts

If an object `X` of a braided, `R`-linear monoidal category braids with itself by a Hecke
symmetry, `β² = s • β + 𝟙` with `s` a unit (for `s = q - q⁻¹` this is `(β - q)(β + q⁻¹) = 0`),
then every idempotent `e` of `X` has `e ⊗ (𝟙 - e) = 0`.

Proof: put `P = e ⊗ (𝟙 - e)` and `Q = (𝟙 - e) ⊗ e`. Naturality of the braiding gives
`P ≫ β = β ≫ Q` and `Q ≫ β = β ≫ P`, so `P ≫ β ≫ β ≫ Q = β ≫ β ≫ P ≫ Q = 0`, since
`P ≫ Q = (e ≫ (𝟙 - e)) ⊗ ((𝟙 - e) ≫ e) = 0`. The Hecke relation turns the same composite into
`s • (β ≫ Q)`, so `β ≫ Q = 0`, and `Q = 0` because `β` is an isomorphism. Swapping `e` and
`𝟙 - e` gives `P = 0`.

Read with a faithful monoidal fibre into free modules over a domain, `e ⊗ (𝟙 - e) = 0` forces
`e = 0` or `e = 𝟙`: the object has no non-trivial direct-sum decomposition. This is the
idempotent half of named choice N68 (`conj:fundamental-object-simple`), derived from a Hecke
self-braiding; the existence witness of `prop:quantum-observable-universe-exists` escapes it
because its braiding on `V ⊗ V` has the extra eigenvalue `+q⁻¹` and is not Hecke.

The same argument with `P = n ⊗ 𝟙`, `Q = 𝟙 ⊗ n` shows `n ≫ n = 0 → n ⊗ n = 0`
(`tensor_self_eq_zero_of_sq_zero`). So in a braided monoidal category with no tensor zero divisors,
H leaves `End(X)` with no nontrivial idempotent and no nonzero nilpotent
(`idempotent_trivial_and_sq_zero_trivial`); for a finite-dimensional `End(X)` over an algebraically
closed field that is `End(X) = K·𝟙`, all of N68 (the last step, a reduced algebra without
nontrivial idempotents being a division algebra, is cited, not formalised here).

Generic commutative ring, no `q` value, no reals, no measured input.

-- Ref: [kassel1995] Kassel, Quantum Groups (Springer GTM 155), Ch. XIII (braided categories)
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace QOU.BraidsAndKnots.HeckeSelfBraiding

universe v u w

variable {R : Type w} [CommRing R]
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C]

/-- The Hecke relation on the self-braiding of `X`, with parameter `s`. -/
def IsHeckeSelfBraiding (X : C) (s : R) : Prop :=
  (β_ X X).hom ≫ (β_ X X).hom = s • (β_ X X).hom + 𝟙 (X ⊗ X)

omit [BraidedCategory C] in
lemma tensor_complement_comp {X : C} {e : X ⟶ X} (he : e ≫ e = e) :
    (e ⊗ₘ (𝟙 X - e)) ≫ ((𝟙 X - e) ⊗ₘ e) = 0 := by
  rw [tensorHom_comp_tensorHom]
  have : e ≫ (𝟙 X - e) = 0 := by
    rw [Preadditive.comp_sub, he, Category.comp_id, sub_self]
  rw [this, MonoidalPreadditive.zero_tensor]

omit [MonoidalCategory C] [MonoidalPreadditive C] [BraidedCategory C] in
lemma one_sub_idem {X : C} {e : X ⟶ X} (he : e ≫ e = e) :
    (𝟙 X - e) ≫ (𝟙 X - e) = 𝟙 X - e := by
  rw [Preadditive.sub_comp, Preadditive.comp_sub, Preadditive.comp_sub, Category.id_comp,
    Category.id_comp, Category.comp_id, he]
  abel

/-- **A Hecke self-braiding kills the cross term of an idempotent**:
`(𝟙 - e) ⊗ e = 0` for every idempotent `e` of `X`. -/
theorem complement_tensor_eq_zero {X : C} {s : R} (hs : IsUnit s)
    (hH : IsHeckeSelfBraiding X s) {e : X ⟶ X} (he : e ≫ e = e) :
    (𝟙 X - e) ⊗ₘ e = 0 := by
  set P := e ⊗ₘ (𝟙 X - e) with hPdef
  set Q := (𝟙 X - e) ⊗ₘ e with hQdef
  set b := (β_ X X).hom with hb
  have hP : P ≫ b = b ≫ Q := BraidedCategory.braiding_naturality _ _
  have hQ : Q ≫ b = b ≫ P := BraidedCategory.braiding_naturality _ _
  have hPQ : P ≫ Q = 0 := tensor_complement_comp he
  have hQQ : Q ≫ Q = Q := by
    rw [hQdef, tensorHom_comp_tensorHom, one_sub_idem he, he]
  -- `P ≫ b ≫ b ≫ Q = b ≫ b ≫ P ≫ Q = 0`
  have h0 : P ≫ (b ≫ b) ≫ Q = 0 := by
    calc P ≫ (b ≫ b) ≫ Q = ((P ≫ b) ≫ b) ≫ Q := by simp only [Category.assoc]
      _ = ((b ≫ Q) ≫ b) ≫ Q := by rw [hP]
      _ = (b ≫ (Q ≫ b)) ≫ Q := by simp only [Category.assoc]
      _ = (b ≫ (b ≫ P)) ≫ Q := by rw [hQ]
      _ = b ≫ b ≫ (P ≫ Q) := by simp only [Category.assoc]
      _ = 0 := by rw [hPQ]; simp
  -- by the Hecke relation the same composite is `s • (b ≫ Q)`
  have h1 : P ≫ (b ≫ b) ≫ Q = s • (b ≫ Q) := by
    have hH' : b ≫ b = s • b + 𝟙 (X ⊗ X) := hH
    rw [hH', Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
      Category.id_comp, hPQ, add_zero, ← Category.assoc, hP, Category.assoc, hQQ]
  have h2 : s • (b ≫ Q) = 0 := h1 ▸ h0
  have h3 : b ≫ Q = 0 := by
    obtain ⟨t, rfl⟩ := hs
    have := congrArg (fun x => (↑t⁻¹ : R) • x) h2
    simpa [smul_smul] using this
  calc Q = (β_ X X).inv ≫ (b ≫ Q) := by rw [hb]; simp
    _ = 0 := by rw [h3]; simp

/-- Swapping `e` and `𝟙 - e`: also `e ⊗ (𝟙 - e) = 0`. -/
theorem tensor_complement_eq_zero {X : C} {s : R} (hs : IsUnit s)
    (hH : IsHeckeSelfBraiding X s) {e : X ⟶ X} (he : e ≫ e = e) :
    e ⊗ₘ (𝟙 X - e) = 0 := by
  have h := complement_tensor_eq_zero hs hH (one_sub_idem he)
  simpa using h

/-- **A Hecke self-braiding kills the square of a square-zero endomorphism**: if `n ≫ n = 0` then
`n ⊗ n = 0`.

Proof: with `P = n ⊗ 𝟙` and `Q = 𝟙 ⊗ n`, naturality gives `P ≫ β = β ≫ Q` and `Q ≫ β = β ≫ P`,
so `P ≫ β ≫ β ≫ P = β ≫ β ≫ (P ≫ P) = 0`. The Hecke relation makes the same composite
`s • (P ≫ β ≫ P) + P ≫ P = s • (β ≫ Q ≫ P) = s • (β ≫ (n ⊗ n))`, hence `n ⊗ n = 0`. -/
theorem tensor_self_eq_zero_of_sq_zero {X : C} {s : R} (hs : IsUnit s)
    (hH : IsHeckeSelfBraiding X s) {n : X ⟶ X} (hn : n ≫ n = 0) :
    n ⊗ₘ n = 0 := by
  set P := n ⊗ₘ 𝟙 X with hPdef
  set Q := 𝟙 X ⊗ₘ n with hQdef
  set b := (β_ X X).hom with hb
  have hP : P ≫ b = b ≫ Q := BraidedCategory.braiding_naturality _ _
  have hQ : Q ≫ b = b ≫ P := BraidedCategory.braiding_naturality _ _
  have hPP : P ≫ P = 0 := by
    rw [hPdef, tensorHom_comp_tensorHom, hn, Category.comp_id, MonoidalPreadditive.zero_tensor]
  have hQP : Q ≫ P = n ⊗ₘ n := by
    rw [hQdef, hPdef, tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id]
  have h0 : P ≫ (b ≫ b) ≫ P = 0 := by
    calc P ≫ (b ≫ b) ≫ P = ((P ≫ b) ≫ b) ≫ P := by simp only [Category.assoc]
      _ = ((b ≫ Q) ≫ b) ≫ P := by rw [hP]
      _ = (b ≫ (Q ≫ b)) ≫ P := by simp only [Category.assoc]
      _ = (b ≫ (b ≫ P)) ≫ P := by rw [hQ]
      _ = b ≫ b ≫ (P ≫ P) := by simp only [Category.assoc]
      _ = 0 := by rw [hPP]; simp
  have h1 : P ≫ (b ≫ b) ≫ P = s • (b ≫ (n ⊗ₘ n)) := by
    have hH' : b ≫ b = s • b + 𝟙 (X ⊗ X) := hH
    rw [hH', Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
      Category.id_comp, hPP, add_zero, ← Category.assoc, hP, Category.assoc, hQP]
  have h2 : s • (b ≫ (n ⊗ₘ n)) = 0 := h1 ▸ h0
  have h3 : b ≫ (n ⊗ₘ n) = 0 := by
    obtain ⟨t, rfl⟩ := hs
    have := congrArg (fun x => (↑t⁻¹ : R) • x) h2
    simpa [smul_smul] using this
  calc n ⊗ₘ n = (β_ X X).inv ≫ (b ≫ (n ⊗ₘ n)) := by rw [hb]; simp
    _ = 0 := by rw [h3]; simp

/-- A braided monoidal category has **no tensor zero divisors** when `f ⊗ g = 0` forces `f = 0` or
`g = 0`. (Every category with a faithful monoidal functor to vector spaces over a field has it:
the Kronecker product of two nonzero matrices is nonzero.) -/
def NoTensorZeroDivisors (C : Type u) [Category.{v} C] [Preadditive C] [MonoidalCategory C] :
    Prop :=
  ∀ {W X Y Z : C} (f : W ⟶ X) (g : Y ⟶ Z), f ⊗ₘ g = 0 → f = 0 ∨ g = 0

/-- **Under H and with no tensor zero divisors, `End(X)` has no nontrivial idempotent and no
nonzero square-zero element.** Over an algebraically closed field with `End(X)` finite
dimensional this is `End(X) = K·𝟙` (a reduced algebra without nontrivial idempotents is a division
algebra). -/
theorem idempotent_trivial_and_sq_zero_trivial (hC : NoTensorZeroDivisors C) {X : C} {s : R}
    (hs : IsUnit s) (hH : IsHeckeSelfBraiding X s) :
    (∀ e : X ⟶ X, e ≫ e = e → e = 0 ∨ e = 𝟙 X) ∧ (∀ n : X ⟶ X, n ≫ n = 0 → n = 0) := by
  refine ⟨fun e he => ?_, fun n hn => ?_⟩
  · rcases hC _ _ (tensor_complement_eq_zero hs hH he) with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h).symm
  · rcases hC _ _ (tensor_self_eq_zero_of_sq_zero hs hH hn) with h | h <;> exact h

omit [MonoidalPreadditive C] in
/-- **The Hecke square identity.** Under a Hecke self-braiding with unit parameter, every
endomorphism `f` of `X` satisfies `f ⊗ f = (f ≫ f) ⊗ 𝟙`.

Proof: with `P = f ⊗ 𝟙`, `Q = 𝟙 ⊗ f`, naturality gives `P ≫ β = β ≫ Q`, `Q ≫ β = β ≫ P`, so
`P ≫ β² ≫ P = β² ≫ P ≫ P`. Expanding `β² = s β + 𝟙` on both sides leaves
`s • (β ≫ Q ≫ P) = s • (β ≫ P ≫ P)`, and `Q ≫ P = f ⊗ f`, `P ≫ P = (f ≫ f) ⊗ 𝟙`.
It contains the idempotent and nilpotent lemmas above as special cases. -/
theorem tensor_self_eq_sq_tensor_id {X : C} {s : R} (hs : IsUnit s)
    (hH : IsHeckeSelfBraiding X s) (f : X ⟶ X) :
    f ⊗ₘ f = (f ≫ f) ⊗ₘ 𝟙 X := by
  set P := f ⊗ₘ 𝟙 X with hPdef
  set Q := 𝟙 X ⊗ₘ f with hQdef
  set b := (β_ X X).hom with hb
  have hP : P ≫ b = b ≫ Q := BraidedCategory.braiding_naturality _ _
  have hQ : Q ≫ b = b ≫ P := BraidedCategory.braiding_naturality _ _
  have hPP : P ≫ P = (f ≫ f) ⊗ₘ 𝟙 X := by
    rw [hPdef, tensorHom_comp_tensorHom, Category.comp_id]
  have hQP : Q ≫ P = f ⊗ₘ f := by
    rw [hQdef, hPdef, tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id]
  have hH' : b ≫ b = s • b + 𝟙 (X ⊗ X) := hH
  have hswap : P ≫ (b ≫ b) ≫ P = (b ≫ b) ≫ (P ≫ P) := by
    calc P ≫ (b ≫ b) ≫ P = ((P ≫ b) ≫ b) ≫ P := by simp only [Category.assoc]
      _ = ((b ≫ Q) ≫ b) ≫ P := by rw [hP]
      _ = (b ≫ (Q ≫ b)) ≫ P := by simp only [Category.assoc]
      _ = (b ≫ (b ≫ P)) ≫ P := by rw [hQ]
      _ = (b ≫ b) ≫ (P ≫ P) := by simp only [Category.assoc]
  have hL : P ≫ (b ≫ b) ≫ P = s • (b ≫ (f ⊗ₘ f)) + (f ≫ f) ⊗ₘ 𝟙 X := by
    rw [hH', Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
      Category.id_comp, hPP, ← Category.assoc, hP, Category.assoc, hQP]
  have hR : (b ≫ b) ≫ (P ≫ P) = s • (b ≫ ((f ≫ f) ⊗ₘ 𝟙 X)) + (f ≫ f) ⊗ₘ 𝟙 X := by
    rw [hH', Preadditive.add_comp, Linear.smul_comp, Category.id_comp, hPP]
  have h2 : s • (b ≫ (f ⊗ₘ f)) = s • (b ≫ ((f ≫ f) ⊗ₘ 𝟙 X)) := by
    have := hL.symm.trans (hswap.trans hR)
    exact add_right_cancel this
  have h3 : b ≫ (f ⊗ₘ f) = b ≫ ((f ≫ f) ⊗ₘ 𝟙 X) := by
    obtain ⟨t, rfl⟩ := hs
    have := congrArg (fun x => (↑t⁻¹ : R) • x) h2
    simpa [smul_smul] using this
  calc f ⊗ₘ f = (β_ X X).inv ≫ (b ≫ (f ⊗ₘ f)) := by rw [hb]; simp
    _ = (β_ X X).inv ≫ (b ≫ ((f ≫ f) ⊗ₘ 𝟙 X)) := by rw [h3]
    _ = (f ≫ f) ⊗ₘ 𝟙 X := by rw [hb]; simp

end QOU.BraidsAndKnots.HeckeSelfBraiding
