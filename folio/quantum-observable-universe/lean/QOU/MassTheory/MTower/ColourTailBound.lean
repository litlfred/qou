import QOU.Core.QStepIdentities
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# An explicit colour-tail bound for the mass formula `M(W) = Σ_k τ(P_k) F(1/R̂_k(W))`

M_tower lead, 2026-11-30 (`qou-dk7p` §7c split): pure `[CommRing K]` / strict-ordered-ring
algebraic tail identities and Cauchy truncation bounds (`0` `Real.log`, `0` completeness). Base
ring (§7c, owner ruling 2026-11-27): a commutative ring, `q⁻¹` and `/` are `Ring.inverse`, with
`q`, `q² − 1`, `q² + 1` assumed units (automatic over an ordered field at `q > 1`).

* **Closed form** (`tail_step`, `partial_sum_eq`): with `t = [2] = q + q⁻¹`, `h = q − q⁻¹`, the weights
  `τ_k = [k+1]/t^k` (balanced `[n]`, `QOU.Core.QStepIdentities.bal`) have partial sums
  `Σ_{k ≤ K} τ_k = t² − T(K)`, `T(K) = (t/h)(q² (q/t)^{K+1} − q⁻² (qt)^{−(K+1)})`, so `Σ_k τ_k = [2]²`.
* **Explicit rate** (`tail_bounds`): for `q > 1`, `0 ≤ T(K) ≤ (t q²/h)(q/t)^{K+1}`, with `q/t < 1`.
* **Truncation** (`truncation_bound`): if `|F_k| ≤ C` then `|Σ_{K<k≤N} τ_k F_k| ≤ C·T(K)` for every
  `N ≥ K`, uniformly in `N` (a Cauchy bound with no completeness used).
* **Linear majorant** (`dilogq_linear_majorant_le`): over any strict ordered commutative ring `K`, for `q > 1` (`q` a unit) and
  `x ≥ 0`, `(q − q⁻¹) Σ_{m<M} x q⁻¹ (q⁻²)^m ≤ x`. The `Real.log` instantiation `dilogq_partial_le`
  lives in `QOU/Transcendental/MassTheory/MTower/ColourTailBoundReal.lean`.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourTailBound

open QOU.Core.QStepIdentities Finset

variable {K : Type*} [CommRing K]

/-- `T(K) = (t/h)(q²(q/t)^{K+1} − q⁻²(qt)^{−(K+1)})`, written with `t/h = (q²+1)/(q²−1)`,
`q/t = q²/(q²+1)` and `qt = q²+1`. -/
noncomputable def tail (q : K) (n : ℕ) : K :=
  (q ^ 2 + 1) * Ring.inverse (q ^ 2 - 1) *
    (q ^ 2 * (q ^ 2 * Ring.inverse (q ^ 2 + 1)) ^ (n + 1) -
      Ring.inverse (q ^ 2) * Ring.inverse ((q ^ 2 + 1) ^ (n + 1)))

/-- `τ_k = [k+1]/[2]^k`. -/
noncomputable def tau (q : K) (k : ℕ) : K :=
  bal (q + Ring.inverse q) (k + 1) * Ring.inverse ((q + Ring.inverse q) ^ k)

/-- `Ring.inverse a = b` from `a b = 1`. -/
theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  have := Ring.inverse_mul_cancel_left a b ha
  rwa [h, mul_one] at this

theorem bal_eq {q : K} (hq : IsUnit q) (hh : IsUnit (q - Ring.inverse q)) (n : ℕ) :
    bal (q + Ring.inverse q) n =
      (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q) := by
  rw [← bal_closed (Ring.mul_inverse_cancel _ hq) n, mul_comm (q - Ring.inverse q), mul_assoc,
    Ring.mul_inverse_cancel _ hh, mul_one]

