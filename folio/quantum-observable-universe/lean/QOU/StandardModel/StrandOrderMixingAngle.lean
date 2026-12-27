import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Regular.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The order of the five strands and the ratio of the couplings

*Order rule.* Changing the order of the input strands multiplies the state `S` by a factor:
`σᵢ S = cᵢ S`.

* `one_factor`: the braid relation makes neighbouring factors equal. So the rule has one factor.
* `flip_factor`: if two unlike strands only change places, `σ x = β y` and `σ y = γ x`, then the rule
  needs `c² = β γ`, the double crossing.
* `like_pairs_iff`, `mean_of_ratio`, `no_ratio`: the double crossings read as the exchange of the gauge
  fields. For a pair with the invariant `t` of the simple factor and hypercharges `y`, `y'` the
  exponent of `q` is `4 (t + r y y')`, with `r = g'²/g²`. The functions below are `9` times it.
  Equal factors for a colour pair and an isospin pair hold exactly when `5 r = 3`. Then an unlike
  pair has the mean exponent. But no `r` satisfies the rule for all three kinds of pairs, when
  unlike strands only change places.
* `volume_form_every_ratio`: the joint volume form of the five strands crosses every strand
  trivially for every `r`, as far as hypercharge goes. So it does not choose `r`.
* `position_weights`: a sum of one-strand terms that does not depend on the order has equal weights
  at all positions. `label_sum`: such a sum runs over every label once.

The exchange reading is a premise. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrandOrderMixingAngle

variable {R : Type*} [CommRing R]

