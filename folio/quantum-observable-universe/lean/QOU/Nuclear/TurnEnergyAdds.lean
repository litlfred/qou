import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Basic

set_option autoImplicit false

/-!
# Which function of a turn is an energy, if energies of independent pieces add

Assumed, not proved: the energy of separate pieces is a function `f` of the product of their turns. If energies add, then
`f (x y) = f x + f y`.

* `zpow_mul`: on the powers of one turn `g`, `f` is the exponent times `f g`.
* `label_one`: if `a ^ 8 = b ^ 3`, then `3 f b = 8 f a`. The turns of label one half and label one satisfy this.
* `inverse_pair`: inverse turns have opposite energies. `inverse_zero`: if neither is below zero, both are zero.
  `never_below`: if `f` is at least zero on the whole group, it is zero.
* `difference_defect`, `backward_defect`: the forward and the backward difference do not add, and the defects are exact.
* `forward_favours`, `backward_favours`: the sizes of the two differences order a turn and its inverse in opposite ways.
* `gains`: with an energy for each label, `3 a₂ = 8 a₁` and `3 b₂ = 8 b₁`, three times the gains. The two labels may have different
  functions, of any sign. `neutrons_iff`: two neutrons gain nothing exactly when `3 b₁ ≤ a₁`.
* `swap_tie`: an energy that is assumed to return when the labels are exchanged and `q` is inverted, and not to change under
  inversion alone, ties the two pairs. `unit_ratio`: an assumed relation between the two units, and what it gives.
* `twoSlope`: a function of the exponent with a separate slope for each direction. `twoSlope_deuteron`, `twoSlope_neutrons`:
  the gains for arbitrary slopes, when it is applied to isospin and to spin separately and the two are summed.
* `singlet_share`: `(q - z)(q + q⁻¹) = 1`. Where `q + q⁻¹` is invertible, the singlet scalar of the paper is one over its square.
-/

namespace QOU.Nuclear.TurnEnergyAdds

section Adds

variable {G R : Type*} [CommGroup G] [CommRing R]

/-- The energies of independent pieces add. -/
def Adds (f : G → R) : Prop := ∀ x y, f (x * y) = f x + f y

theorem one_zero {f : G → R} (h : Adds f) : f 1 = 0 := by
  have := h 1 1
  rw [mul_one] at this
  linear_combination -this

theorem pow_mul {f : G → R} (h : Adds f) (x : G) (n : ℕ) : f (x ^ n) = n * f x := by
  induction n with
  | zero => simp [one_zero h]
  | succ n ih => rw [pow_succ, h, ih]; push_cast; ring

theorem label_one {f : G → R} (h : Adds f) {a b : G} (hab : a ^ 8 = b ^ 3) : 3 * f b = 8 * f a := by
  have := congrArg f hab
  rw [pow_mul h, pow_mul h] at this
  push_cast at this
  exact this.symm

theorem inverse_pair {f : G → R} (h : Adds f) {x y : G} (hxy : x * y = 1) : f x = -f y := by
  have := h x y
  rw [hxy, one_zero h] at this
  linear_combination -this

theorem zpow_mul {f : G → R} (h : Adds f) (g : G) (n : ℤ) : f (g ^ n) = n * f g := by
  cases n with
  | ofNat n => simpa using pow_mul h g n
  | negSucc n =>
    have a := inverse_pair h (inv_mul_cancel (g ^ (n + 1)))
    rw [pow_mul h] at a
    rw [zpow_negSucc, a]
    push_cast [Int.negSucc_eq]
    ring

theorem inverse_zero [LinearOrder R] [IsStrictOrderedRing R] {f : G → R} (h : Adds f) {x y : G} (hxy : x * y = 1)
    (hx : 0 ≤ f x) (hy : 0 ≤ f y) : f x = 0 ∧ f y = 0 := by
  have a := inverse_pair h hxy
  constructor <;> linarith

theorem never_below [LinearOrder R] [IsStrictOrderedRing R] {f : G → R} (h : Adds f) (h0 : ∀ x, 0 ≤ f x) (x : G) :
    f x = 0 := by
  have a := inverse_pair h (mul_inv_cancel x)
  have b := h0 x
  have c := h0 x⁻¹
  linarith

end Adds

section Distances

variable {R : Type*} [CommRing R]

theorem difference_defect (x y : R) : (x * y - 1) - ((x - 1) + (y - 1)) = (x - 1) * (y - 1) := by ring

/-- With `x'` and `y'` the inverse turns. -/
theorem backward_defect (x' y' : R) :
    (1 - x' * y') - ((1 - x') + (1 - y')) = -((1 - x') * (1 - y')) := by ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- Measured as the forward difference, the turn `t > 1` is further from one than its inverse `s`. -/
theorem forward_favours {t s : R} (h : t * s = 1) (ht : 1 < t) (hs : s < 1) : |s - 1| < |t - 1| := by
  rw [abs_of_neg (by linarith), abs_of_pos (by linarith)]
  have e : (t - 1) - -(s - 1) = (t - 1) * (1 - s) := by linear_combination (1 : R) * h
  have := mul_pos (sub_pos.mpr ht) (sub_pos.mpr hs)
  linarith

