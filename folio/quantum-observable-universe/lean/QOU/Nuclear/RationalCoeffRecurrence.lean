import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Rational fibre object ⇒ C-finite ladder coefficients (residue-A kernel grounding)

Residue-A unblock kernel work
(`docs/audits/2026-06-04-residue-a-unblock-kernel-scope.md` +
`docs/audits/2026-06-04-residue-a-kernel-deepening-plan.md`). The fibre object
`F(u) = Q_β/[Q_A·cos α_eff]` satisfies a `q`-difference equation
`F(qξ) = R(q,ξ)·F(ξ)`; if `F` is a *rational* function `P/Q`, its ladder
coefficients `c_k` are **C-finite** — they satisfy a constant-coefficient linear
recurrence whose characteristic polynomial is the reverse of the denominator
`Q`, and the poles of `F` (in particular the simple pole at `u_substrate`) are
the reciprocals of the characteristic roots.

This grounds the search "find the kernel `R`" ≡ "find the minimal denominator
`Q`". Its **contrapositive** is the pruning used by
`computations/qbeta/qbeta_ck_recurrence_first_cut.py`: the
canonical `c_2..c_10` admit no constant-coefficient recurrence of order ≤ 4, so
`F` is **not** a low-degree rational function — the kernel is genuinely
higher-order, and the productive direction is the canonical `c_11+` extraction
(or a categorical derivation of `Q_A·cos α_eff`'s zero), not more real-q /
root-of-unity forms.

* `pole_reciprocal_is_char_root` — a unit denominator root `u₀ : Rˣ` gives a
  root `u₀⁻¹` of the reversed (characteristic) polynomial.
* `CFinite` — the order-`d` recurrence over `[CommRing R]` (`IsUnit (q 0)`).
* `QOU.QBeta.recurrence_step` — the recurrence *solves for the leading term*: the
  "kernel produces `c_k` from the seed" engine in math form.

All verified sorry-free over `[CommRing R]` against mathlib (pinned `f897ebcf`, lean v4.24.0).
-/

open scoped BigOperators

namespace QOU.QBeta

/-- **Pole ⇒ reciprocal is a characteristic root.** If `u₀ : Rˣ` is a unit root
of the denominator polynomial `∑_{j≤d} q j · X^j`, then `u₀⁻¹` is a root of the
reversed (characteristic) polynomial `∑_{j≤d} q j · X^(d-j)`.

This is the `find R ≡ find minimal Q` grounding for the `c_k` recurrence: the
pole `u_substrate` of `F` is such a unit `u₀`, so `u₀⁻¹` is the dominant
characteristic root of the ladder recurrence — matching the empirical tail
ratio `c_{k+1}/c_k → 1/u_substrate ≈ 117.4`. -/
theorem pole_reciprocal_is_char_root {R : Type*} [CommRing R] (d : ℕ) (q : ℕ → R)
    (u₀ : Rˣ)
    (hroot : ∑ j ∈ Finset.range (d + 1), q j * (u₀ : R) ^ j = 0) :
    ∑ j ∈ Finset.range (d + 1), q j * (↑u₀⁻¹ : R) ^ (d - j) = 0 := by
  -- Pointwise: for `j ≤ d`, `(u₀⁻¹)^(d-j) = (u₀⁻¹)^d * u₀^j`, hence each summand
  -- equals `(u₀⁻¹)^d * (q j * u₀^j)`.
  have key : ∀ j ∈ Finset.range (d + 1),
      q j * (↑u₀⁻¹ : R) ^ (d - j) = (↑u₀⁻¹ : R) ^ d * (q j * (u₀ : R) ^ j) := by
    intro j hj
    have hjd : j ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
    have hcancel : (↑u₀⁻¹ : R) ^ j * (u₀ : R) ^ j = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    have hsplit : (↑u₀⁻¹ : R) ^ d = (↑u₀⁻¹ : R) ^ (d - j) * (↑u₀⁻¹ : R) ^ j := by
      rw [← pow_add, Nat.sub_add_cancel hjd]
    have heq : (↑u₀⁻¹ : R) ^ (d - j) = (↑u₀⁻¹ : R) ^ d * (u₀ : R) ^ j := by
      rw [hsplit, mul_assoc, hcancel, mul_one]
    rw [heq]; ring
  -- Factor `(u₀⁻¹)^d` out of the sum and apply the denominator-root hypothesis.
  have step : ∑ j ∈ Finset.range (d + 1), q j * (↑u₀⁻¹ : R) ^ (d - j)
            = (↑u₀⁻¹ : R) ^ d * ∑ j ∈ Finset.range (d + 1), q j * (u₀ : R) ^ j := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl key
  rw [step, hroot, mul_zero]

/-- `c` is **C-finite of order `d`** over `[CommRing R]` with denominator
coefficients `q` (`IsUnit (q 0)`): the defining constant-coefficient linear
recurrence of the coefficients of a proper rational `P/Q`. -/
def CFinite {R : Type*} [CommRing R] (d : ℕ) (q c : ℕ → R) : Prop :=
  IsUnit (q 0) ∧ ∀ n, d ≤ n → ∑ j ∈ Finset.range (d + 1), q j * c (n - j) = 0

/-- The C-finite recurrence **solves for the leading term**: for `n ≥ d` and an
explicit unit witness `q₀ : Rˣ` for `q 0`, the coefficient `c n` is determined
by the previous `d` values via the kernel `-q₀⁻¹ · q (j+1)`. This is the
"kernel produces `c_k` from the seed" engine — constructive over `[CommRing R]`. -/
theorem recurrence_step {R : Type*} [CommRing R] {d : ℕ} {q c : ℕ → R}
    (h : CFinite d q c) (q₀ : Rˣ) (hq₀ : (q₀ : R) = q 0) {n : ℕ} (hn : d ≤ n) :
    c n = -(↑q₀⁻¹ : R) * ∑ j ∈ Finset.range d, q (j + 1) * c (n - (j + 1)) := by
  obtain ⟨_, hrec⟩ := h
  have hsum := hrec n hn
  -- split the `j = 0` term off the front: `(∑_{j<d} q(j+1) c(n-(j+1))) + q 0 * c n = 0`
  rw [Finset.sum_range_succ', Nat.sub_zero, ← hq₀] at hsum
  calc c n = 1 * c n := (one_mul _).symm
    _ = ((↑q₀⁻¹ : R) * (q₀ : R)) * c n := by rw [Units.inv_mul]
    _ = -(↑q₀⁻¹ : R) * ∑ j ∈ Finset.range d, q (j + 1) * c (n - (j + 1)) := by
      linear_combination (↑q₀⁻¹ : R) * hsum

end QOU.QBeta
