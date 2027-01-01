import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Products of a sequence with a reflection

Let `a_0, …, a_{N-1} ≥ 0` be a sequence with `a_0 = 1` that decreases up to `N/6`, increases up to `5N/6` and decreases afterwards, and suppose that
`a_i a_{N-1-i} = N`. The absolute values of the products `(1 - q) ⋯ (1 - q^i)` at `q = e^{2πi/N}` have these properties. Let `A` be a bound for the
squares `a_i²`.

* `sq_mul_le`: `a_l² a_j ≤ N² A` if `l + j ≤ N - 2`.
* `cube_mul_le`: `a_l³ a_y ≤ N A` if `y` lies between `N/6` and `N - 1 - l`.

*Proof.* Of two indices with sum at most `N - 2` one is at most `(N - 2)/2`, and there `a ≤ N` by the reflection. Between `N/6` and `N - 1 - l` the
sequence is monotone, so `a_y ≤ a_{N-1-l} = N / a_l`, except if `N - 1 - l > 5N/6`; then `a_l ≤ 1`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.ReflectedUnimodal

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {N : ℕ} {a : ℕ → R} {A : R}

/-- The hypotheses on the sequence. -/
structure Shape (N : ℕ) (a : ℕ → R) (A : R) : Prop where
  pos : 0 < N
  nonneg : ∀ i, 0 ≤ a i
  zero : a 0 = 1
  dec : ∀ i j, i ≤ j → 6 * j ≤ N → a j ≤ a i
  inc : ∀ i j, i ≤ j → N ≤ 6 * (i + 1) → 6 * j ≤ 5 * N → a i ≤ a j
  refl : ∀ i j, i + j + 1 = N → a i * a j = N
  bound : ∀ i < N, a i ^ 2 ≤ A

namespace Shape
variable (h : Shape N a A)
include h

theorem one_le_cast : (1 : R) ≤ N := by exact_mod_cast h.pos

theorem one_le : 1 ≤ A := by simpa [h.zero] using h.bound 0 h.pos

theorem le {l : ℕ} (hl : l < N) : a l ≤ A := by
  rcases le_total (a l) 1 with h1 | h1
  · exact h1.trans h.one_le
  · refine le_trans ?_ (h.bound l hl)
    rw [sq]; exact le_mul_of_one_le_left (h.nonneg l) h1

theorem half {m : ℕ} (hm : 2 * (m + 1) ≤ N) : a m ≤ N := by
  have hN := h.one_le_cast
  rcases le_total (6 * m) N with h1 | h1
  · exact (h.dec 0 m (Nat.zero_le _) h1).trans (h.zero ▸ hN)
  · have h2 := h.inc m (N - 1 - m) (by omega) (by omega) (by omega)
    have h3 := h.refl m (N - 1 - m) (by omega)
    have h4 : a m * a m ≤ N := h3 ▸ mul_le_mul_of_nonneg_left h2 (h.nonneg m)
    by_contra h5
    have h5 := not_le.1 h5
    nlinarith [h.nonneg m]

theorem sq_mul_le {l j : ℕ} (hlj : l + j + 2 ≤ N) : a l ^ 2 * a j ≤ N ^ 2 * A := by
  have hN := h.one_le_cast
  have hA : 0 ≤ A := zero_le_one.trans h.one_le
  rcases le_total l j with h1 | h1
  · exact mul_le_mul (pow_le_pow_left₀ (h.nonneg l) (h.half (by omega)) 2) (h.le (by omega)) (h.nonneg j) (by positivity)
  · refine (mul_le_mul (h.bound l (by omega)) (h.half (by omega)) (h.nonneg j) hA).trans ?_
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_right (le_self_pow₀ hN two_ne_zero) hA

theorem cube_mul_le {m l y : ℕ} (hm : 6 * m ≤ N) (hm' : N < 6 * (m + 1)) (hl : l < N)
    (hy : N - 1 - l ≤ y ∧ y < m ∨ m ≤ y ∧ y < N - 1 - l) : a l ^ 3 * a y ≤ N * A := by
  have hN := h.one_le_cast
  have h2 := h.refl l (N - 1 - l) (by omega)
  have h3 : a y ≤ a (N - 1 - l) → a l ^ 3 * a y ≤ N * A := fun h4 => by
    refine (mul_le_mul_of_nonneg_left h4 (pow_nonneg (h.nonneg l) 3)).trans ?_
    rw [show a l ^ 3 * a (N - 1 - l) = N * a l ^ 2 by rw [← h2]; ring]
    exact mul_le_mul_of_nonneg_left (h.bound l hl) (by linarith)
  rcases hy with ⟨h4, h5⟩ | ⟨h4, h5⟩
  · exact h3 (h.dec _ _ h4 (by omega))
  · rcases le_total (6 * (N - 1 - l)) (5 * N) with h6 | h6
    · exact h3 (h.inc _ _ h5.le (by omega) h6)
    · have h7 : a l ≤ 1 := h.zero ▸ h.dec 0 l (Nat.zero_le _) (by omega)
      exact mul_le_mul ((pow_le_one₀ (h.nonneg l) h7).trans hN) (h.le (by omega)) (h.nonneg y) (by linarith)

end Shape

end MathlibExt.ReflectedUnimodal
