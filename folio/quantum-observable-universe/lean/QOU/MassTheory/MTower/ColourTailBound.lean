import QOU.Core.QStepIdentities
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.GeomSum

/-!
# An explicit colour-tail bound for the mass formula `M(W) = Σ_k τ(P_k) F(1/R̂_k(W))`

M_tower lead, 2026-11-30: truncating the colour sum at `K` costs at most `Σ_{k>K} τ(P_k)` times a bound
on `|F|`, because `0 < 1/R̂_k ≤ 1` (Cauchy–Schwarz). No `q-6j` engine, no `Coev`; evaluation layer.

* **Closed form** (`tail_step`, `partial_sum_eq`): with `t = [2] = q + q⁻¹`, `h = q − q⁻¹`, the weights
  `τ_k = [k+1]/t^k` (balanced `[n]`, `QOU.Core.QStepIdentities.bal`) have partial sums
  `Σ_{k ≤ K} τ_k = t² − T(K)`, `T(K) = (t/h)(q² (q/t)^{K+1} − q⁻² (qt)^{−(K+1)})`, so `Σ_k τ_k = [2]²`.
* **Explicit rate** (`tail_bounds`): for `q > 1`, `0 ≤ T(K) ≤ (t q²/h)(q/t)^{K+1}`, with `q/t < 1`.
* **Truncation** (`truncation_bound`): if `|F_k| ≤ C` then `|Σ_{K<k≤N} τ_k F_k| ≤ C·T(K)` for every
  `N ≥ K`, uniformly in `N` (a Cauchy bound with no completeness used).
* **`f ≤ x`** (`dilogq_partial_le`): for the `q`-dilogarithm in its product form
  `f(x) = h Σ_m ln(1 + x q^{−1−2m})`, every partial sum is `≤ x` on `x ≥ 0`, because `ln(1+y) ≤ y` and
  `h q⁻¹ Σ_m q^{−2m} ≤ h q⁻¹/(1 − q⁻²) = 1`. So `0 ≤ f ≤ x ≤ 1` on `[0,1]` (`C = 1` for `F = f`), and
  `−f(1) ≤ g ≤ 0` for `g = f − f(1)` (`C = f(1) ≤ 1`).

At `q₀` (probe `computations/probes/mtower/f8_colour_tail_probe.py`): `q/t = 0.55198…`,
`Σ τ_k = [2]² = 4.04371…`; relative tail `T(K)/[2]² ≤ 10⁻¹⁵` first at `K = 59`; at `K = 29` it is
`5.3·10⁻⁸`.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourTailBound

open QOU.Core.QStepIdentities Finset

variable {K : Type*} [Field K]

/-- `T(K) = (t/h)(q²(q/t)^{K+1} − q⁻²(qt)^{−(K+1)})`, written with `t/h = (q²+1)/(q²−1)`,
`q/t = q²/(q²+1)` and `qt = q²+1`. -/
def tail (q : K) (n : ℕ) : K :=
  (q ^ 2 + 1) / (q ^ 2 - 1) *
    (q ^ 2 * (q ^ 2 / (q ^ 2 + 1)) ^ (n + 1) - (q ^ 2)⁻¹ * ((q ^ 2 + 1) ^ (n + 1))⁻¹)

/-- `τ_k = [k+1]/[2]^k`. -/
def tau (q : K) (k : ℕ) : K := bal (q + q⁻¹) (k + 1) / (q + q⁻¹) ^ k

theorem bal_eq {q : K} (hq : q ≠ 0) (hh : q - q⁻¹ ≠ 0) (n : ℕ) :
    bal (q + q⁻¹) n = (q ^ n - q⁻¹ ^ n) / (q - q⁻¹) := by
  rw [eq_div_iff hh, mul_comm]; exact bal_closed (mul_inv_cancel₀ hq) n

theorem tau_eq {q : K} (hq : q ≠ 0) (hh : q - q⁻¹ ≠ 0) (k : ℕ) :
    tau q k = (q ^ (k + 1) - (q ^ (k + 1))⁻¹) / ((q ^ 2 - 1) / q) / ((q ^ 2 + 1) / q) ^ k := by
  unfold tau; rw [bal_eq hq hh, inv_pow]
  congr 2
  · field_simp
  · congr 1; field_simp

