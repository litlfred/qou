import QOU.BringsSurface.ChainResponse
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The vacuum strip fixes a ratio, not an impedance

Algebra for `docs/audits/2027-01-02-the-vacuum-strip.md`, over a commutative ring.

The page `prop:colour-ladder-massive-kenyon-chain` (Lean `KenyonChainKron.strip_dirichlet_eq_ladder`
and `TriangularStrip.tri_dirichlet_eq_ladder` at `d = 0`) realises the colour ladder `T` on the middle
row of a square strip with row conductance `a` and vertical conductance `b`, under the condition
`2 b = m a` with `m = [2] - 2`.

* `mass_condition_scale`: the condition is unchanged when `a` and `b` are multiplied by a common unit.
  So the strip fixes only the ratio `b/a`; the product `a b` stays free.
* `kenyon_weights`: Kenyon's critical weights `a = t'`, `b = t` (`t t' = 1`, `cot θ` and `tan θ`) have
  product `1` for every `t`, and for them the condition is `2 t² = m`.
* `mean_and_ratio`: a pair of costs is fixed, up to sign, by its product and its ratio. The product
  is the impedance (`Z₀/2 = √(a a_s)` in the network of light) and the ratio the speed
  (`√(a/a_s)`), so fixing the ratio alone, as the strip does, leaves the impedance free.
* `qnum_double`: `[2m] = [m](q^m + q'^m)`.
* `hopf_step`: `[2(n+1)] = [n+1][n+2] - [n][n+1]` (a telescoping step).
* `hopf_sum`: `[2] + [4] + … + [2n] = [n][n+1]`, for every `n`. The terms are the values of the Hopf links
  of colours `2` and `k` (`[2k]`, cited), and also the parts of the splitting of a row of `n` states times
  a row of `n + 1` states (`products-of-two-quantum-symmetric-powers` at `N = 2`).
-/

namespace QOU.Electromagnetism.VacuumStrip

variable {R : Type*} [CommRing R]

/-- **Only the ratio.** `2(s b) = m (s a) ↔ 2 b = m a` for a unit `s`. -/
theorem mass_condition_scale (a b m s s' : R) (hs : s * s' = 1) :
    2 * (s * b) = m * (s * a) ↔ 2 * b = m * a := by
  constructor
  · intro h; linear_combination s' * h - (2 * b - m * a) * hs
  · intro h; linear_combination s * h

/-- **Kenyon's weights.** With `a = t'`, `b = t` and `t t' = 1`: `a b = 1`, and the strip condition
`2 b = m a` is `2 t² = m`. -/
theorem kenyon_weights (t t' m : R) (ht : t * t' = 1) :
    t' * t = 1 ∧ (2 * t = m * t' ↔ 2 * t ^ 2 = m) := by
  refine ⟨by rw [mul_comm]; exact ht, ?_⟩
  constructor
  · intro h; linear_combination t * h + m * ht
  · intro h; linear_combination t' * h - 2 * t * ht

/-- **Product and ratio fix the pair up to sign.** If two pairs of costs have the same product
(`a b = a₁ b₁`) and the same ratio (`b a₁ = b₁ a`), then `b² = b₁²` and `a² = a₁²`, both times the
other factors: `a a₁ b² = a a₁ b₁²` and `a² b b₁ = a₁² b b₁`. -/
theorem mean_and_ratio (a b a₁ b₁ : R) (hp : a * b = a₁ * b₁) (hr : b * a₁ = b₁ * a) :
    a * a₁ * b ^ 2 = a * a₁ * b₁ ^ 2 ∧ a ^ 2 * (b * b₁) = a₁ ^ 2 * (b * b₁) := by
  constructor
  · linear_combination (b * a₁) * hp + (a₁ * b₁) * hr
  · linear_combination (b₁ * a) * hp - (a₁ * b₁) * hr

open Finset QOU.BringsSurface.ChainResponse

/-- `[2m] = [m] (q^m + q'^m)`: the first `m` terms carry `q'^m`, the last `m` carry `q^m`. -/
theorem qnum_double (q q' : R) (m : ℕ) : qnum q q' (m + m) = qnum q q' m * (q ^ m + q' ^ m) := by
  unfold qnum
  rw [sum_range_add, mul_add, mul_comm (∑ k ∈ range m, _) (q ^ m), mul_comm (∑ k ∈ range m, _) (q' ^ m),
    mul_sum, mul_sum, add_comm]
  congr 1
  · refine sum_congr rfl fun k hk => ?_
    have hk' : k < m := mem_range.1 hk
    have : m + m - 1 - (m + k) = m - 1 - k := by omega
    rw [this, pow_add]; ring
  · refine sum_congr rfl fun k hk => ?_
    have hk' : k < m := mem_range.1 hk
    have : m + m - 1 - k = (m - 1 - k) + m := by omega
    rw [this, pow_add]; ring

theorem qnum_succ_left' (q q' : R) (n : ℕ) : qnum q q' (n + 1) = q ^ n + q' * qnum q q' n := by
  unfold qnum
  rw [sum_range_succ, Nat.add_sub_cancel, Nat.sub_self, pow_zero, mul_one, add_comm, mul_sum]
  congr 1
  refine sum_congr rfl fun k hk => ?_
  have hk' : k < n := mem_range.1 hk
  have : n - k = (n - 1 - k) + 1 := by omega
  rw [this, pow_succ]; ring

theorem qnum_succ_right' (q q' : R) (n : ℕ) : qnum q q' (n + 1) = q * qnum q q' n + q' ^ n := by
  unfold qnum
  rw [sum_range_succ', pow_zero, one_mul, Nat.add_sub_cancel, Nat.sub_zero, mul_sum]
  congr 1
  refine sum_congr rfl fun k hk => ?_
  have hk' : k < n := mem_range.1 hk
  have : n - (k + 1) = n - 1 - k := by omega
  rw [this, pow_succ]; ring

/-- `[n+2] - [n] = q^{n+1} + q'^{n+1}`. -/
theorem qnum_gap (q q' : R) (h : q * q' = 1) (n : ℕ) :
    qnum q q' (n + 2) = qnum q q' n + (q ^ (n + 1) + q' ^ (n + 1)) := by
  rw [qnum_succ_left' q q' (n + 1), qnum_succ_right' q q' n]
  have e : q' * (q * qnum q q' n) = qnum q q' n := by
    rw [← mul_assoc, mul_comm q' q, h, one_mul]
  rw [mul_add, e, pow_succ' q' n]; ring

/-- **The telescoping step.** `[2(n+1)] = [n+1][n+2] - [n][n+1]`. -/
theorem hopf_step (q q' : R) (h : q * q' = 1) (n : ℕ) :
    qnum q q' (2 * (n + 1)) = qnum q q' (n + 1) * qnum q q' (n + 2) - qnum q q' n * qnum q q' (n + 1) := by
  rw [two_mul, qnum_double, qnum_gap q q' h n]; ring

/-- **The sum.** `[2] + [4] + … + [2n] = [n][n+1]`. -/
theorem hopf_sum (q q' : R) (h : q * q' = 1) (n : ℕ) :
    ∑ k ∈ range n, qnum q q' (2 * (k + 1)) = qnum q q' n * qnum q q' (n + 1) := by
  induction n with
  | zero => simp [qnum]
  | succ n ih => rw [sum_range_succ, ih, hopf_step q q' h n]; ring

end QOU.Electromagnetism.VacuumStrip
