/-
  Euclidean patches as a small-label regime, with q setting the curvature scale.

  Model (issue #7895).  Take the representation labels of `U_q(sl₂)` as the
  "points", and measure the size of the ball of radius `n` by the Plancherel
  volume `V(n) = Σ_{m=1}^{n} [m]_q²` (sum of squared quantum dimensions).  At
  `q = 1` this is the Kirillov picture: `[m]_1 = m`, coadjoint orbits are spheres
  in `su(2)* ≅ ℝ³`, and `V(n) = n(n+1)(2n+1)/6` grows like `n³` — growth
  dimension 3.  For `q > 1` the growth turns exponential.

  The balanced quantum integer is `[n]_q = Σ_{k<n} q^{n−1−2k}`.  This file proves

  * `qint_ge_n`        : `n ≤ [n]_q`               (for `q > 0`),
  * `qint_le`          : `[n]_q ≤ n · q^{n−1}`     (for `q ≥ 1`),
  * `qint_ge_pow`      : `q^{n−1} ≤ [n]_q`         (for `q > 0`),

  so on labels with `q^{n−1}` close to `1` — i.e. `(n−1) log q` small — the
  quantum dimension is `n` up to a factor `q^{n−1}`: a flat (cubic-growth)
  patch, with relative error controlled by `n log q`.  Beyond the scale
  `n ~ 1 / log q` the growth is at least `q^{2(n−1)}`: exponential, the
  hallmark of negative curvature.  So `1 / log q` is the curvature length.

  This is a statement about the label space, not about physical space; reading
  it as the latter is the open conjecture of the analysis doc.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace QOU.Optimization.QIntGrowth

open Finset

variable {R : Type*} [CommRing R]

/-- The balanced quantum integer `[n]_q = Σ_{k<n} q^{(n−1−2k)}`, for a unit `q` of a commutative ring. -/
def qint (n : ℕ) (q : Rˣ) : R :=
  ∑ k ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R)

/-- Reflection `k ↦ n−1−k` negates the exponent. -/
theorem qint_reflect (n : ℕ) (q : Rˣ) :
    qint n q = ∑ k ∈ range n, ((q ^ (-((n : ℤ) - 1 - 2 * k)) : Rˣ) : R) := by
  unfold qint
  rw [← sum_range_reflect]
  refine sum_congr rfl (fun k hk => ?_)
  have hk' : k < n := mem_range.mp hk
  congr 2
  rw [show ((n - 1 - k : ℕ) : ℤ) = (n : ℤ) - 1 - k by omega]
  ring

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem inv_pos_of_pos {x : Rˣ} (hx : 0 < (x : R)) : 0 < ((x⁻¹ : Rˣ) : R) :=
  (pos_iff_pos_of_mul_pos (by rw [Units.mul_inv]; exact one_pos)).1 hx