/-- One step of the tail: `T(K) − T(K+1) = τ_{K+1}`. -/
theorem tail_step {q : K} (hq : q ≠ 0) (hh : q - q⁻¹ ≠ 0) (hp : q ^ 2 + 1 ≠ 0) (n : ℕ) :
    tail q n - tail q (n + 1) = tau q (n + 1) := by
  have hm : q ^ 2 - 1 ≠ 0 := by
    intro h0; apply hh; field_simp; linear_combination h0
  rw [tau_eq hq hh, tail, tail]
  simp only [div_pow, pow_succ]
  field_simp
  ring

theorem tail_zero {q : K} (hq : q ≠ 0) (hh : q - q⁻¹ ≠ 0) (hp : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) ^ 2 - tail q 0 = tau q 0 := by
  have hm : q ^ 2 - 1 ≠ 0 := by
    intro h0; apply hh; field_simp; linear_combination h0
  have e1 : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
  rw [tau_eq hq hh, tail, e1]
  simp only [zero_add, pow_one, pow_zero, div_one]
  field_simp
  ring

/-- **Closed form of the partial sums:** `Σ_{k ≤ K} τ_k = [2]² − T(K)`. -/
theorem partial_sum_eq {q : K} (hq : q ≠ 0) (hh : q - q⁻¹ ≠ 0) (hp : q ^ 2 + 1 ≠ 0) (n : ℕ) :
    ∑ k ∈ range (n + 1), tau q k = (q + q⁻¹) ^ 2 - tail q n := by
  induction n with
  | zero => simp [tail_zero hq hh hp]
  | succ n ih =>
    rw [sum_range_succ, ih, ← tail_step hq hh hp n]; ring