/-- `[2]⁻¹ = q/(q² + 1)` and `(q − q⁻¹)⁻¹ = q/(q² − 1)`, and `q − q⁻¹` is a unit. -/
theorem inverse_two_and_h {q : K} (hq : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (q ^ 2 + 1) ∧
      Ring.inverse (q - Ring.inverse q) = q * Ring.inverse (q ^ 2 - 1) ∧
      IsUnit (q - Ring.inverse q) ∧ IsUnit (q + Ring.inverse q) := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eP : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hp
  have eM : (q ^ 2 - 1) * Ring.inverse (q ^ 2 - 1) = 1 := Ring.mul_inverse_cancel _ hm
  refine ⟨inverse_eq_of_mul_eq_one (by linear_combination Ring.inverse (q ^ 2 + 1) * e1 + eP),
    inverse_eq_of_mul_eq_one (by linear_combination eM - Ring.inverse (q ^ 2 - 1) * e1), ?_, ?_⟩
  · rw [show q - Ring.inverse q = (q ^ 2 - 1) * Ring.inverse q by linear_combination -q * e1]
    exact hm.mul hq.ringInverse
  · rw [show q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q by linear_combination -q * e1]
    exact hp.mul hq.ringInverse

theorem tau_eq {q : K} (hq : IsUnit q) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (k : ℕ) :
    tau q k = (q ^ (k + 1) - Ring.inverse (q ^ (k + 1))) *
      Ring.inverse ((q ^ 2 - 1) * Ring.inverse q) *
        Ring.inverse (((q ^ 2 + 1) * Ring.inverse q) ^ k) := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  obtain ⟨hT, hH, hh, -⟩ := inverse_two_and_h hq hm hp
  have eA : (q ^ 2 - 1) * Ring.inverse q = q - Ring.inverse q := by linear_combination q * e1
  have eB : (q ^ 2 + 1) * Ring.inverse q = q + Ring.inverse q := by linear_combination q * e1
  unfold tau
  rw [bal_eq hq hh, eA, eB, ← Ring.inverse_pow q]

theorem tail_step {q : K} (hq : IsUnit q) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (n : ℕ) : tail q n - tail q (n + 1) = tau q (n + 1) := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eP : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hp
  have eM : (q ^ 2 - 1) * Ring.inverse (q ^ 2 - 1) = 1 := Ring.mul_inverse_cancel _ hm
  obtain ⟨hT, hH, hh, -⟩ := inverse_two_and_h hq hm hp
  unfold tail tau
  rw [bal_eq hq hh, ← Ring.inverse_pow (q + Ring.inverse q), hT, hH,
    ← Ring.inverse_pow (q ^ 2 + 1), ← Ring.inverse_pow (q ^ 2 + 1), ← Ring.inverse_pow q]
  have h2 : ∀ m : ℕ, (q ^ 2) ^ m = (q ^ m) ^ 2 := fun m => by rw [← pow_mul, ← pow_mul, mul_comm]
  have eAB : q ^ n * Ring.inverse q ^ n = 1 := by rw [← mul_pow, e1, one_pow]
  simp only [mul_pow, pow_add, pow_one, h2]
  generalize q ^ n = A at eAB ⊢
  generalize Ring.inverse q ^ n = B at eAB ⊢
  generalize Ring.inverse (q ^ 2 + 1) ^ n = C
  · linear_combination (C*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)*(q*Ring.inverse q
      + 1)*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) - 1)*(q^6*A^2
      + q^2*A*B*Ring.inverse q^2 - q^2*Ring.inverse q^2 - Ring.inverse q^2)) * e1
      + (-q^2*C*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)*(q^6*A^2
      + q^2*A*B*Ring.inverse q^2 - q^2*Ring.inverse q^2 - Ring.inverse q^2)) * eP
      + (q^2*C*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2*Ring.inverse (q ^ 2 - 1)*(q^2 + 1)) * eAB

