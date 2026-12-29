/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusRowEigen

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The row idempotents form a tower for both signs of the crossing

For an object `E` with the Homfly skein relation, the images `row h H n` of the row idempotents satisfy
the hypotheses of `AnnulusRowEigen` for `β⁻¹` with the factor `s⁻¹` (`Tower.ofNeg`) and for `β` with
the factor `s` (`Tower.ofPos`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton

universe r v w

variable {R : Type r} [CommRing R] {s u : R}

theorem Gam_mul {A : Type*} [Ring A] [Algebra R A] {g : ℕ → A} (n : ℕ) : ∀ (k : ℕ) (h : A),
    (∀ j, k ≤ j → j < k + n → g j * h = u • h) → Gam u g k n * h = cc u (n + 1) • h := by
  induction n with
  | zero => intro k h _; simp [Gam, cc]
  | succ n ih =>
    intro k h hh
    rw [Gam, add_mul, one_mul, smul_mul_assoc, mul_assoc, hh k le_rfl (by omega), mul_smul_comm,
      ih (k + 1) h (fun j h1 h2 => hh j (by omega) (by omega))]
    simp only [cc]
    module

variable {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

variable {E : C} {H : ∀ n, Hecke R s u n}

/-- the row idempotents as morphisms -/
noncomputable def rowM (h : Skein s u E) (H : ∀ n, Hecke R s u n) (n : ℕ) : tpow E n ⟶ tpow E n :=
  (row h H n).asHom

theorem rowM_zero (h : Skein s u E) : rowM h H 0 = 𝟙 _ := rfl

/-- the tower of the inverse braiding -/
theorem Tower.ofNeg (h : Skein s u E) (hH : RowIdempotents R s u h.su H) :
    Nonempty (Tower (R := R) E (β_ E E).inv u (rowM h H)) :=
  ⟨{ g := h.neg
     cross := ⟨h.neg_zero, h.neg_succ⟩
     up := fun n => congrArg End.asHom (cc_row h hH n)
     left := fun n => congrArg End.asHom (mul_Gam n 0 _ fun j _ hj => row_mul_neg h hH n j (by omega))
     right := fun n => congrArg End.asHom (Gam_mul n 0 _ fun j _ hj => neg_mul_row h hH n j (by omega))
     abs := fun n i hi => congrArg End.asHom (neg_mul_row h hH n i hi) }⟩

/-- the positive crossings, extended by `0` -/
def posN (h : Skein s u E) (n i : ℕ) : End (tpow E (n + 1)) :=
  if hi : i < n then h.pos n ⟨i, hi⟩ else 0

theorem posN_eq (h : Skein s u E) {n i : ℕ} (hi : i < n) :
    posN h n i = h.neg n i + (s - u) • 1 := by rw [posN, dif_pos hi, pos_eq h n i hi]

theorem posN_isNeg (h : Skein s u E) (n : ℕ) : Neg u s n (posN h n) where
  su := by rw [mul_comm, h.su]
  sq i hi := by
    rw [posN, dif_pos hi, h.pos_sq]; module
  braid i hi := by
    rw [posN, posN, dif_pos (by omega : i < n), dif_pos hi]
    exact h.pos_braid n ⟨i, by omega⟩ hi
  comm i j h1 h2 := by
    rw [posN, posN, dif_pos (by omega : i < n), dif_pos h2]
    exact (h.pos_comm n ⟨j, h2⟩ ⟨i, by omega⟩ h1).symm

theorem posN_mul_row (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n i : ℕ) (hi : i < n) :
    posN h n i * row h H (n + 1) = s • row h H (n + 1) := by
  rw [posN_eq h hi, add_mul, neg_mul_row h hH n i hi, smul_mul_assoc, one_mul]; module

theorem row_mul_posN (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n i : ℕ) (hi : i < n) :
    row h H (n + 1) * posN h n i = s • row h H (n + 1) := by
  rw [posN_eq h hi, mul_add, row_mul_neg h hH n i hi, mul_smul_comm, mul_one]; module

/-- the recursion for the row idempotents with positive crossings -/
theorem cc_row_pos (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n : ℕ) :
    Gam s (posN h n) 0 n * sh (R := R) E n (row h H n) = cc s (n + 1) • row h H (n + 1) := by
  have e1 := act_mul h n (Gam s (posN h n) 0 n * sh (R := R) E n (row h H n))
    (fun i hi => by
      have := (posN_isNeg h n).eig n 0 (sh (R := R) E n (row h H n)) (by omega)
        (fun j h1 h2 => by
          rw [posN_eq h (by omega : j < n), add_mul, neg_mul_sh_row h hH n j h1 (by omega),
            smul_mul_assoc, one_mul]
          module) i (by omega) (by omega)
      rw [posN_eq h hi, add_mul, smul_mul_assoc, one_mul] at this
      rw [eq_sub_of_add_eq this]; module) (H n)
  rw [hH.char_eq, one_smul] at e1
  rw [← e1, ← mul_assoc]
  change row h H (n + 1) * _ * _ = _
  rw [mul_Gam n 0 _ (fun j _ h2 => row_mul_posN h hH n j (by omega)), smul_mul_assoc,
    row_mul_sh_row h hH]

/-- the tower of the braiding -/
theorem Tower.ofPos (h : Skein s u E) (hH : RowIdempotents R s u h.su H) :
    Nonempty (Tower (R := R) E (β_ E E).hom s (rowM h H)) :=
  ⟨{ g := posN h
     cross := ⟨fun n => by rw [posN, dif_pos (Nat.succ_pos n)]; rfl, fun n i => by
       by_cases hi : i < n
       · rw [posN_eq h hi, posN_eq h (Nat.succ_lt_succ hi), h.neg_succ (R := R), map_add, map_smul, map_one]
       · rw [posN, posN, dif_neg hi, dif_neg (by omega), map_zero]⟩
     up := fun n => congrArg End.asHom (cc_row_pos h hH n)
     left := fun n => congrArg End.asHom (mul_Gam n 0 _ fun j _ hj => row_mul_posN h hH n j (by omega))
     right := fun n => congrArg End.asHom (Gam_mul n 0 _ fun j _ hj => posN_mul_row h hH n j (by omega))
     abs := fun n i hi => congrArg End.asHom (posN_mul_row h hH n i hi) }⟩

end QOU.OrientedSkein.AnnulusRow