section Order

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **Explicit rate.** For `q > 1`: `0 ≤ T(K) ≤ ((q²+1)/(q²−1)) q² (q²/(q²+1))^{K+1}`,
and the ratio `q/t = q²/(q²+1)` lies in `(0, 1)`. -/
theorem tail_bounds {q : K} (hq : 1 < q) (n : ℕ) :
    0 ≤ tail q n ∧
      tail q n ≤ (q ^ 2 + 1) / (q ^ 2 - 1) * (q ^ 2 * (q ^ 2 / (q ^ 2 + 1)) ^ (n + 1)) ∧
      0 < q ^ 2 / (q ^ 2 + 1) ∧ q ^ 2 / (q ^ 2 + 1) < 1 := by
  have hq0 : 0 < q := by linarith
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hp : 0 < q ^ 2 + 1 := by positivity
  have hm : 0 < q ^ 2 - 1 := by linarith
  have hr0 : 0 < q ^ 2 / (q ^ 2 + 1) := by positivity
  have hr1 : q ^ 2 / (q ^ 2 + 1) < 1 := (div_lt_one hp).mpr (by linarith)
  have hc : 0 < (q ^ 2 + 1) / (q ^ 2 - 1) := div_pos hp hm
  have hcmp : (q ^ 2)⁻¹ * ((q ^ 2 + 1) ^ (n + 1))⁻¹ ≤ q ^ 2 * (q ^ 2 / (q ^ 2 + 1)) ^ (n + 1) := by
    rw [div_pow, div_eq_mul_inv ((q ^ 2) ^ (n + 1)), ← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have h1 : (q ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq2.le
    have h2 : 1 ≤ q ^ 2 * (q ^ 2) ^ (n + 1) :=
      one_le_mul_of_one_le_of_one_le hq2.le (one_le_pow₀ hq2.le)
    linarith
  have hs : 0 ≤ (q ^ 2)⁻¹ * ((q ^ 2 + 1) ^ (n + 1))⁻¹ := by positivity
  refine ⟨?_, ?_, hr0, hr1⟩
  · unfold tail; exact mul_nonneg hc.le (by linarith)
  · unfold tail; exact mul_le_mul_of_nonneg_left (by linarith) hc.le

theorem tau_nonneg {q : K} (hq : 1 < q) (k : ℕ) : 0 ≤ tau q k := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  unfold tau
  rw [bal_eq hq0.ne' hh.ne']
  apply div_nonneg _ (by positivity)
  apply div_nonneg _ hh.le
  rw [sub_nonneg, inv_pow]
  have h1 : 1 ≤ q ^ (k + 1) := one_le_pow₀ hq.le
  have h2 : (q ^ (k + 1))⁻¹ ≤ 1 := inv_le_one_of_one_le₀ h1
  linarith

/-- **Truncation bound, uniform in `N`.** If `|F_k| ≤ C`, then for `n ≤ N`,
`|Σ_{n < k ≤ N} τ_k F_k| ≤ C · T(n)`. -/
theorem truncation_bound {q : K} (hq : 1 < q) (F : ℕ → K) (C : K)
    (hF : ∀ k, |F k| ≤ C) {n N : ℕ} (hnN : n ≤ N) :
    |∑ k ∈ Ioc n N, tau q k * F k| ≤ C * tail q n := by
  have hq0 : 0 < q := by linarith
  have hh : q - q⁻¹ ≠ 0 := by have := inv_lt_one_of_one_lt₀ hq; linarith
  have hp : q ^ 2 + 1 ≠ 0 := by positivity
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hF 0)
  have hsum : ∑ k ∈ Ioc n N, tau q k = tail q n - tail q N := by
    have hA := partial_sum_eq hq0.ne' hh hp N
    have hB := partial_sum_eq hq0.ne' hh hp n
    have hsplit : ∑ k ∈ range (n + 1), tau q k + ∑ k ∈ Ioc n N, tau q k =
        ∑ k ∈ range (N + 1), tau q k := by
      have hI : Ioc n N = Ico (n + 1) (N + 1) := by
        ext k; simp only [Finset.mem_Ioc, Finset.mem_Ico]; omega
      rw [hI]
      exact Finset.sum_range_add_sum_Ico _ (by omega)
    linarith
  calc |∑ k ∈ Ioc n N, tau q k * F k| ≤ ∑ k ∈ Ioc n N, |tau q k * F k| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ Ioc n N, tau q k * C := by
        apply sum_le_sum; intro k _
        rw [abs_mul, abs_of_nonneg (tau_nonneg hq k)]
        exact mul_le_mul_of_nonneg_left (hF k) (tau_nonneg hq k)
    _ = C * (tail q n - tail q N) := by rw [← sum_mul, hsum, mul_comm]
    _ ≤ C * tail q n := by
        have := (tail_bounds hq N).1
        nlinarith

end Order

/-! ## `f ≤ x` for the `q`-dilogarithm (product form), every partial sum -/

/-- For `q > 1`, `x ≥ 0` and every `M`: `(q − q⁻¹) Σ_{m<M} ln(1 + x q^{−1−2m}) ≤ x`. -/
theorem dilogq_partial_le {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) (M : ℕ) :
    (q - q⁻¹) * ∑ m ∈ range M, Real.log (1 + x * q⁻¹ * (q⁻¹ ^ 2) ^ m) ≤ x := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hqi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : 0 < q - q⁻¹ := by linarith
  set r := q⁻¹ ^ 2 with hr
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by rw [hr]; nlinarith
  have hlog : ∀ m ∈ range M, Real.log (1 + x * q⁻¹ * r ^ m) ≤ x * q⁻¹ * r ^ m := by
    intro m _
    have hy : 0 ≤ x * q⁻¹ * r ^ m := by positivity
    have := Real.log_le_sub_one_of_pos (by linarith : (0 : ℝ) < 1 + x * q⁻¹ * r ^ m)
    linarith
  have hgeom : (∑ m ∈ range M, r ^ m) * (1 - r) ≤ 1 := by
    have := geom_sum_mul_neg r M
    have hrM : 0 ≤ r ^ M := pow_nonneg hr0 M
    linarith
  have hgeom' : ∑ m ∈ range M, r ^ m ≤ 1 / (1 - r) := by
    rw [le_div_iff₀ (by linarith)]; exact hgeom
  -- (q − q⁻¹) q⁻¹ / (1 − q⁻²) = 1
  have hid : (q - q⁻¹) * q⁻¹ * (1 / (1 - r)) = 1 := by
    have hne : 1 - r ≠ 0 := by linarith
    have e : (q - q⁻¹) * q⁻¹ = 1 - r := by
      rw [hr, sub_mul, mul_inv_cancel₀ hq0.ne']; ring
    rw [e, mul_one_div, div_self hne]
  calc (q - q⁻¹) * ∑ m ∈ range M, Real.log (1 + x * q⁻¹ * r ^ m)
      ≤ (q - q⁻¹) * ∑ m ∈ range M, x * q⁻¹ * r ^ m :=
        mul_le_mul_of_nonneg_left (sum_le_sum hlog) hh.le
    _ = x * ((q - q⁻¹) * q⁻¹ * ∑ m ∈ range M, r ^ m) := by rw [← mul_sum]; ring
    _ ≤ x * ((q - q⁻¹) * q⁻¹ * (1 / (1 - r))) := by
        apply mul_le_mul_of_nonneg_left _ hx
        exact mul_le_mul_of_nonneg_left hgeom' (by positivity)
    _ = x := by rw [hid, mul_one]

end QOU.MTower.ColourTailBound