theorem zpow_val_pos {x : Rˣ} (hx : 0 < (x : R)) (n : ℤ) : 0 < ((x ^ n : Rˣ) : R) := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · rw [zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hx m
  · rw [zpow_neg, zpow_natCast]
    exact inv_pos_of_pos (by rw [Units.val_pow_eq_pow_val]; exact pow_pos hx m)

/-- `x + x⁻¹ ≥ 2` for a unit `x > 0`. -/
theorem add_inv_ge_two {x : Rˣ} (hx : 0 < (x : R)) : 2 ≤ (x : R) + ((x⁻¹ : Rˣ) : R) := by
  have h : 0 ≤ ((x : R) - 1) ^ 2 * ((x⁻¹ : Rˣ) : R) :=
    mul_nonneg (sq_nonneg _) (inv_pos_of_pos hx).le
  linear_combination h + ((x : R) - 2) * x.mul_inv

/-- **`n ≤ [n]_q`** for `q > 0`. -/
theorem qint_ge_n (n : ℕ) {q : Rˣ} (hq : 0 < (q : R)) : (n : R) ≤ qint n q := by
  have h2 : 2 * qint n q = ∑ k ∈ range n,
      (((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R) + ((q ^ (-((n : ℤ) - 1 - 2 * k)) : Rˣ) : R)) := by
    rw [sum_add_distrib, ← qint_reflect]
    unfold qint
    ring
  have hsum : ∑ _k ∈ range n, (2 : R) ≤ ∑ k ∈ range n,
      (((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R) + ((q ^ (-((n : ℤ) - 1 - 2 * k)) : Rˣ) : R)) :=
    sum_le_sum fun k _ => by rw [zpow_neg]; exact add_inv_ge_two (zpow_val_pos hq _)
  simp only [sum_const, card_range, nsmul_eq_mul] at hsum
  linarith

/-- **`[n]_q ≤ n · q^{n−1}`** for `q ≥ 1`. -/
theorem qint_le (n : ℕ) {q : Rˣ} (hq : 1 ≤ (q : R)) :
    qint n q ≤ n * ((q ^ ((n : ℤ) - 1) : Rˣ) : R) := by
  have hq0 : 0 < (q : R) := one_pos.trans_le hq
  have hterm : ∀ k ∈ range n,
      ((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R) ≤ ((q ^ ((n : ℤ) - 1) : Rˣ) : R) := by
    intro k _
    have e : q ^ ((n : ℤ) - 1) = q ^ ((n : ℤ) - 1 - 2 * k) * q ^ (2 * k) := by
      rw [← zpow_natCast, ← zpow_add]; congr 1; push_cast; ring
    rw [e, Units.val_mul, Units.val_pow_eq_pow_val]
    exact le_mul_of_one_le_right (zpow_val_pos hq0 _).le (one_le_pow₀ hq)
  calc qint n q ≤ ∑ _k ∈ range n, ((q ^ ((n : ℤ) - 1) : Rˣ) : R) := sum_le_sum hterm
    _ = n * ((q ^ ((n : ℤ) - 1) : Rˣ) : R) := by simp [sum_const, card_range, nsmul_eq_mul]

/-- **`q^{n−1} ≤ [n]_q`** for `q > 0` and `n ≥ 1` (the `k = 0` term). -/
theorem qint_ge_pow {n : ℕ} (hn : 1 ≤ n) {q : Rˣ} (hq : 0 < (q : R)) :
    ((q ^ ((n : ℤ) - 1) : Rˣ) : R) ≤ qint n q := by
  have h0 : (0 : ℕ) ∈ range n := mem_range.mpr (by omega)
  have := single_le_sum (f := fun k : ℕ => ((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R))
    (fun k _ => (zpow_val_pos hq _).le) h0
  simpa [qint] using this

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The Plancherel volume of the label ball of radius `n`. -/
def vol (n : ℕ) (q : Rˣ) : R := ∑ m ∈ range n, qint (m + 1) q ^ 2

/-- **Cubic floor**: `V(n) ≥ Σ_{m ≤ n} m²`, the `q = 1` (Euclidean, Kirillov)
volume, which grows like `n³/3`. -/
theorem vol_ge_classical (n : ℕ) {q : Rˣ} (hq : 0 < (q : R)) :
    ∑ m ∈ range n, ((m : R) + 1) ^ 2 ≤ vol n q := by
  refine sum_le_sum (fun m _ => ?_)
  have h := qint_ge_n (m + 1) hq
  push_cast at h
  exact pow_le_pow_left₀ (by positivity) h 2

/-- **Exponential floor** for `q > 1`: `V(n) ≥ q^{2(n−1)}`. -/
theorem vol_ge_exp {n : ℕ} (hn : 1 ≤ n) {q : Rˣ} (hq : 0 < (q : R)) :
    ((q ^ ((n : ℤ) - 1) : Rˣ) : R) ^ 2 ≤ vol n q := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact (pow_le_pow_left₀ (zpow_val_pos hq _).le (qint_ge_pow hn hq) 2).trans
    (single_le_sum (f := fun m : ℕ => qint (m + 1) q ^ 2) (fun m _ => sq_nonneg _)
      (mem_range.mpr m.lt_succ_self))

/-- **Growth bounds for the symmetric `q`-integers**, every item of
`prop:quantum-integer-growth-bounds`, for a positive unit `q` of an ordered commutative ring. -/
theorem quantum_integer_growth_bounds {q : Rˣ} (hq : 0 < (q : R)) :
    (∀ n : ℕ, (n : R) ≤ qint n q) ∧
    (1 ≤ (q : R) → ∀ n : ℕ, qint n q ≤ n * ((q ^ ((n : ℤ) - 1) : Rˣ) : R)) ∧
    (∀ n : ℕ, 1 ≤ n → ((q ^ ((n : ℤ) - 1) : Rˣ) : R) ≤ qint n q) ∧
    (∀ n : ℕ, ∑ m ∈ range n, ((m : R) + 1) ^ 2 ≤ ∑ m ∈ range n, qint (m + 1) q ^ 2) ∧
    ∀ n : ℕ, 1 ≤ n →
      ((q ^ (2 * ((n : ℤ) - 1)) : Rˣ) : R) ≤ ∑ m ∈ range n, qint (m + 1) q ^ 2 := by
  refine ⟨fun n => qint_ge_n n hq, fun h n => qint_le n h, fun n hn => qint_ge_pow hn hq,
    fun n => vol_ge_classical n hq, fun n hn => ?_⟩
  have h := vol_ge_exp hn hq
  rwa [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul, mul_comm] at h

end QOU.Optimization.QIntGrowth