theorem tail_zero {q : K} (hq : IsUnit q) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1)) :
    (q + Ring.inverse q) ^ 2 - tail q 0 = tau q 0 := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eP : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hp
  have eM : (q ^ 2 - 1) * Ring.inverse (q ^ 2 - 1) = 1 := Ring.mul_inverse_cancel _ hm
  unfold tail tau
  simp only [zero_add, pow_one, pow_zero, Ring.inverse_one, mul_one]
  rw [show bal (q + Ring.inverse q) 1 = 1 from rfl, ← Ring.inverse_pow q]
  · linear_combination (q^7*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)
      + 2*q^6*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)
      + q^6*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)
      + q^5*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)
      + q^5*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)
      + q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1)
      + q^4*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 2 - 1) - q^3*Ring.inverse q
      - 2*q^2*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 2 - 1) - 2*q^2*Ring.inverse q^2 - q^2
      - q*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 2 - 1) - q*Ring.inverse q^3 - q*Ring.inverse q
      - Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 2 - 1) - Ring.inverse q^2
      + 1) * e1 + (-q^2*Ring.inverse q^2*(q + Ring.inverse q - 1)*(q + Ring.inverse q + 1)) * eP
      + (-q^2*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)*(q^2 + 1)*(q + Ring.inverse q - 1)*(q
      + Ring.inverse q + 1)) * eM

