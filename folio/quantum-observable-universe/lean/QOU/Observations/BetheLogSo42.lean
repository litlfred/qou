import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The Bethe log in the so(4,2) picture: the Sturmian filtration and the Lerch-to-log filter

Two algebraic layers under the hydrogen Bethe logarithm `ln k₀`, each proved exactly at every finite
stage over a field (or a commutative ring), with no limit, no analytic input and no measured value.

**so(4,2) / Sturmian layer.** Maclay (arXiv 2305.18229, eq. 297-302) and Alber (arXiv 2604.06806,
eqs. 23-32) write `ln k₀` as a double integral over an SU(1,1) boost `φ` and an evolution time `s`,
with no sum over intermediate states. For the ground state the boosted state has Sturmian weights
`w_n = 4n Tⁿ⁻¹/(1+C)²`, `C = cosh φ`, `T = (C−1)/(C+1) = tanh²(φ/2)`.
* `sturmian_stage`: `(1 − TX)² · Σ_{n<K} (n+1) Tⁿ Xⁿ⁺¹ = X − (K+1)T^K X^{K+1} + K T^{K+1} X^{K+2}`
  over any commutative ring. This is the filtration stage `K` with its exact remainder.
* `sturmian_generating_stage`: the same stage for the weights themselves:
  `((1+C) − X(C−1))² · Σ_{n<K} w_{n+1} Xⁿ⁺¹ = 4·(X − remainder)`.
* `sturmian_weight_closed`: the limit object, `4/(1+C)² · X/(1−TX)² = 4X/((1+C) − X(C−1))²`.
* `m10_closed_form`: with `y = e^{s/2}`, `a = cosh(s/2)`, `b = sinh(s/2)`, `x = y⁻²`:
  `4x(a + bC)² = ((1+C) − x(C−1))²`, so the matrix element `M₁₀ = (a + bC)⁻²` is the generating
  function above at `X = e^{−s}`, written as a rational identity in `y`.

**Lerch layer.** The Bethe-log integrand of Jentschura–Mohr carries `L(z,a) = Σ_k z^k/(k+a)`
(`QOU.Observations.BetheLogSpectralChart`). At a rational parameter `a = p/m` it is a finite sum of
logarithms. Stage form, `ω` a primitive `m`-th root of unity:
* `root_filter`: `Σ_{j<m} ω^{j(m−p+r)} = m` if `r = p`, else `0` (for `r, p < m`).
* `lerch_root_filter_stage`: `m · Σ_{k<S} w^{mk+p}/(mk+p) = Σ_{j<m} ω^{j(m−p)} · Σ_{i<mS} (ωʲw)^i/i`.
  The inner sums are the stages of `−ln(1 − ωʲw)`, so the residue-class Lerch series is a finite
  combination of logarithm stages: weight one, not dilogarithm.
* `sum_range_mul_split`: `Σ_{i<mS} f(i) = Σ_{k<S} Σ_{r<m} f(mk+r)`.

Scope: in `ln k₀` the Lerch parameter is `−nt` and moves with the integration variable, so the filter
applies only fibrewise at rational `t`. That the whole integral is an exponential period in the sense of
Kontsevich–Zagier and Commelin–Habegger–Huber is a structural reading, not proved here. The SU(1,1)
composition law behind Maclay's generating function (preregistered item (iii)) is not done here.
No `sorry`, no axiom.
-/

namespace QOU.Observations.BetheLogSo42

open Finset

variable {K : Type*} [Field K]

theorem sum_range_mul_split (f : ℕ → K) (m S : ℕ) :
    ∑ i ∈ range (m * S), f i = ∑ k ∈ range S, ∑ r ∈ range m, f (m * k + r) := by
  induction S with
  | zero => simp
  | succ S ih =>
    rw [show m * (S + 1) = m * S + m by ring, sum_range_add, ih, sum_range_succ]

theorem root_filter {ω : K} {m : ℕ} (hω : IsPrimitiveRoot ω m) {r p : ℕ}
    (hr : r < m) (hp : p < m) :
    ∑ j ∈ range m, ω ^ (j * (m - p + r)) = if r = p then (m : K) else 0 := by
  have hm : 0 < m := by omega
  split_ifs with h
  · subst h
    have : m - r + r = m := by omega
    simp [this, mul_comm, pow_mul, hω.pow_eq_one]
  · set x := ω ^ (m - p + r) with hx
    have hx1 : x ≠ 1 := by
      intro h1
      rw [hx, hω.pow_eq_one_iff_dvd] at h1
      obtain ⟨c, hc⟩ := h1
      rcases c with _ | _ | c
      · omega
      · omega
      · have : m * (c + 1 + 1) = m * c + m + m := by ring
        omega
    have hxm : x ^ m = 1 := by
      rw [hx, ← pow_mul, mul_comm, pow_mul, hω.pow_eq_one, one_pow]
    have : ∑ j ∈ range m, ω ^ (j * (m - p + r)) = ∑ j ∈ range m, x ^ j := by
      refine sum_congr rfl fun j _ => ?_
      rw [hx, ← pow_mul, mul_comm]
    rw [this, geom_sum_eq hx1, hxm, sub_self, zero_div]

