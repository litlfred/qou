import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic

/-!
# The self-crossing of a charge line is not fixed by the strands of charge 0

`R` is a commutative ring, `C` an `R`-linear braided category whose objects carry a
whole-number charge, added by `⊗` and kept by every morphism. For every unit `u` of `R`
the crossing `u ^ (m * n) • β` and the time `u ^ (n * n) • T` are again a braiding and a
time operator on the same category.  Charge 0 is untouched, so strands of charge 0
keep their crossings; the double braiding of the line changes by `u ^ 2`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace MathlibExt.LineCrossing

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- A charge: added by the tensor product, kept by every morphism. -/
structure Charge (C : Type*) [Category C] [Preadditive C] [MonoidalCategory C] where
  deg : C → ℤ
  deg_tensor : ∀ X Y, deg (X ⊗ Y) = deg X + deg Y
  deg_unit : deg (𝟙_ C) = 0
  hom_zero : ∀ {X Y : C} (f : X ⟶ Y), deg X ≠ deg Y → f = 0

/-- The factor of a crossing of charges `m` and `n`. -/
def fac (u : Rˣ) (n : ℤ) : R := ((u ^ n : Rˣ) : R)

lemma fac_add (u : Rˣ) (m n : ℤ) : fac u (m + n) = fac u m * fac u n := by
  simp [fac, zpow_add]

@[simp] lemma fac_zero (u : Rˣ) : fac u 0 = 1 := by simp [fac]

lemma fac_mul_neg (u : Rˣ) (n : ℤ) : fac u n * fac u (-n) = 1 := by
  rw [← fac_add]; simp

variable (ch : Charge C) (u : Rˣ)

/-- The crossing with the charges' factor. -/
def crossing [BraidedCategory C] (X Y : C) : X ⊗ Y ≅ Y ⊗ X where
  hom := fac u (ch.deg X * ch.deg Y) • (β_ X Y).hom
  inv := fac u (-(ch.deg X * ch.deg Y)) • (β_ X Y).inv
  hom_inv_id := by
    rw [Linear.smul_comp, Linear.comp_smul, smul_smul, fac_mul_neg]; simp
  inv_hom_id := by
    rw [Linear.smul_comp, Linear.comp_smul, smul_smul, mul_comm, fac_mul_neg]; simp

/-- **The rescaled crossing is a braiding**: naturality and both hexagons hold. -/
@[instance_reducible]
def rescaled [BraidedCategory C] : BraidedCategory C where
  braiding := crossing ch u
  braiding_naturality_right X Y Z f := by
    simp only [crossing, Linear.smul_comp, Linear.comp_smul,
      BraidedCategory.braiding_naturality_right]
    by_cases h : ch.deg Y = ch.deg Z
    · rw [h]
    · rw [ch.hom_zero f h]; simp
  braiding_naturality_left {X Y} f Z := by
    simp only [crossing, Linear.smul_comp, Linear.comp_smul,
      BraidedCategory.braiding_naturality_left]
    by_cases h : ch.deg X = ch.deg Y
    · rw [h]
    · rw [ch.hom_zero f h]; simp
  hexagon_forward X Y Z := by
    simp only [crossing, Linear.smul_comp, Linear.comp_smul, ch.deg_tensor, mul_add, fac_add,
      MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, smul_smul,
      BraidedCategory.hexagon_forward]
    rw [mul_comm]
  hexagon_reverse X Y Z := by
    simp only [crossing, Linear.smul_comp, Linear.comp_smul, ch.deg_tensor, add_mul, fac_add,
      MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, smul_smul,
      BraidedCategory.hexagon_reverse]

lemma rescaled_hom [b : BraidedCategory C] (X Y : C) :
    ((rescaled ch u).braiding X Y).hom = fac u (ch.deg X * ch.deg Y) • (b.braiding X Y).hom :=
  rfl

/-- One full turn of `X` around `Y`. -/
def turn (b : BraidedCategory C) (X Y : C) : X ⊗ Y ⟶ X ⊗ Y :=
  (b.braiding X Y).hom ≫ (b.braiding Y X).hom

/-- The full turn changes by `u ^ (2 m n)`. -/
theorem turn_rescaled [b : BraidedCategory C] (X Y : C) :
    turn (rescaled ch u) X Y = fac u (2 * (ch.deg X * ch.deg Y)) • turn b X Y := by
  simp only [turn, rescaled_hom, Linear.smul_comp, Linear.comp_smul, smul_smul, ← fac_add]
  congr 2; ring

/-- **Charge 0 keeps its crossing** with everything, on either side. -/
theorem crossing_of_neutral [b : BraidedCategory C] (X Y : C)
    (h : ch.deg X = 0 ∨ ch.deg Y = 0) :
    ((rescaled ch u).braiding X Y).hom = (b.braiding X Y).hom := by
  rw [rescaled_hom]; rcases h with h | h <;> simp [h]

/-- **The line:** if `L` has charge 1 and full turn `lam`, the new full turn is `u² lam`. -/
theorem turn_line [b : BraidedCategory C] (L : C) (hL : ch.deg L = 1) (lam : R)
    (h : turn b L L = lam • 𝟙 _) :
    turn (rescaled ch u) L L = ((u : R) ^ 2 * lam) • 𝟙 _ := by
  rw [turn_rescaled, h, hL, smul_smul]; congr 1