/-- **Closed form of the partial sums:** `Σ_{k ≤ K} τ_k = [2]² − T(K)`. -/
theorem partial_sum_eq {q : K} (hq : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (n : ℕ) :
    ∑ k ∈ range (n + 1), tau q k = (q + Ring.inverse q) ^ 2 - tail q n := by
  induction n with
  | zero => simp [tail_zero hq hm hp]
  | succ n ih =>
    rw [sum_range_succ, ih, ← tail_step hq hm hp n]; ring

section Order

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- In a strict ordered ring the inverse of a positive unit is positive. -/
theorem inverse_pos_of_isUnit {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  by_contra hn; push_neg at hn; nlinarith

/-- **Explicit rate.** For `q > 1`: `0 ≤ T(K) ≤ ((q²+1)/(q²−1)) q² (q²/(q²+1))^{K+1}`,
and the ratio `q/t = q²/(q²+1)` lies in `(0, 1)`. -/
theorem tail_bounds {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (n : ℕ) :
    0 ≤ tail q n ∧
      tail q n ≤ (q ^ 2 + 1) * Ring.inverse (q ^ 2 - 1) *
        (q ^ 2 * (q ^ 2 * Ring.inverse (q ^ 2 + 1)) ^ (n + 1)) ∧
      0 < q ^ 2 * Ring.inverse (q ^ 2 + 1) ∧ q ^ 2 * Ring.inverse (q ^ 2 + 1) < 1 := by
  have hq0 : 0 < q := by linarith
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hpp : 0 < q ^ 2 + 1 := by positivity
  have hmm : 0 < q ^ 2 - 1 := by linarith
  have hiP := inverse_pos_of_isUnit hpp hp
  have hiM := inverse_pos_of_isUnit hmm hm
  have hiq := inverse_pos_of_isUnit hq0 hu
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  have eP : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hp
  have hr0 : 0 < q ^ 2 * Ring.inverse (q ^ 2 + 1) := by positivity
  have hr1 : q ^ 2 * Ring.inverse (q ^ 2 + 1) < 1 := by nlinarith
  have hc : 0 < (q ^ 2 + 1) * Ring.inverse (q ^ 2 - 1) := by positivity
  have hiq1 : Ring.inverse q ≤ 1 := by nlinarith
  have hcmp : Ring.inverse (q ^ 2) * Ring.inverse ((q ^ 2 + 1) ^ (n + 1)) ≤
      q ^ 2 * (q ^ 2 * Ring.inverse (q ^ 2 + 1)) ^ (n + 1) := by
    rw [← Ring.inverse_pow q, ← Ring.inverse_pow (q ^ 2 + 1), mul_pow, ← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have h1 : Ring.inverse q ^ 2 ≤ 1 := pow_le_one₀ hiq.le hiq1
    have h2 : 1 ≤ q ^ 2 * (q ^ 2) ^ (n + 1) :=
      one_le_mul_of_one_le_of_one_le hq2.le (one_le_pow₀ hq2.le)
    linarith
  have hs : 0 ≤ Ring.inverse (q ^ 2) * Ring.inverse ((q ^ 2 + 1) ^ (n + 1)) := by
    rw [← Ring.inverse_pow q, ← Ring.inverse_pow (q ^ 2 + 1)]; positivity
  refine ⟨?_, ?_, hr0, hr1⟩
  · unfold tail; exact mul_nonneg hc.le (by linarith)
  · unfold tail; exact mul_le_mul_of_nonneg_left (by linarith) hc.le

theorem tau_nonneg {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (k : ℕ) : 0 ≤ tau q k := by
  have hq0 : 0 < q := by linarith
  obtain ⟨hT, hH, hh, -⟩ := inverse_two_and_h hu hm hp
  have hiq := inverse_pos_of_isUnit hq0 hu
  have hiP := inverse_pos_of_isUnit (by positivity : (0 : K) < q ^ 2 + 1) hp
  have hiM := inverse_pos_of_isUnit (by nlinarith : (0 : K) < q ^ 2 - 1) hm
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  unfold tau
  rw [bal_eq hu hh, hH, ← Ring.inverse_pow (q + Ring.inverse q), hT]
  apply mul_nonneg (mul_nonneg _ (by positivity)) (by positivity)
  rw [sub_nonneg]
  have hiq1 : Ring.inverse q ≤ 1 := by nlinarith
  have h1 : 1 ≤ q ^ (k + 1) := one_le_pow₀ hq.le
  have h2 : Ring.inverse q ^ (k + 1) ≤ 1 := pow_le_one₀ hiq.le hiq1
  linarith

/-- **Truncation bound, uniform in `N`.** If `|F_k| ≤ C`, then for `n ≤ N`,
`|Σ_{n < k ≤ N} τ_k F_k| ≤ C · T(n)`. -/
theorem truncation_bound {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (F : ℕ → K) (C : K)
    (hF : ∀ k, |F k| ≤ C) {n N : ℕ} (hnN : n ≤ N) :
    |∑ k ∈ Ioc n N, tau q k * F k| ≤ C * tail q n := by
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hF 0)
  have hsum : ∑ k ∈ Ioc n N, tau q k = tail q n - tail q N := by
    have hA := partial_sum_eq hu hm hp N
    have hB := partial_sum_eq hu hm hp n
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
        rw [abs_mul, abs_of_nonneg (tau_nonneg hq hu hm hp k)]
        exact mul_le_mul_of_nonneg_left (hF k) (tau_nonneg hq hu hm hp k)
    _ = C * (tail q n - tail q N) := by rw [← sum_mul, hsum, mul_comm]
    _ ≤ C * tail q n := by
        have := (tail_bounds hq hu hm hp N).1
        nlinarith

/-- **Ordered-ring linear majorant** behind `dilogq_partial_le`: for `q > 1` (a unit), `x ≥ 0`,
and every `M`, `(q − q⁻¹) Σ_{m<M} x q⁻¹ (q⁻²)^m ≤ x` (`0` `Real.log`). -/
theorem dilogq_linear_majorant_le {q x : K} (hq : 1 < q) (hu : IsUnit q) (hx : 0 ≤ x) (M : ℕ) :
    (q - Ring.inverse q) * ∑ m ∈ range M, (x * Ring.inverse q * (Ring.inverse q ^ 2) ^ m) ≤ x := by
  have hq0 : 0 < q := by linarith
  have hqi0 := inverse_pos_of_isUnit hq0 hu
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  have hqi1 : Ring.inverse q < 1 := by nlinarith
  set r := Ring.inverse q ^ 2 with hr
  have hr0 : 0 ≤ r := by positivity
  have hgeom : (∑ m ∈ range M, r ^ m) * (1 - r) ≤ 1 := by
    have := geom_sum_mul_neg r M
    have hrM : 0 ≤ r ^ M := pow_nonneg hr0 M
    linarith
  have e : (q - Ring.inverse q) * Ring.inverse q = 1 - r := by
    rw [hr]; linear_combination e1
  calc (q - Ring.inverse q) * ∑ m ∈ range M, (x * Ring.inverse q * r ^ m)
      = x * ((∑ m ∈ range M, r ^ m) * ((q - Ring.inverse q) * Ring.inverse q)) := by
        rw [← mul_sum]; ring
    _ = x * ((∑ m ∈ range M, r ^ m) * (1 - r)) := by rw [e]
    _ ≤ x * 1 := mul_le_mul_of_nonneg_left hgeom hx
    _ = x := mul_one x

end Order

end QOU.MTower.ColourTailBound
