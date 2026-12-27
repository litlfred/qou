import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two scalings of the colour singlet differ by one factor for each baryon

`S` is a vector on which every letter `g i` acts by the scalar `x i`, and `t` is a linear closure.
The weight of a word `β` in the scaling `u` is `t (β (u S))`. -/

namespace QOU.PreTranscription.T2BaryonFactor

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A word acts on the singlet by the product of the scalars of its letters. -/
theorem word_acts (g : ι → A) (x : ι → R) (S : A) (h : ∀ i, g i * S = x i • S) (β : List ι) :
    (β.map g).prod * S = (β.map x).prod • S := by
  induction β with
  | nil => simp
  | cons i β ih => simp only [List.map_cons, List.prod_cons, mul_assoc, ih, mul_smul_comm, h,
      smul_smul, mul_comm]

/-- The weight in the scaling `u` is `u t(S)` times the weight of the letters, for every word. -/
theorem weight_eq (g : ι → A) (x : ι → R) (S : A) (h : ∀ i, g i * S = x i • S) (t : A →+ R)
    (ht : ∀ (r : R) a, t (r • a) = r * t a) (u : R) (β : List ι) :
    t ((β.map g).prod * (u • S)) = (u * t S) * (β.map x).prod := by
  rw [mul_smul_comm, word_acts g x S h, ht, ht]; ring

/-- A constant `k` times the letter weight is multiplicative on words exactly when `k * k = k`; for
a regular `k` this means `k = 1`. -/
theorem multiplicative_iff (x : ι → R) (k : R) (hk : IsLeftRegular k) :
    (∀ β γ : List ι, k * ((β ++ γ).map x).prod = (k * (β.map x).prod) * (k * (γ.map x).prod)) ↔
      k = 1 := by
  constructor
  · intro h
    have := h [] []
    simp only [List.append_nil, List.map_nil, List.prod_nil, mul_one] at this
    exact (hk (by simpa using this)).symm
  · rintro rfl β γ; simp

/-- The self-scalar of the singlet is greater than `1`. -/
theorem one_lt_selfScalar [LinearOrder R] [IsStrictOrderedRing R] {p : R} (hp : 0 < p) :
    1 < (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4) := by
  have : 0 < p ^ 2 := by positivity
  have h4 : 0 < p ^ 4 := by positivity
  nlinarith [mul_pos this this, mul_pos this h4]

/-- `n` baryons with `k` each and words `β j`: the total is `k ^ n` times the letter weights, so a
bound and a free arrangement of the same number of baryons carry the same factor. -/
theorem baryons (x : ι → R) (k : R) (βs : List (List ι)) :
    (βs.map fun β => k * (β.map x).prod).prod = k ^ βs.length * (βs.flatten.map x).prod := by
  induction βs with
  | nil => simp
  | cons β βs ih => simp only [List.map_cons, List.prod_cons, ih, List.length_cons,
      List.flatten_cons, List.map_append, List.prod_append]; ring

/-- The colour weight of every word is one constant times the product of its crossing values; that
constant is `1` exactly when the weight is multiplicative; `n` baryons carry its `n`-th power; and
the self-scalar of the singlet is not `1` for positive `p`. -/
theorem baryon_factor (g : ι → A) (x : ι → R) (S : A) (h : ∀ i, g i * S = x i • S) (t : A →+ R)
    (ht : ∀ (r : R) a, t (r • a) = r * t a) :
    (∀ (u : R) (β : List ι),
      t ((β.map g).prod * (u • S)) = (u * t S) * (β.map x).prod) ∧
    (∀ u : R, IsLeftRegular (u * t S) →
      ((∀ β γ : List ι, t (((β ++ γ).map g).prod * (u • S))
          = t ((β.map g).prod * (u • S)) * t ((γ.map g).prod * (u • S))) ↔ u * t S = 1)) ∧
    (∀ (u : R) (βs : List (List ι)),
      (βs.map fun β => t ((β.map g).prod * (u • S))).prod
        = (u * t S) ^ βs.length * (βs.flatten.map x).prod) ∧
    ∀ (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (p : K), 0 < p →
      1 < (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4) := by
  refine ⟨weight_eq g x S h t ht, fun u hu => ?_, fun u βs => ?_, fun K _ _ _ p hp =>
    one_lt_selfScalar hp⟩
  · simp only [weight_eq g x S h t ht]
    exact multiplicative_iff x _ hu
  · simp only [weight_eq g x S h t ht]
    exact baryons x _ βs

end QOU.PreTranscription.T2BaryonFactor
