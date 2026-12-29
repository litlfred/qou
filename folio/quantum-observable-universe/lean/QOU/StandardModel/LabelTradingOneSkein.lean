import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Regular.Basic
import Mathlib.Algebra.GroupWithZero.Regular
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Label trading forces one skein relation

`U = V ⊕ W`. A crossing that respects the split sends `v ⊗ w` to `β w ⊗ v + κ v ⊗ w` and `w ⊗ v`
to `γ v ⊗ w + κ' w ⊗ v`. Fix a pair of like strands on which the crossing is the scalar `p`. The
three places of the unlike strand span `R³`; `s₁, s₂` are the two swaps there.
-/

namespace QOU.StandardModel.LabelTradingOneSkein

variable {R : Type*} [CommRing R]

/-- Swap of places 1, 2 on the arrangements (like like unlike, like unlike like, unlike like like). -/
def s₁ (p β γ κ κ' : R) (x : R × R × R) : R × R × R :=
  (p * x.1, κ * x.2.1 + γ * x.2.2, β * x.2.1 + κ' * x.2.2)

/-- Swap of places 2, 3. -/
def s₂ (p β γ κ κ' : R) (x : R × R × R) : R × R × R :=
  (κ * x.1 + γ * x.2.1, β * x.1 + κ' * x.2.1, p * x.2.2)

/-- The braid relation on the three arrangements. -/
def Braids (p β γ κ κ' : R) : Prop :=
  ∀ x, s₁ p β γ κ κ' (s₂ p β γ κ κ' (s₁ p β γ κ κ' x)) =
    s₂ p β γ κ κ' (s₁ p β γ κ κ' (s₂ p β γ κ κ' x))

theorem braids_iff (p κ κ' : R) (β γ : Rˣ) :
    Braids p (β : R) γ κ κ' ↔ κ * κ' = 0 ∧ κ * (p ^ 2 - κ * p - β * γ) = 0 ∧
      κ' * (p ^ 2 - κ' * p - β * γ) = 0 := by
  constructor
  · intro h
    have h1 := h (1, 0, 0)
    have h3 := h (0, 0, 1)
    simp only [s₁, s₂, Prod.mk.injEq] at h1 h3
    obtain ⟨a, b, -⟩ := h1
    obtain ⟨-, -, c⟩ := h3
    refine ⟨?_, ?_, ?_⟩
    · refine (β.isUnit.mul_right_eq_zero).1 ?_
      linear_combination -b
    · linear_combination a
    · linear_combination -c
  · rintro ⟨h0, h1, h2⟩ ⟨x, y, z⟩
    simp only [s₁, s₂, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · linear_combination x * h1 - (γ : R) * y * h0
    · linear_combination (-(β : R) * x + (γ : R) * z + (κ - κ') * y) * h0 
    · linear_combination (β : R) * y * h0 - z * h2

/-- **Trading forces the skein relation** `p² = κ p + β γ` on every like pair of either kind. -/
theorem trading_skein {p κ κ' : R} {β γ : Rˣ} (hκ : IsRegular κ) (h : Braids p (β : R) γ κ κ') :
    κ' = 0 ∧ p ^ 2 = κ * p + β * γ := by
  obtain ⟨h0, h1, -⟩ := (braids_iff p κ κ' β γ).1 h
  refine ⟨hκ.left (by simpa using h0), ?_⟩
  have : p ^ 2 - κ * p - β * γ = 0 := hκ.left (by simpa using h1)
  linear_combination this

/-- **No trading, no constraint**: strands that only change places braid for all like factors. -/
theorem no_trading_no_constraint (p : R) (β γ : Rˣ) : Braids p (β : R) γ 0 0 :=
  (braids_iff p 0 0 β γ).2 (by simp)

/-- **One factor for both kinds.** `a > 0 > b` are the factors on `V`-pairs, `a' > 0 > b'` those on
`W`-pairs. (For `W` the roles of `β, γ` and of `κ, κ'` are exchanged.) -/
theorem trading_one_factor [LinearOrder R] [IsStrictOrderedRing R] {a b a' b' κ κ' : R} {β γ : Rˣ}
    (hκ : κ ≠ 0) (ha : 0 < a) (hb : b < 0) (ha' : 0 < a') (hb' : b' < 0)
    (h1 : Braids a (β : R) γ κ κ') (h2 : Braids b (β : R) γ κ κ')
    (h3 : Braids a' (γ : R) β κ' κ) (h4 : Braids b' (γ : R) β κ' κ) :
    a = a' ∧ b = b' ∧ κ = a + b ∧ (β : R) * γ = -(a * b) := by
  have r : IsRegular κ := isRegular_iff_ne_zero.2 hκ
  have e1 := (trading_skein r h1).2
  have e2 := (trading_skein r h2).2
  have w : ∀ {p}, Braids p (γ : R) β κ' κ → p ^ 2 = κ * p + β * γ := by
    intro p h
    have z := ((braids_iff p κ' κ γ β).1 h).2.2
    have : p ^ 2 - κ * p - γ * β = 0 := r.left (by simpa using z)
    linear_combination this
  have e3 := w h3
  have e4 := w h4
  have k : κ = a + b := by
    have : (a - b) * (a + b - κ) = 0 := by linear_combination e1 - e2
    rcases mul_eq_zero.1 this with h | h <;> linarith
  have m : (β : R) * γ = -(a * b) := by rw [k] at e1; linear_combination -e1
  refine ⟨?_, ?_, k, m⟩
  · have : (a' - a) * (a' - b) = 0 := by rw [k, m] at e3; linear_combination e3
    rcases mul_eq_zero.1 this with h | h <;> linarith
  · have : (b' - b) * (b' - a) = 0 := by rw [k, m] at e4; linear_combination e4
    rcases mul_eq_zero.1 this with h | h <;> linarith

/-- **Unlike pairs in the channel `x`.** If the crossing multiplies the state `y v⊗w + z w⊗v` by
`x`, then `(x - κ)(x - κ') = β γ`. Without trading this is `x² = β γ`. -/
theorem unlike_channel {x β γ κ κ' y z : R} (hy : IsRegular y)
    (h1 : κ * y + γ * z = x * y) (h2 : β * y + κ' * z = x * z) :
    (x - κ) * (x - κ') = β * γ := by
  refine hy.right ?_
  show (x - κ) * (x - κ') * y = β * γ * y
  linear_combination -(x - κ') * h1 - γ * h2

/-- **Equal factors give equal `q`.** The colour exponents carry a weight `s`, so that `s = 1` means
the same `q` in the same direction as for isospin. -/
theorem weight_and_ratio (h36 : IsRegular (36 : R)) (r s : R) :
    (9 * (1 + r) = 12 * s + 4 * r ∧ 9 * (r - 3) = 4 * r - 24 * s) ↔ s = 1 ∧ 5 * r = 3 := by
  constructor
  · rintro ⟨h1, h2⟩
    have hs : s = 1 := h36.left (by show 36 * s = 36 * 1; linear_combination h2 - h1)
    subst hs
    exact ⟨rfl, by linear_combination h1⟩
  · rintro ⟨rfl, h⟩
    exact ⟨by linear_combination h, by linear_combination h⟩

/-- All items of the proposition. -/
theorem label_trading_one_factor :
    (∀ (R : Type) [CommRing R] (p κ κ' : R) (β γ : Rˣ),
      Braids p (β : R) γ κ κ' ↔ κ * κ' = 0 ∧ κ * (p ^ 2 - κ * p - β * γ) = 0 ∧
        κ' * (p ^ 2 - κ' * p - β * γ) = 0) ∧
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (a b a' b' κ κ' : R)
      (β γ : Rˣ), κ ≠ 0 → 0 < a → b < 0 → 0 < a' → b' < 0 →
      Braids a (β : R) γ κ κ' → Braids b (β : R) γ κ κ' →
      Braids a' (γ : R) β κ' κ → Braids b' (γ : R) β κ' κ →
      a = a' ∧ b = b' ∧ κ = a + b ∧ (β : R) * γ = -(a * b)) ∧
    (∀ (R : Type) [CommRing R] (p : R) (β γ : Rˣ), Braids p (β : R) γ 0 0) ∧
    (∀ (R : Type) [CommRing R] (x β γ κ κ' y z : R), IsRegular y →
      κ * y + γ * z = x * y → β * y + κ' * z = x * z → (x - κ) * (x - κ') = β * γ) ∧
    (∀ (R : Type) [CommRing R] (r s : R), IsRegular (36 : R) →
      ((9 * (1 + r) = 12 * s + 4 * r ∧ 9 * (r - 3) = 4 * r - 24 * s) ↔ s = 1 ∧ 5 * r = 3)) :=
  ⟨fun _ _ p κ κ' β γ => braids_iff p κ κ' β γ,
    fun _ _ _ _ _ _ _ _ _ _ _ _ hκ ha hb ha' hb' h1 h2 h3 h4 =>
      trading_one_factor hκ ha hb ha' hb' h1 h2 h3 h4,
    fun _ _ p β γ => no_trading_no_constraint p β γ,
    fun _ _ _ _ _ _ _ _ _ hy h1 h2 => unlike_channel hy h1 h2,
    fun _ _ r s h => weight_and_ratio h r s⟩

end QOU.StandardModel.LabelTradingOneSkein