/-- Measured as the backward difference, one minus the inverse, it is nearer. -/
theorem backward_favours {t s : R} (h : t * s = 1) (ht : 1 < t) (hs : s < 1) : |1 - s| < |1 - t| := by
  rw [abs_sub_comm 1 s, abs_sub_comm 1 t]
  exact forward_favours h ht hs

end Distances

section Gains

variable {R : Type*} [CommRing R]

/-- Deuteron, two neutrons, tritium, helium-4: three times the gain. -/
theorem gains {a₁ a₂ b₁ b₂ : R} (ha : 3 * a₂ = 8 * a₁) (hb : 3 * b₂ = 8 * b₁) :
    3 * (2 * (a₁ + b₁) - b₂) = 2 * (3 * a₁ - b₁) ∧ 3 * (2 * (a₁ + b₁) - a₂) = 2 * (3 * b₁ - a₁) ∧
      3 * (3 * (a₁ + b₁) - (a₁ + b₁)) = 6 * (a₁ + b₁) ∧ 3 * (4 * (a₁ + b₁)) = 12 * (a₁ + b₁) := by
  refine ⟨?_, ?_, by ring, by ring⟩
  · linear_combination -hb
  · linear_combination -ha

theorem neutrons_iff [LinearOrder R] [IsStrictOrderedRing R] {a₁ a₂ b₁ : R} (ha : 3 * a₂ = 8 * a₁) :
    2 * (a₁ + b₁) - a₂ ≤ 0 ↔ 3 * b₁ ≤ a₁ := by
  constructor <;> intro h <;> linarith

end Gains

section Swap

variable {Q L R : Type*} [CommGroup Q]

/-- `E t s q` is the energy of the labels `t`, `s` at the parameter `q`. -/
theorem swap_tie {E : L → L → Q → R} (swap : ∀ t s q, E t s q = E s t q⁻¹) (bar : ∀ t s q, E t s q⁻¹ = E t s q)
    (t s : L) (q : Q) : E t s q = E s t q := by rw [swap, bar]

/-- Assume the units satisfy `u q = k * v q⁻¹` and `v q = k * u q⁻¹` with a common factor `k`. Then
`v q * v q⁻¹ = u q * u q⁻¹`. Where the units are invertible, this says that the ratios at `q` and `q⁻¹` multiply to one. -/
theorem unit_ratio [CommRing R] {u v : Q → R} {q : Q} {k : R} (hu : u q = k * v q⁻¹) (hv : v q = k * u q⁻¹) :
    v q * v q⁻¹ = u q * u q⁻¹ := by
  rw [hu, hv]; ring

end Swap

section TwoSlope

variable {R : Type*} [CommRing R]

/-- Energy `a` per step in the positive direction and `b` per step in the negative one. -/
def twoSlope (a b : R) (n : ℤ) : R := if 0 ≤ n then a * n else b * (-n : ℤ)

/-- It adds over turns of the positive direction. -/
theorem twoSlope_add (a b : R) {m n : ℤ} (hm : 0 ≤ m) (hn : 0 ≤ n) :
    twoSlope a b (m + n) = twoSlope a b m + twoSlope a b n := by
  simp only [twoSlope, hm, hn, add_nonneg hm hn, ite_true]; push_cast; ring

/-- It adds over turns of the negative direction. -/
theorem twoSlope_add_neg (a b : R) {m n : ℤ} (hm : m < 0) (hn : n < 0) :
    twoSlope a b (m + n) = twoSlope a b m + twoSlope a b n := by
  simp only [twoSlope, not_le.2 hm, not_le.2 hn, not_le.2 (add_neg hm hn), ite_false]; push_cast; ring

/-- It is never below the vacuum. -/
theorem twoSlope_nonneg [LinearOrder R] [IsStrictOrderedRing R] {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (n : ℤ) :
    0 ≤ twoSlope a b n := by
  unfold twoSlope
  split_ifs with h
  · exact mul_nonneg ha (by exact_mod_cast h)
  · exact mul_nonneg hb (by exact_mod_cast (by omega : (0 : ℤ) ≤ -n))

/-- Gain of isospin zero and spin one, with the energies of the two labels summed. Turns are counted in half steps: a nucleon has `3` and `-3`, the pair `0` and `-8`. -/
theorem twoSlope_deuteron (a b : R) :
    2 * (twoSlope a b 3 + twoSlope a b (-3)) - (twoSlope a b 0 + twoSlope a b (-8)) = 2 * (3 * a - b) := by
  norm_num [twoSlope]; ring

/-- Gain of isospin one and spin zero, with the energies of the two labels summed, where the pair has `8` and `0`. -/
theorem twoSlope_neutrons (a b : R) :
    2 * (twoSlope a b 3 + twoSlope a b (-3)) - (twoSlope a b 8 + twoSlope a b 0) = 2 * (3 * b - a) := by
  norm_num [twoSlope]; ring

end TwoSlope

/-- With `z (q² + 1) = q³` and `p` the inverse of `q`: `(q - z)(q + p) = 1`. So the scalar `(q - z)/(q + p)` is one over the
square of the loop value, which does not change when `q` is inverted. -/
theorem singlet_share {R : Type*} [CommRing R] {q p z : R} (hp : p * q = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q - z) * (q + p) = 1 := by
  linear_combination (1 - q ^ 2 + z * q) * hp - p * hz


end QOU.Nuclear.TurnEnergyAdds
