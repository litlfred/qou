import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.ZMod.Defs
import Mathlib.Data.Finset.Union
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Pairs of primes from separated windows

Let `L` be a function on the natural numbers with values in an ordered commutative ring; the example is `L = log`.
`IsPairs L N s ε m T`: the elements of `T` are disjoint pairs of primes `p, q ≡ 1 mod N` with `p, q > m` and
`|L q - L p - s| < ε`.

For `k = 0, 1, 2, …` let `T k` be a set of disjoint pairs `(p, q)` with `L p` in the window of radius `δ` at `Y + 2 k s`
and `L q` in the window at `Y + 2 k s + s`. If `2 δ ≤ s` the windows are disjoint. So the sets `T k` are disjoint
(`disjoint_windowPairs`), and their unions are again sets of disjoint pairs (`isPairs_biUnion`).
-/

set_option autoImplicit false

namespace Tauberian

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Disjoint pairs of primes `p, q ≡ 1 mod N` with `|L q - L p - s| < ε` and `p, q > m`. -/
structure IsPairs (L : ℕ → K) (N : ℕ) (s ε : K) (m : ℕ) (T : Finset (ℕ × ℕ)) : Prop where
  prime : ∀ t ∈ T, t.1.Prime ∧ t.2.Prime
  one : ∀ t ∈ T, (t.1 : ZMod N) = 1 ∧ (t.2 : ZMod N) = 1
  large : ∀ t ∈ T, m < t.1 ∧ m < t.2
  ratio : ∀ t ∈ T, |L t.2 - L t.1 - s| < ε
  fst : ∀ t ∈ T, ∀ t' ∈ T, t.1 = t'.1 → t = t'
  snd : ∀ t ∈ T, ∀ t' ∈ T, t.2 = t'.2 → t = t'
  disj : ∀ t ∈ T, ∀ t' ∈ T, t.1 ≠ t'.2

/-- `(p, q)` lies in the `k`-th pair of windows. -/
def InWindows (L : ℕ → K) (δ s Y : K) (k : ℕ) (t : ℕ × ℕ) : Prop :=
  |L t.1 - (Y + k * (2 * s))| < δ ∧ |L t.2 - (Y + k * (2 * s) + s)| < δ

/-- A value in two windows whose centres differ by `z s`, `z` an integer: then `z = 0`. -/
theorem eq_zero_of_mem_windows {δ s c u v : K} (hs : 0 < s) (hδ : 2 * δ ≤ s) (hu : |c - u| < δ) (hv : |c - v| < δ) {z : ℤ}
    (h : u - v = z * s) : z = 0 := by
  have a := abs_lt.1 hu
  have b := abs_lt.1 hv
  have h1 : |(z : K) * s| < 1 * s := by
    rw [← h, abs_lt]; constructor <;> linarith
  rw [abs_mul, abs_of_pos hs] at h1
  have h2 := lt_of_mul_lt_mul_right h1 hs.le
  rw [← Int.cast_abs, ← Int.cast_one, Int.cast_lt] at h2
  exact Int.abs_lt_one_iff.1 h2

variable {L : ℕ → K} {δ s Y : K} (hs : 0 < s) (hδ : 2 * δ ≤ s)

include hs hδ

theorem InWindows.eq_fst {k l : ℕ} {t t' : ℕ × ℕ} (h : InWindows L δ s Y k t) (h' : InWindows L δ s Y l t') (e : t.1 = t'.1) :
    k = l := by
  have := eq_zero_of_mem_windows hs hδ h.1 (by rw [e]; exact h'.1) (z := 2 * ((k : ℤ) - l)) (by push_cast; ring)
  omega

theorem InWindows.eq_snd {k l : ℕ} {t t' : ℕ × ℕ} (h : InWindows L δ s Y k t) (h' : InWindows L δ s Y l t') (e : t.2 = t'.2) :
    k = l := by
  have := eq_zero_of_mem_windows hs hδ h.2 (by rw [e]; exact h'.2) (z := 2 * ((k : ℤ) - l)) (by push_cast; ring)
  omega

theorem InWindows.ne {k l : ℕ} {t t' : ℕ × ℕ} (h : InWindows L δ s Y k t) (h' : InWindows L δ s Y l t') : t.1 ≠ t'.2 :=
  fun e => by
    have := eq_zero_of_mem_windows hs hδ h.1 (by rw [e]; exact h'.2) (z := 2 * ((k : ℤ) - l) - 1) (by push_cast; ring)
    omega

variable {T : ℕ → Finset (ℕ × ℕ)} (hT : ∀ k, ∀ t ∈ T k, InWindows L δ s Y k t)

include hT

theorem disjoint_windowPairs {k l : ℕ} (hkl : k ≠ l) : Disjoint (T k) (T l) :=
  Finset.disjoint_left.2 fun t h1 h2 => hkl ((hT k t h1).eq_fst hs hδ (hT l t h2) rfl)

/-- **The union of the pairs of all windows.** -/
theorem isPairs_biUnion {N m : ℕ} {ε : K} (hε : 2 * δ ≤ ε) (hp : ∀ k, ∀ t ∈ T k, t.1.Prime ∧ t.2.Prime)
    (h1 : ∀ k, ∀ t ∈ T k, (t.1 : ZMod N) = 1 ∧ (t.2 : ZMod N) = 1) (hm : ∀ k, ∀ t ∈ T k, m < t.1 ∧ m < t.2)
    (hf : ∀ k, ∀ t ∈ T k, ∀ t' ∈ T k, t.1 = t'.1 → t = t') (hg : ∀ k, ∀ t ∈ T k, ∀ t' ∈ T k, t.2 = t'.2 → t = t')
    (S : Finset ℕ) : IsPairs L N s ε m (S.biUnion T) := by
  have pick : ∀ t ∈ S.biUnion T, ∃ k, t ∈ T k := fun t ht => by
    obtain ⟨k, -, hk⟩ := Finset.mem_biUnion.1 ht; exact ⟨k, hk⟩
  refine ⟨fun t ht => ?_, fun t ht => ?_, fun t ht => ?_, fun t ht => ?_, fun t ht t' ht' h => ?_,
    fun t ht t' ht' h => ?_, fun t ht t' ht' => ?_⟩ <;> obtain ⟨k, hk⟩ := pick t ht
  · exact hp k t hk
  · exact h1 k t hk
  · exact hm k t hk
  · have a := abs_lt.1 (hT k t hk).1
    have b := abs_lt.1 (hT k t hk).2
    rw [abs_lt]; constructor <;> linarith
  · obtain ⟨l, hl⟩ := pick t' ht'
    obtain rfl := (hT k t hk).eq_fst hs hδ (hT l t' hl) h
    exact hf k t hk t' hl h
  · obtain ⟨l, hl⟩ := pick t' ht'
    obtain rfl := (hT k t hk).eq_snd hs hδ (hT l t' hl) h
    exact hg k t hk t' hl h
  · obtain ⟨l, hl⟩ := pick t' ht'
    exact (hT k t hk).ne hs hδ (hT l t' hl)

end Tauberian
