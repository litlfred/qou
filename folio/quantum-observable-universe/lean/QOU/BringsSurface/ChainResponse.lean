import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The response of a chain of curves

A chain of `n` curves with action `A_n = V + t Vᵀ`, where `V` is upper triangular with `1` on the
diagonal and `−1` where curve `i` meets curve `i + 1`. So `A_n` is tridiagonal with `1 + t` on the
diagonal and `−1`, `−t` beside it. Its determinant obeys the three-term rule
`D_n = (1 + t) D_{n−1} − t D_{n−2}` (expansion along the last row of a tridiagonal matrix; the
product of the two off-diagonal entries is `t`). It is written here as that rule, with no matrix.

Everything is over a commutative ring and without division; the quotient forms are stated cleared.

* `chainDet_geom`: `D_n = 1 + t + … + tⁿ`.
* `chain_casoratian`: `D_{n+1}² − D_n D_{n+2} = t^{n+1}`.
* `response_step`: with `R_n D_n = D_{n−1}`, adding one curve at the far end changes the response by
  `(R_{n+1} − R_n) D_n D_{n+1} = tⁿ`.
* `chainDet_q`: at `t = q²`, `D_n = qⁿ [n+1]`, and `response_q`, `step_q`: `q [n+1] R_n = [n]` and
  `q [n+1][n+2] (R_{n+1} − R_n) = 1`. `step_q_inv`: at `t = q⁻²` the factor is `q` instead of `q⁻¹`.
* `schur_step`: the same change as out to the added curve and back: with the tridiagonal cofactors
  `(A⁻¹)_{1N} D_N = 1`, `(A⁻¹)_{N1} D_N = t^{N−1}`, `(A⁻¹)_{NN} D_N = D_{N−1}`, the quotient
  `(A⁻¹)_{1N}(A⁻¹)_{N1}/(A⁻¹)_{NN}` equals `t^{N−1}/(D_N D_{N−1})`.
-/

open Finset

namespace QOU.BringsSurface.ChainResponse

variable {R : Type*} [CommRing R]

/-- The determinant of the chain of `n` curves, by the three-term rule. -/
def chainDet (t : R) : ℕ → R
  | 0 => 1
  | 1 => 1 + t
  | n + 2 => (1 + t) * chainDet t (n + 1) - t * chainDet t n

theorem chainDet_succ_succ (t : R) (n : ℕ) :
    chainDet t (n + 2) = (1 + t) * chainDet t (n + 1) - t * chainDet t n := rfl

/-- **The determinant is `1 + t + … + tⁿ`.** -/
theorem chainDet_geom (t : R) (n : ℕ) : chainDet t n = ∑ k ∈ range (n + 1), t ^ k := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [chainDet]
    | 1, _ => simp [chainDet, Finset.sum_range_succ]
    | n + 2, ih =>
      rw [chainDet_succ_succ, ih (n + 1) (by omega), ih n (by omega)]
      simp only [Finset.sum_range_succ]
      ring

