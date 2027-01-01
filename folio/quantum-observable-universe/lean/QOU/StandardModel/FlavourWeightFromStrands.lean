import MathlibExt.FillEmpty
import MathlibExt.StrandWeights

/-!
# QOU.StandardModel.FlavourWeightFromStrands

The instance of `MathlibExt.StrandWeights` and `MathlibExt.FillEmpty` for the Standard Model (`def:standard-model`, **S1**):
strands `W` of degree 3 and `V` of degree 2, one line `L`, and the exterior states of `W ⊗ L^x ⊕ V ⊗ L^y`. A state `s` has `i`
elements on `W` and `j` on `V`.

General statements, read at the degrees 3 and 2:

* `matter_dual_antimatter_iff`: the even states are dual to the odd states exactly if `3 x + 2 y = 0`. It uses that
  `3 + 2` is odd.
* `full_pair_ne_vacuum`: for `3 x + 2 y = 0` and `(x, y) ≠ 0` the full state of `V` has not the charge of the empty one.

Statements that use the degree 2 of `V`. The states of `V` are `0` (up) and `1` (down), `n₀` and `n₁` are their occupations, and `f` is
the flavour weight:

* `flavour_eq`: `2 f = 2 n₀ - 1` is `(n₀ - n₁) + (j - 1)`. So `f` is the weak isospin for `j = 1` and `(j - 1)/2` for `j = 0, 2`.
* `flavour_odd`: `(j - 1)` is the weight `H` of `FillEmpty.weight_two`, which is the number of particles minus one only for degree 2.

Statements that also use the degree 3 of `W`, with `x = -2 m`, `y = 3 m`:

* `charge_eq_flavour_add`: twice the charge `Y + T₃`, in units with `6 m` for one, is `2 f + (1 - 2 i / 3)`. The equation is written
  without fractions. The second part depends on `i` only: it is `B - L`.
* `rest_values`: three times `B - L` is `3, 1, -1, -3` for `i = 0, 1, 2, 3`.

**Ground ring**: `ℤ`. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.FlavourWeightFromStrands

open Finset MathlibExt.ExteriorWeights MathlibExt.StrandWeights

/-- The degrees of `W` and of `V`. -/
def deg : Fin 2 → ℕ := ![3, 2]

/-- The charges of `W` and of `V`. -/
def chg (x y : ℤ) : Fin 2 → ℤ := ![x, y]

/-- The states `0` (up) and `1` (down) of `V`. -/
def up : Single deg := ⟨1, (0 : Fin 2)⟩
def down : Single deg := ⟨1, (1 : Fin 2)⟩

/-- **Matter is dual to antimatter exactly if `3 x + 2 y = 0`.** -/
theorem matter_dual_antimatter_iff (x y : ℤ) :
    (evens (single deg (chg x y))).map Neg.neg = odds (single deg (chg x y)) ↔ 3 * x + 2 * y = 0 := by
  rw [even_dual_odd_iff _ _ (by intro i; fin_cases i <;> simp [deg])]
  have h1 : ∑ i, deg i = 5 := by decide
  have h2 : ∑ i, (deg i : ℤ) * chg x y i = 3 * x + 2 * y := by simp [Fin.sum_univ_two, deg, chg]
  rw [h1, h2]
  exact and_iff_right (by decide)

/-- **The full state of `V` has not the charge of the empty state.** -/
theorem full_pair_ne_vacuum {x y : ℤ} (h0 : x ≠ 0 ∨ y ≠ 0) (h : 3 * x + 2 * y = 0) : 2 * y ≠ 0 := by omega

/-- The level of `V` is `n₀ + n₁`. -/
theorem level_pair (s : Finset (Single deg)) : (level deg s 1 : ℤ) = occ deg s up + occ deg s down := by
  have : s.filter (fun p => p.1 = 1) = ({up, down} : Finset (Single deg)).filter (· ∈ s) := by
    ext ⟨i, a⟩
    simp only [mem_filter, mem_insert, mem_singleton]
    constructor
    · rintro ⟨hs, hi⟩
      obtain rfl : i = 1 := hi
      refine ⟨?_, hs⟩
      have : ∀ a : Fin 2, a = 0 ∨ a = 1 := by decide
      rcases this a with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro ⟨h | h, hs⟩
      · exact ⟨hs, congrArg Sigma.fst h⟩
      · exact ⟨hs, congrArg Sigma.fst h⟩
  have hne : up ≠ down := by decide
  rw [level, this, card_filter, sum_pair hne, occ, occ]
  push_cast
  rfl

/-- **The flavour weight**: `2 n₀ - 1` is `n₀ - n₁` plus `j - 1`. -/
theorem flavour_eq (s : Finset (Single deg)) :
    2 * occ deg s up - 1 = (occ deg s up - occ deg s down) + (level deg s 1 - 1) := by
  rw [level_pair]; ring

/-- **Charge is flavour weight plus half of `B - L`.** The left side is `2 (Y + T₃)` in units with `6 m` for one. -/
theorem charge_eq_flavour_add (m : ℤ) (s : Finset (Single deg)) :
    2 * ((wt (single deg (chg (-2 * m) (3 * m))) s).2 + 3 * m * (occ deg s up - occ deg s down)) =
      6 * m * (2 * occ deg s up - 1) + 2 * m * (3 - 2 * level deg s 0) := by
  rw [charge_wt, Fin.sum_univ_two, level_pair]
  have h0 : chg (-2 * m) (3 * m) 0 = -2 * m := rfl
  have h1 : chg (-2 * m) (3 * m) 1 = 3 * m := rfl
  rw [h0, h1]
  ring

/-- Three times `B - L` on the levels of `W`. -/
theorem rest_values : (3 - 2 * 0 = (3 : ℤ)) ∧ (3 - 2 * 1 = (1 : ℤ)) ∧ (3 - 2 * 2 = (-1 : ℤ)) ∧ (3 - 2 * 3 = (-3 : ℤ)) := by decide

/-- For degree two the operator `H` of the pair is the number of particles minus one. -/
theorem flavour_odd {A : Type*} [Ring A] {c d : Fin 2 → A} (h : MathlibExt.FillEmpty.Fermi c d) :
    MathlibExt.FillEmpty.weight c d = c 0 * d 0 + c 1 * d 1 - 1 := h.weight_two

/-- **The flavour weight of the sixteen states** (`cor:sm-flavour-weight`). The second part is multiplied by `12 m`: with
`Y = charge / (6 m)` and `T₃ = (n₀ - n₁) / 2` it says `Y + T₃ = (n₀ - 1/2) + (1 - 2 i / 3) / 2`. -/
theorem flavour_weight_from_strands :
    (∀ x y : ℤ, (evens (single deg (chg x y))).map Neg.neg = odds (single deg (chg x y)) ↔ 3 * x + 2 * y = 0) ∧
    ∀ (m : ℤ) (s : Finset (Single deg)),
      2 * ((wt (single deg (chg (-2 * m) (3 * m))) s).2 + 3 * m * (occ deg s up - occ deg s down)) =
        6 * m * (2 * occ deg s up - 1) + 2 * m * (3 - 2 * level deg s 0) :=
  ⟨matter_dual_antimatter_iff, charge_eq_flavour_add⟩

end QOU.StandardModel.FlavourWeightFromStrands