/-- **One factor.** If `s` and `t` satisfy the braid relation and both multiply `S` by a unit, the
two units agree. -/
theorem one_factor {M : Type*} [AddCommGroup M] [Module R M] (s t : M →ₗ[R] M)
    (hb : ∀ x, s (t (s x)) = t (s (t x))) (S : M) (hS : ∀ r : R, r • S = 0 → r = 0) (c c' : Rˣ)
    (h : s S = (c : R) • S) (h' : t S = (c' : R) • S) : c = c' := by
  have e := hb S
  simp only [h, h', map_smul, smul_smul] at e
  have z := hS ((c : R) * c' * c - c' * c * c') (by rw [sub_smul, e, sub_self])
  refine Units.ext (((c * c' : Rˣ).isUnit.mul_right_inj).1 ?_)
  push_cast
  linear_combination z

/-- **Two strands that only change places.** On the two orders of an unlike pair the crossing is
`(a, b) ↦ (γ b, β a)`. A state with a regular entry is multiplied by `c` only if `c² = β γ`. -/
theorem flip_factor {a b β γ c : R} (ha : IsRegular a) (h1 : γ * b = c * a) (h2 : β * a = c * b) :
    c ^ 2 = β * γ :=
  ha.right (by simp only; linear_combination -c * h1 - γ * h2)

/-- Isospin pair, `Y = 1/2`, symmetric: `t = 1/4`. -/
def isoSymm (r : R) : R := 9 * (1 + r)
/-- Isospin pair, antisymmetric: `t = -3/4`. -/
def isoAnti (r : R) : R := 9 * (r - 3)
/-- Colour pair, `Y = -1/3`, symmetric: `t = 1/3`. -/
def colSymm (r : R) : R := 12 + 4 * r
/-- Colour pair, antisymmetric: `t = -2/3`. -/
def colAnti (r : R) : R := 4 * r - 24
/-- A colour strand and an isospin strand: only hypercharge acts. -/
def mixed (r : R) : R := -6 * r

/-- Nine times `4 (t + r y y')`, for `t = T/12`, `y = Y/6` and `y' = Y'/6`. -/
def exch (T Y Y' r : R) : R := 3 * T + r * (Y * Y')

/-- Six times the hypercharges of the five strands: three colour strands, two isospin strands. -/
def charge : Fin 5 → R := ![-2, -2, -2, 3, 3]

/-- The table: `t` is `1/4, -3/4` for isospin, `1/3, -2/3` for colour and `0` for a mixed pair. -/
theorem table (r : R) :
    exch 3 3 3 r = isoSymm r ∧ exch (-9) 3 3 r = isoAnti r ∧ exch 4 (-2) (-2) r = colSymm r ∧
      exch (-8) (-2) (-2) r = colAnti r ∧ exch 0 (-2) 3 r = mixed r := by
  unfold exch isoSymm isoAnti colSymm colAnti mixed
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- **Like pairs.** A colour pair and an isospin pair have the same factor exactly when `5 r = 3`,
for the antisymmetric and for the symmetric choice. -/
theorem like_pairs_iff (r : R) :
    (isoAnti r = colAnti r ↔ 5 * r = 3) ∧ (isoSymm r = colSymm r ↔ 5 * r = 3) := by
  unfold isoAnti colAnti isoSymm colSymm
  exact ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩⟩

/-- At `5 r = 3` the exponent of an unlike pair is the mean of the two exponents of a like pair,
and `sin²θ = r/(1 + r)` satisfies `8 r = 3 (1 + r)`. -/
theorem mean_of_ratio {r : R} (h : 5 * r = 3) :
    2 * mixed r = isoSymm r + isoAnti r ∧ 2 * mixed r = colSymm r + colAnti r ∧
      8 * r = 3 * (1 + r) := by
  unfold mixed isoSymm isoAnti colSymm colAnti
  exact ⟨by linear_combination -6 * h, by linear_combination -4 * h, by linear_combination h⟩

/-- **No ratio for unlike strands that only change places.** One factor for all three kinds of
pairs is impossible when `18 ≠ 0`. -/
theorem no_ratio (h18 : (18 : R) ≠ 0) (r : R) :
    ¬ (isoAnti r = colAnti r ∧ isoAnti r = mixed r) ∧
      ¬ (isoSymm r = colSymm r ∧ isoSymm r = mixed r) := by
  unfold isoAnti colAnti isoSymm colSymm mixed
  exact ⟨fun ⟨h, h'⟩ => h18 (by linear_combination 3 * h - h'),
    fun ⟨h, h'⟩ => h18 (by linear_combination h' - 3 * h)⟩

/-- **The volume form does not choose the ratio.** The hypercharge exponents of one strand against
all five strands add up to `0` for every `r`, because the five charges do. -/
theorem volume_form_every_ratio (r : R) (i : Fin 5) :
    ∑ j, exch 0 (charge i) (charge j) r = 0 := by
  simp only [exch, charge, Fin.sum_univ_five]
  fin_cases i <;> simp <;> ring

/-- **Positions count equally.** If a sum of one-strand terms has the same value for every order,
for every choice of the term, all positions have the same weight. -/
theorem position_weights {n : ℕ} (c : Fin n → R)
    (h : ∀ (f : Fin n → R) (w : Equiv.Perm (Fin n)), ∑ i, c i * f (w i) = ∑ i, c i * f i)
    (i j : Fin n) : c i = c j := by
  have e := h (Pi.single j 1) (Equiv.swap i j)
  have k : ∀ x, (Equiv.swap i j) x = j ↔ x = i := fun x => by
    rw [Equiv.swap_apply_eq_iff, Equiv.swap_apply_right]
  simpa [Pi.single_apply, k] using e

/-- With equal positions the sum runs over every label once, in every order. The weight `m` of a
label is not restricted by this. -/
theorem label_sum {n : ℕ} (m f : Fin n → R) (w : Equiv.Perm (Fin n)) :
    ∑ i, m (w i) * f (w i) = ∑ a, m a * f a :=
  Equiv.sum_comp w fun a => m a * f a

/-- `prop:strand-order-coupling-ratio`: the items of the proposition together. -/
theorem strand_order_coupling_ratio :
    (∀ (M : Type) [AddCommGroup M] [Module R M] (s t : M →ₗ[R] M),
      (∀ x, s (t (s x)) = t (s (t x))) → ∀ S : M, (∀ r : R, r • S = 0 → r = 0) → ∀ c c' : Rˣ,
        s S = (c : R) • S → t S = (c' : R) • S → c = c') ∧
    (∀ a b β γ c : R, IsRegular a → γ * b = c * a → β * a = c * b → c ^ 2 = β * γ) ∧
    (∀ r : R, (isoAnti r = colAnti r ↔ 5 * r = 3) ∧ (isoSymm r = colSymm r ↔ 5 * r = 3)) ∧
    (∀ r : R, 5 * r = 3 → 2 * mixed r = isoSymm r + isoAnti r ∧
      2 * mixed r = colSymm r + colAnti r ∧ 8 * r = 3 * (1 + r)) ∧
    ((18 : R) ≠ 0 → ∀ r : R, ¬ (isoAnti r = colAnti r ∧ isoAnti r = mixed r) ∧
      ¬ (isoSymm r = colSymm r ∧ isoSymm r = mixed r)) ∧
    (∀ (r : R) (i : Fin 5), ∑ j, exch 0 (charge i) (charge j) r = 0) ∧
    (∀ r : R, exch 3 3 3 r = isoSymm r ∧ exch (-9) 3 3 r = isoAnti r ∧
      exch 4 (-2) (-2) r = colSymm r ∧ exch (-8) (-2) (-2) r = colAnti r ∧
      exch 0 (-2) 3 r = mixed r) :=
  ⟨fun _ _ _ s t hb S hS c c' h h' => one_factor s t hb S hS c c' h h',
    fun _ _ _ _ _ ha h1 h2 => flip_factor ha h1 h2, like_pairs_iff, fun _ h => mean_of_ratio h,
    no_ratio, volume_form_every_ratio, table⟩

end QOU.StandardModel.StrandOrderMixingAngle