/-- One step of the geometric sum: `D_{n+1} = 1 + t D_n`. -/
theorem chainDet_step (t : R) (n : ℕ) : chainDet t (n + 1) = 1 + t * chainDet t n := by
  rw [chainDet_geom, chainDet_geom, Finset.sum_range_succ' (fun k => t ^ k) (n + 1), Finset.mul_sum]
  simp only [pow_zero, pow_succ]
  rw [add_comm]; congr 1
  exact Finset.sum_congr rfl fun k _ => by ring

/-- **Casoratian:** `D_{n+1}² − D_n D_{n+2} = t^{n+1}`. -/
theorem chain_casoratian (t : R) (n : ℕ) :
    chainDet t (n + 1) ^ 2 - chainDet t n * chainDet t (n + 2) = t ^ (n + 1) := by
  induction n with
  | zero => simp [chainDet]; ring
  | succ n ih =>
    have e3 : chainDet t (n + 1 + 2) = (1 + t) * chainDet t (n + 2) - t * chainDet t (n + 1) :=
      chainDet_succ_succ t (n + 1)
    have e2 := chainDet_succ_succ t n
    rw [e3, show n + 1 + 1 = n + 2 from rfl]
    linear_combination t * ih + chainDet t (n + 2) * e2

/-- **One more curve at the far end.** If `R_n D_n = D_{n−1}` (response at the free end, cleared),
then `(R_{n+1} − R_n) D_n D_{n+1} = tⁿ`, here for `n + 1` curves against `n + 2`. -/
theorem response_step (t r r' : R) (n : ℕ) (hr : r * chainDet t (n + 1) = chainDet t n)
    (hr' : r' * chainDet t (n + 2) = chainDet t (n + 1)) :
    (r' - r) * chainDet t (n + 1) * chainDet t (n + 2) = t ^ (n + 1) := by
  rw [← chain_casoratian t n]
  linear_combination chainDet t (n + 1) * hr' - chainDet t (n + 2) * hr

/-- The balanced quantum integer `[n] = q^{n−1} + q^{n−3} + … + q^{−(n−1)}`, with `q' = q⁻¹`. -/
def qnum (q q' : R) (n : ℕ) : R := ∑ k ∈ range n, q ^ k * q' ^ (n - 1 - k)

/-- **At `t = q²`: `D_n = qⁿ [n+1]`.** -/
theorem chainDet_q (q q' : R) (h : q * q' = 1) (n : ℕ) :
    chainDet (q ^ 2) n = q ^ n * qnum q q' (n + 1) := by
  rw [chainDet_geom, qnum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
  have e : n + 1 - 1 - k = n - k := by omega
  rw [e]
  obtain ⟨j, rfl⟩ : ∃ j, n = k + j := ⟨n - k, by omega⟩
  rw [show k + j - k = j by omega, pow_add, ← pow_mul]
  have hq : q ^ j * q' ^ j = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination (- q ^ k * q ^ k) * hq

/-- Cancel a power of a unit. -/
theorem cancel_pow (q q' X Y : R) (h : q * q' = 1) (m : ℕ) (hxy : q ^ m * X = q ^ m * Y) : X = Y := by
  have hm : q' ^ m * q ^ m = 1 := by rw [← mul_pow, mul_comm, h, one_pow]
  calc X = (q' ^ m * q ^ m) * X := by rw [hm, one_mul]
    _ = q' ^ m * (q ^ m * X) := by ring
    _ = q' ^ m * (q ^ m * Y) := by rw [hxy]
    _ = Y := by rw [← mul_assoc, hm, one_mul]

/-- **The response at `t = q²`:** if `R_n D_n = D_{n−1}` then `q [n+1] R_n = [n]` (here for `n + 1`
curves). -/
theorem response_q (q q' r : R) (h : q * q' = 1) (n : ℕ)
    (hr : r * chainDet (q ^ 2) (n + 1) = chainDet (q ^ 2) n) :
    q * qnum q q' (n + 2) * r = qnum q q' (n + 1) := by
  rw [chainDet_q q q' h, chainDet_q q q' h] at hr
  refine cancel_pow q q' _ _ h n ?_
  rw [← hr]; ring

/-- **The step at `t = q²`:** `q [n+2][n+3] (R_{n+1} − R_n) = 1`, for `n + 1` curves against `n + 2`. -/
theorem step_q (q q' r r' : R) (h : q * q' = 1) (n : ℕ)
    (hr : r * chainDet (q ^ 2) (n + 1) = chainDet (q ^ 2) n)
    (hr' : r' * chainDet (q ^ 2) (n + 2) = chainDet (q ^ 2) (n + 1)) :
    q * qnum q q' (n + 2) * qnum q q' (n + 3) * (r' - r) = 1 := by
  have s := response_step (q ^ 2) r r' n hr hr'
  rw [chainDet_q q q' h, chainDet_q q q' h, ← pow_mul] at s
  refine cancel_pow q q' _ _ h (2 * (n + 1)) ?_
  linear_combination s

/-- **At `t = q⁻²`** the factor is `q` instead of `q⁻¹`: `q' [n+2][n+3] (R_{n+1} − R_n) = 1`, the same
statement with the roles of `q` and `q' = q⁻¹` exchanged (`[n]` is symmetric in them). -/
theorem step_q_inv (q q' r r' : R) (h : q * q' = 1) (n : ℕ)
    (hr : r * chainDet (q' ^ 2) (n + 1) = chainDet (q' ^ 2) n)
    (hr' : r' * chainDet (q' ^ 2) (n + 2) = chainDet (q' ^ 2) (n + 1)) :
    q' * qnum q' q (n + 2) * qnum q' q (n + 3) * (r' - r) = 1 :=
  step_q q' q r r' (by rw [mul_comm, h]) n hr hr'

/-- `[n]` is symmetric in `q` and `q'`. -/
theorem qnum_symm (q q' : R) (n : ℕ) : qnum q' q n = qnum q q' n := by
  unfold qnum
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk := Finset.mem_range.1 hk
  rw [show n - 1 - (n - 1 - k) = k by omega, mul_comm]

/-- **Out to the added curve and back (Schur complement).** With the cofactors of the tridiagonal
action, `a₁ D_N = 1`, `b₁ D_N = t^{N−1}` (the off-diagonal products `(−1)^{N−1}` and `(−t)^{N−1}`
with the cofactor sign) and `c D_N = D_{N−1}`, the change of the response `a₁ b₁ / c` satisfies
`a₁ b₁ D_N D_{N−1} = c t^{N−1}`, i.e. `a₁ b₁ / c = t^{N−1}/(D_N D_{N−1})`: the same as
`response_step`. Here `N = n + 2`. The cofactor values are the standard ones for a tridiagonal
matrix and are not proved here. -/
theorem schur_step (t a₁ b₁ c : R) (n : ℕ) (ha : a₁ * chainDet t (n + 2) = 1)
    (hb : b₁ * chainDet t (n + 2) = t ^ (n + 1)) (hc : c * chainDet t (n + 2) = chainDet t (n + 1)) :
    a₁ * b₁ * chainDet t (n + 2) * chainDet t (n + 1) = c * t ^ (n + 1) := by
  linear_combination (b₁ * chainDet t (n + 1)) * ha - b₁ * hc + c * hb

end QOU.BringsSurface.ChainResponse
