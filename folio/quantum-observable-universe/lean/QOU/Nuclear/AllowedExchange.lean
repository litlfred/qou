import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Exchanges on the states that exclusion allows

If every neighbouring pair of strands is allowed, an exchange has factors of one sign only. Up to that
sign it is positive. This file shows that two positive exchanges with the braid relation are equal, so a
braid acts on such states through its number of crossings counted with sign.

* `positive_exchange_eq`: two self-adjoint elements with the braid relation, one positive and one
  invertible, are equal. Positivity is tested with a trace.
* `word_sees_writhe`: if neighbouring exchanges are equal, a word acts by one power.
* `allowed_word`: both together, for a braid of `m + 1` strands; `allowed_word_one_place` for single crossings.
* `one_place_does_as_well`: a word in single crossings has the value of a word at one place, and that
  word is no longer.
* `pair_counts`: the allowed states of a proton and a neutron are as many as those of the two apart.
-/

namespace QOU.Nuclear.AllowedExchange

section Positive

variable {R S : Type*} [Ring R] [StarRing R] [AddCommGroup S]

/-- Two self-adjoint exchanges `A`, `B` with `A B A = B A B` are equal when `B` is positive, in the sense
that `τ (x* B x) = 0` only for `x = 0`, and `A` is invertible. -/
theorem positive_exchange_eq (τ : R →+ S) (cyc : ∀ x y, τ (x * y) = τ (y * x))
    (two : ∀ s : S, s + s = 0 → s = 0) {A B : R} (hA : star A = A) (hB : star B = B)
    (braid : A * B * A = B * A * B) (pos : ∀ x, τ (star x * B * x) = 0 → x = 0)
    (unit : IsUnit A) : A = B := by
  have anti : A * B * A * (A - B) = -((A - B) * (A * B * A)) := by
    have h1 : A * B * A * A = B * (A * B * A) := by
      calc A * B * A * A = B * A * B * A := by rw [braid]
        _ = B * (A * B * A) := by noncomm_ring
    have h2 : A * B * A * B = A * (A * B * A) := by
      calc A * B * A * B = A * (B * A * B) := by noncomm_ring
        _ = A * (A * B * A) := by rw [braid]
    rw [mul_sub, h1, h2]; noncomm_ring
  have key : star (A * (A - B)) * B * (A * (A - B)) = (A - B) * (A * B * A * (A - B)) := by
    rw [star_mul, star_sub, hA, hB]; noncomm_ring
  have zero : τ (star (A * (A - B)) * B * (A * (A - B))) = 0 := by
    apply two
    have h : τ ((A - B) * (A * B * A * (A - B))) = -τ ((A - B) * (A * B * A * (A - B))) := by
      conv_lhs => rw [anti, mul_neg, map_neg, cyc]
      rw [mul_assoc]
    rw [key]
    exact add_eq_zero_iff_eq_neg.mpr h
  have hz := pos _ zero
  exact sub_eq_zero.mp ((unit.mul_right_eq_zero).mp hz)

end Positive

section Words

variable {G : Type*} [Group G]

/-- If neighbouring exchanges are equal, a word acts by one power of one exchange. -/
theorem word_sees_writhe (g : ℕ → G) (h : ∀ i, g i = g (i + 1)) (w : List (ℕ × ℤ)) :
    (w.map fun p => g p.1 ^ p.2).prod = g 0 ^ (w.map Prod.snd).sum := by
  have all : ∀ i, g i = g 0 := by
    intro i
    induction i with
    | zero => rfl
    | succ i ih => rw [← h i, ih]
  induction w with
  | nil => simp
  | cons p w ih => simp only [List.map_cons, List.prod_cons, List.sum_cons, ih, all p.1, zpow_add]

/-- The number of crossings counted with sign is at most the number of crossings. -/
theorem writhe_le_length (w : List (ℕ × ℤ)) (h : ∀ p ∈ w, p.2 = 1 ∨ p.2 = -1) :
    ((w.map Prod.snd).sum).natAbs ≤ w.length := by
  induction w with
  | nil => simp
  | cons p w ih =>
    have h1 := ih fun r hr => h r (List.mem_cons_of_mem _ hr)
    have h2 := h p List.mem_cons_self
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- A word in single crossings acts as `|e|` crossings of one sign at one place, and `|e|` is at most its
length. So joining strands gains nothing over the same crossings between two strands. -/
theorem one_place_does_as_well (g : ℕ → G) (h : ∀ i, g i = g (i + 1)) (w : List (ℕ × ℤ))
    (hw : ∀ p ∈ w, p.2 = 1 ∨ p.2 = -1) :
    ∃ (k : ℕ) (ε : ℤ), (ε = 1 ∨ ε = -1) ∧ k ≤ w.length ∧
      (w.map fun p => g p.1 ^ p.2).prod = (g 0 ^ ε) ^ k := by
  have hl := writhe_le_length w hw
  rcases Int.natAbs_eq (w.map Prod.snd).sum with he | he
  · refine ⟨_, 1, Or.inl rfl, hl, ?_⟩
    rw [word_sees_writhe g h, zpow_one, ← zpow_natCast, ← he]
  · refine ⟨_, -1, Or.inr rfl, hl, ?_⟩
    rw [word_sees_writhe g h, ← zpow_natCast, ← zpow_mul, neg_one_mul, ← he]