theorem lerch_root_filter_stage {ω : K} {m : ℕ} (hω : IsPrimitiveRoot ω m) {p : ℕ} (hp : p < m)
    (w : K) (S : ℕ) :
    (m : K) * ∑ k ∈ range S, w ^ (m * k + p) / ((m * k + p : ℕ) : K) =
      ∑ j ∈ range m, ω ^ (j * (m - p)) * ∑ i ∈ range (m * S), (ω ^ j * w) ^ i / (i : K) := by
  have key : ∀ j k r : ℕ, ω ^ (j * (m - p)) * ((ω ^ j * w) ^ (m * k + r) / ((m * k + r : ℕ) : K)) =
      ω ^ (j * (m - p + r)) * (w ^ (m * k + r) / ((m * k + r : ℕ) : K)) := by
    intro j k r
    have h1 : ω ^ (j * (m * k)) = 1 := by
      rw [show j * (m * k) = m * (j * k) by ring, pow_mul, hω.pow_eq_one, one_pow]
    have h2 : (ω ^ j * w) ^ (m * k + r) = ω ^ (j * (m * k)) * ω ^ (j * r) * w ^ (m * k + r) := by
      rw [mul_pow, ← pow_mul, ← pow_add]; ring_nf
    rw [h2, h1, one_mul, show j * (m - p + r) = j * (m - p) + j * r by ring, pow_add]
    ring
  simp_rw [sum_range_mul_split, mul_sum, key]
  rw [sum_comm]
  refine sum_congr rfl fun k _ => ?_
  rw [sum_comm]
  have : ∀ r ∈ range m, ∑ j ∈ range m, ω ^ (j * (m - p + r)) * (w ^ (m * k + r) / ((m * k + r : ℕ) : K))
      = (if r = p then (m : K) else 0) * (w ^ (m * k + r) / ((m * k + r : ℕ) : K)) := by
    intro r hr
    rw [← sum_mul, root_filter hω (mem_range.mp hr) hp]
  rw [sum_congr rfl this]
  simp [ite_mul, hp]

section Sturmian
variable {R : Type*} [CommRing R]

theorem sturmian_stage (T X : R) (K : ℕ) :
    (1 - T * X) ^ 2 * ∑ n ∈ range K, ((n : R) + 1) * T ^ n * X ^ (n + 1) =
      X - ((K : R) + 1) * T ^ K * X ^ (K + 1) + (K : R) * T ^ (K + 1) * X ^ (K + 2) := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [sum_range_succ, mul_add, ih]; push_cast; ring

end Sturmian

theorem m10_closed_form (y C : K) (hy : y ≠ 0) (h2 : (2 : K) ≠ 0) :
    4 * (y⁻¹ ^ 2) * ((y + y⁻¹) / 2 + (y - y⁻¹) / 2 * C) ^ 2 =
      ((1 + C) - y⁻¹ ^ 2 * (C - 1)) ^ 2 := by
  field_simp; ring

theorem sturmian_weight_closed (C X : K) (hC : 1 + C ≠ 0) :
    4 / (1 + C) ^ 2 * X / (1 - (C - 1) / (C + 1) * X) ^ 2 =
      4 * X / ((1 + C) - X * (C - 1)) ^ 2 := by
  have h : (1 + C) - X * (C - 1) = (1 + C) * (1 - (C - 1) / (C + 1) * X) := by
    rw [add_comm C 1]; field_simp
  rw [h, mul_pow, div_mul_eq_mul_div, div_div, mul_comm ((1 + C) ^ 2)]

theorem sturmian_generating_stage (C X : K) (hC : 1 + C ≠ 0) (K' : ℕ) :
    ((1 + C) - X * (C - 1)) ^ 2 *
        ∑ n ∈ range K', 4 * ((n : K) + 1) * ((C - 1) / (C + 1)) ^ n / (1 + C) ^ 2 * X ^ (n + 1) =
      4 * (X - ((K' : K) + 1) * ((C - 1) / (C + 1)) ^ K' * X ^ (K' + 1)
            + (K' : K) * ((C - 1) / (C + 1)) ^ (K' + 1) * X ^ (K' + 2)) := by
  set T := (C - 1) / (C + 1)
  have h : (1 + C) - X * (C - 1) = (1 + C) * (1 - T * X) := by
    simp only [T]; rw [add_comm C 1]; field_simp
  rw [← sturmian_stage T X K', h, mul_pow, mul_sum, mul_sum, mul_sum]
  refine sum_congr rfl fun n _ => ?_
  have : (1 + C) ^ 2 ≠ 0 := pow_ne_zero 2 hC
  field_simp

end QOU.Observations.BetheLogSo42