/-- A time operator: natural, and the turn of a composite is the product of the turns of its
parts with their full turn. -/
structure Time (b : BraidedCategory C) where
  T : ∀ X : C, X ≅ X
  natural : ∀ {X Y : C} (f : X ⟶ Y), f ≫ (T Y).hom = (T X).hom ≫ f
  balance : ∀ X Y : C,
    (T (X ⊗ Y)).hom = ((T X).hom ⊗ₘ (T Y).hom) ≫ turn b X Y

/-- **The rescaled time is a time operator** for the rescaled crossing. -/
def Time.rescaled [b : BraidedCategory C] (t : Time b) : Time (rescaled ch u) where
  T X :=
    { hom := fac u (ch.deg X * ch.deg X) • (t.T X).hom
      inv := fac u (-(ch.deg X * ch.deg X)) • (t.T X).inv
      hom_inv_id := by
        rw [Linear.smul_comp, Linear.comp_smul, smul_smul, fac_mul_neg]; simp
      inv_hom_id := by
        rw [Linear.smul_comp, Linear.comp_smul, smul_smul, mul_comm, fac_mul_neg]; simp }
  natural {X Y} f := by
    simp only [Linear.smul_comp, Linear.comp_smul, t.natural]
    by_cases h : ch.deg X = ch.deg Y
    · rw [h]
    · rw [ch.hom_zero f h]; simp
  balance X Y := by
    rw [turn_rescaled]
    simp only [t.balance, MonoidalCategory.tensorHom_def, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, smul_smul,
      ← fac_add, ch.deg_tensor]
    congr 2; ring

/-- **Duals keep their time:** if the time of `D` is the transpose of the time of `X` and `D` has the
opposite charge, the same holds for the rescaled times. -/
theorem time_dual [b : BraidedCategory C] (t : Time b) (X : C) [HasRightDual X]
    (hd : ch.deg (Xᘁ) = -ch.deg X)
    (h : (t.T (Xᘁ)).hom = rightAdjointMate (t.T X).hom) :
    ((t.rescaled ch u).T (Xᘁ)).hom = rightAdjointMate ((t.rescaled ch u).T X).hom := by
  simp only [Time.rescaled, h, hd, neg_mul_neg, rightAdjointMate,
    MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
    Linear.smul_comp, Linear.comp_smul]

/-- Time of a neutral object, such as a product of charges that add to zero, is unchanged. -/
theorem time_neutral [b : BraidedCategory C] (t : Time b) (X : C) (h : ch.deg X = 0) :
    ((t.rescaled ch u).T X).hom = (t.T X).hom := by
  simp [Time.rescaled, h]

omit [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **Why morphisms keep the charge.** If a full turn around the line multiplies `X` by `a` and
`Y` by `b` and `a - b` cancels on the morphisms, every morphism `X ⟶ Y` is zero. `F` is
the turn, natural in the object. -/
theorem hom_zero_of_turn (F : ∀ X : C, X ⟶ X)
    (nat : ∀ {X Y : C} (f : X ⟶ Y), f ≫ F Y = F X ≫ f) {X Y : C} (a b : R)
    (hX : F X = a • 𝟙 X) (hY : F Y = b • 𝟙 Y)
    (canc : ∀ g : X ⟶ Y, (a - b) • g = 0 → g = 0) (f : X ⟶ Y) : f = 0 := by
  apply canc
  have := nat f
  rw [hX, hY] at this
  simp only [Linear.comp_smul, Linear.smul_comp, Category.comp_id, Category.id_comp] at this
  rw [sub_smul, this, sub_self]

/-- **Same q, two lines, over ℚ.** 4 and 9 are full turns that are not roots of unity, and
`9 = (3/2)² · 4`. -/
theorem two_values :
    (∀ n : ℕ, 1 ≤ n → (4 : ℚ) ^ n ≠ 1) ∧ (∀ n : ℕ, 1 ≤ n → (9 : ℚ) ^ n ≠ 1) ∧
      (9 : ℚ) = (3 / 2) ^ 2 * 4 :=
  ⟨fun n hn => (one_lt_pow₀ (by norm_num) (by omega)).ne',
   fun n hn => (one_lt_pow₀ (by norm_num) (by omega)).ne', by norm_num⟩

/-- **The extra premise that would tie them.** Write `q = s⁶`. With charges `3k` and `-2k`, the
antisymmetric pair of charged `V` strands crosses by `-s⁻⁹u^(9k²)` and that of charged `W`
strands by `-s⁻⁸u^(4k²)`. They are equal exactly when `u^(5k²) = s`. -/
theorem one_channel_iff (s u : Rˣ) (k : ℤ) :
    -(s ^ (-9 : ℤ) * u ^ (9 * k ^ 2)) = -(s ^ (-8 : ℤ) * u ^ (4 * k ^ 2)) ↔
      u ^ (5 * k ^ 2) = s := by
  rw [neg_inj]
  have e1 : s ^ (-8 : ℤ) = s ^ (-9 : ℤ) * s := by rw [← zpow_add_one]; norm_num
  have e2 : u ^ (9 * k ^ 2) = u ^ (5 * k ^ 2) * u ^ (4 * k ^ 2) := by
    rw [← zpow_add]; congr 1; ring
  rw [e1, e2, mul_assoc, mul_right_inj, mul_left_inj]

/-- Then the line's full turn `lam = u²` satisfies `lam^(15k²) = q`. -/
theorem one_channel_line (s u : Rˣ) (k : ℤ) (h : u ^ (5 * k ^ 2) = s) :
    (u ^ 2) ^ (15 * k ^ 2) = s ^ 6 := by
  rw [← h, ← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul]; congr 1; push_cast; ring

end MathlibExt.LineCrossing