/-- **A braid on allowed states.** Exchanges of `m + 1` neighbouring strands, all self-adjoint, positive and
invertible, with the braid relation. Then a word acts as `g 0` to the power of its signed number of crossings. -/
theorem allowed_word {R S : Type*} [Ring R] [StarRing R] [AddCommGroup S] (τ : R →+ S)
    (cyc : ∀ x y, τ (x * y) = τ (y * x)) (two : ∀ s : S, s + s = 0 → s = 0) (m : ℕ) (g : ℕ → Rˣ)
    (self : ∀ i < m, star (g i : R) = g i)
    (braid : ∀ i, i + 1 < m → (g i * g (i + 1) * g i : R) = g (i + 1) * g i * g (i + 1))
    (pos : ∀ i < m, ∀ x : R, τ (star x * g i * x) = 0 → x = 0)
    (w : List (ℕ × ℤ)) (hw : ∀ p ∈ w, p.1 < m) :
    (w.map fun p => g p.1 ^ p.2).prod = g 0 ^ (w.map Prod.snd).sum := by
  have all : ∀ i, i < m → g i = g 0 := by
    intro i
    induction i with
    | zero => intro _; rfl
    | succ i ih =>
      intro h
      have h0 : i < m := by omega
      rw [← ih h0]
      exact (Units.ext (positive_exchange_eq τ cyc two (self i h0) (self _ h) (braid i h) (pos _ h)
        (g i).isUnit)).symm
  induction w with
  | nil => simp
  | cons p w ih =>
    have h1 := ih fun r hr => hw r (List.mem_cons_of_mem _ hr)
    have h2 := all p.1 (hw p List.mem_cons_self)
    simp only [List.map_cons, List.prod_cons, List.sum_cons, h1, h2, zpow_add]

/-- **Crossings at one place do as well.** As `allowed_word`, for a word in single crossings: it acts as `|e|` crossings of
one sign at the first place, where `e` is its signed number of crossings, and `|e|` is at most its length. -/
theorem allowed_word_one_place {R S : Type*} [Ring R] [StarRing R] [AddCommGroup S] (τ : R →+ S)
    (cyc : ∀ x y, τ (x * y) = τ (y * x)) (two : ∀ s : S, s + s = 0 → s = 0) (m : ℕ) (g : ℕ → Rˣ)
    (self : ∀ i < m, star (g i : R) = g i)
    (braid : ∀ i, i + 1 < m → (g i * g (i + 1) * g i : R) = g (i + 1) * g i * g (i + 1))
    (pos : ∀ i < m, ∀ x : R, τ (star x * g i * x) = 0 → x = 0)
    (w : List (ℕ × ℤ)) (hw : ∀ p ∈ w, p.1 < m) (h1 : ∀ p ∈ w, p.2 = 1 ∨ p.2 = -1) :
    ((w.map Prod.snd).sum).natAbs ≤ w.length ∧ ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
      (w.map fun p => g p.1 ^ p.2).prod = (g 0 ^ ε) ^ ((w.map Prod.snd).sum).natAbs := by
  refine ⟨writhe_le_length w h1, ?_⟩
  rw [allowed_word τ cyc two m g self braid pos w hw]
  rcases Int.natAbs_eq (w.map Prod.snd).sum with he | he
  · exact ⟨1, Or.inl rfl, by rw [zpow_one, ← zpow_natCast, ← he]⟩
  · exact ⟨-1, Or.inr rfl, by rw [← zpow_natCast, ← zpow_mul, neg_one_mul, ← he]⟩

end Words

/-- With `q r = 1`: three spin states for isospin zero and one for isospin one make `[3] + 1`, which is
`[2] [2]`, the number for a proton and a neutron apart. -/
theorem pair_counts {K : Type*} [CommRing K] (q r : K) (h : q * r = 1) :
    (q ^ 2 + 1 + r ^ 2) + 1 = (q + r) * (q + r) := by
  linear_combination (-2 : K) * h

end QOU.Nuclear.AllowedExchange
