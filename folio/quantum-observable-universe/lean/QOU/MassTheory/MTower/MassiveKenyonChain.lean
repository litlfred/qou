import MathlibExt.Electrical.LadderContinuedFraction
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The colour ladder is a massive one-dimensional Kenyon chain

Lean for `prop:colour-ladder-massive-kenyon-chain`
(`braids-and-knots/colour-ladder-massive-kenyon-chain.md`); probe
`computations/probes/mtower/f3c_h3_massive_chain_probe.py` (epic `qou-mfx2`, front F3c, H3).

Notation: `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` is the corpus `qIntBal`
(`MathlibExt/Electrical/LadderContinuedFraction.lean`), whose three-term recurrence
`[k+2] = [2][k+1] − [k]` is `qIntBal_three_term`. `Q = q²`.

**G1 (massive Laplacian).** The unknot ladder `T` (diagonal `[2]`, off-diagonal `−1`) is the
discrete Laplacian (diagonal `2`) plus the mass term `m² = [2] − 2 = (q − 1)²/q`
(`mass_sq`). Its Dirichlet Green function on `N` sites is `G(i, j) = [i<][N+1−i>]/[N+1]`:
off the diagonal the rows vanish by the three-term recurrence (`green_row_off`), on the diagonal
they give `1` by the Casoratian identity `[2][a+1][b+1] − [a][b+1] − [a+1][b] = [a+b+2]`
(`casoratian`, `green_row_diag`). On the infinite chain the Green function is `q^{−|x|}/h`,
`h = q − q⁻¹` (`green_infinite_centre`, `green_infinite_tail`). The real evaluation
`q = e^λ` (`m² = 4 sinh²(λ/2)`, `[n] = sinh(nλ)/sinh λ`) and the `Q > 1` rate bounds are in
`MassiveKenyonChainReal.lean` (§7c split).

**G2 (rhombus angles).** With `D_k = (Q + 1)(Q^{k+1} − 1)` and
`c_k D_k = (Q − 1)(Q^{k+1} + 1)` (`c_k = cos β_k`, the hyperbolic right-triangle angle of
`HyperbolicLadderAngles.lean`, PR #10533; its numerator is restated here as `cosBeta_numerator`):
`(1 − c_k) D_k = 2Q(Qᵏ − 1)` and `(1 + c_k) D_k = 2(Q^{k+2} − 1)` (`one_sub_cos`,
`one_add_cos`). Hence the squared pivot-normalised coupling `[k]/[k+2]` equals
`tan²(β_k/2) = (1 − c_k)/(1 + c_k)` (`coupling_sq_eq_tan_sq`), and the pivot-normalised diagonal
`[2][k]/[k+1]` equals `[2]² sin²(β_k/2) = [2]²(1 − c_k)/2` (`diag_eq_sin_sq`).

**Rates.** Exact error terms, each `O(Q^{−k})` for `Q > 1` (bounds in `MassiveKenyonChainReal.lean`):
`tan²(β_k/2) − 1/Q = −(Q² − 1)/(Q(Q^{k+2} − 1))` (`coupling_sq_rate`),
`diag_k − (1 + 1/Q) = −(Q² − 1)/(Q(Q^{k+1} − 1))` (`diag_rate`),
`c_k − (Q − 1)/(Q + 1) = 2(Q − 1)/((Q + 1)(Q^{k+1} − 1))` (`cos_rate`).

**G3 (the fan is refuted).** Eliminating the hub of a fan by star–mesh (Kron) reduction
(`MathlibExt.Electrical.starMesh`) puts a nonzero conductance `c_{a u} c_{u b}/d_u` between
any two rim vertices `a, b` that were not adjacent (`fan_kron_not_ladder`). With at least three
rim vertices the reduced network is therefore not a path, so it is not the ladder.

Everything is over a commutative ring, with `x / y` read as `x * Ring.inverse y` for a unit `y`.
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder QOU.Core.RingInverse

section Ring

variable {K : Type*} [CommRing K]

/-! ### G1 — the ladder is a massive discrete Laplacian -/

theorem qIntBal_zero (q : K) : qIntBal q 0 = 0 := by simp [qIntBal]

theorem qIntBal_one (q : K) (hq1 : IsUnit (q - Ring.inverse q)) : qIntBal q 1 = 1 := by
  simp only [qIntBal, pow_one, Ring.mul_inverse_cancel _ hq1]

/-- **Mass term.** `[2] − 2 = (q − 1)²/q`, the mass² of the chain. -/
theorem mass_sq (q : K) (hq : IsUnit q) :
    q + Ring.inverse q - 2 = (q - 1) ^ 2 * Ring.inverse q := by
  linear_combination (2 - q) * Ring.mul_inverse_cancel q hq

/-- **Splitting.** The ladder diagonal `[2]` is the Laplacian diagonal `2` plus `m² = [2] − 2`. -/
theorem ladder_eq_laplacian_add_mass (q : K) :
    q + Ring.inverse q = 2 + (q + Ring.inverse q - 2) := by ring

/-- **Off-diagonal rows of the Green function.** The column `i ↦ [i]` is harmonic for the
massive Laplacian: `[2][k+1] − [k] − [k+2] = 0`. -/
theorem green_row_off (q : K) (hq : IsUnit q) (k : ℕ) :
    (q + Ring.inverse q) * qIntBal q (k + 1) - qIntBal q k - qIntBal q (k + 2) = 0 := by
  rw [qIntBal_three_term q hq k]
  ring

/-- `[a+1][b+2] − [a][b+1] = [a+b+2]`, by induction on `a` from the three-term recurrence. -/
theorem casoratian_aux (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) (a : ℕ) :
    ∀ b : ℕ, qIntBal q (a + 1) * qIntBal q (b + 2) - qIntBal q a * qIntBal q (b + 1)
      = qIntBal q (a + b + 2) := by
  induction a with
  | zero => intro b; simp [qIntBal_one q hq1, qIntBal_zero]
  | succ a ih =>
    intro b
    have t1 := qIntBal_three_term q hq a
    have t2 := qIntBal_three_term q hq (b + 1)
    have hb := ih (b + 1)
    have e : a + (b + 1) + 2 = a + 1 + b + 2 := by ring
    rw [e] at hb
    show qIntBal q (a + 2) * qIntBal q (b + 2) - qIntBal q (a + 1) * qIntBal q (b + 1)
      = qIntBal q (a + 1 + b + 2)
    rw [t1]
    linear_combination hb - qIntBal q (a + 1) * t2

/-- **Casoratian identity.** `[2][a+1][b+1] − [a][b+1] − [a+1][b] = [a+b+2]`. -/
theorem casoratian (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) (a b : ℕ) :
    (q + Ring.inverse q) * qIntBal q (a + 1) * qIntBal q (b + 1) - qIntBal q a * qIntBal q (b + 1)
      - qIntBal q (a + 1) * qIntBal q b = qIntBal q (a + b + 2) := by
  have t := qIntBal_three_term q hq b
  linear_combination casoratian_aux q hq hq1 a b - qIntBal q (a + 1) * t

/-- **Diagonal rows of the Green function.** With `G(i, j) = [i<][N+1−i>]/[N+1]` on `N = a + b + 1`
sites, at `i = j = a + 1` the row `[2]G(i,i) − G(i−1,i) − G(i+1,i)` equals `1`. -/
theorem green_row_diag (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) (a b : ℕ)
    (hN : IsUnit (qIntBal q (a + b + 2))) :
    ((q + Ring.inverse q) * qIntBal q (a + 1) * qIntBal q (b + 1) - qIntBal q a * qIntBal q (b + 1)
      - qIntBal q (a + 1) * qIntBal q b) * Ring.inverse (qIntBal q (a + b + 2)) = 1 := by
  rw [casoratian q hq hq1 a b, Ring.mul_inverse_cancel _ hN]

/-- **Infinite chain, centre row.** `g(x) = q^{−|x|}/h`: `[2] g(0) − 2 g(1) = 1`. -/
theorem green_infinite_centre (q : K) (hq1 : IsUnit (q - Ring.inverse q)) :
    (q + Ring.inverse q) * Ring.inverse (q - Ring.inverse q)
      - 2 * (Ring.inverse q * Ring.inverse (q - Ring.inverse q)) = 1 := by
  linear_combination Ring.mul_inverse_cancel _ hq1

/-- **Infinite chain, tail rows.** `[2] q^{−(x+1)} − q^{−x} − q^{−(x+2)} = 0`. -/
theorem green_infinite_tail (q : K) (hq : IsUnit q) (x : ℕ) :
    (q + Ring.inverse q) * Ring.inverse q ^ (x + 1) - Ring.inverse q ^ x
      - Ring.inverse q ^ (x + 2) = 0 := by
  linear_combination Ring.inverse q ^ x * Ring.mul_inverse_cancel q hq

/-! ### G2 — pivot-normalised couplings and diagonal are rhombus angles (`Q = q²`) -/

/-- `[n] · ((q² − 1) qⁿ) = q (Q^n − 1)`: the balanced `q`-integer in `Q`-form. -/
theorem qIntBal_Qform (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) (n : ℕ) :
    qIntBal q n * ((q ^ 2 - 1) * q ^ n) = q * ((q ^ 2) ^ n - 1) := by
  have h := Ring.mul_inverse_cancel q hq
  have h1 := Ring.mul_inverse_cancel _ hq1
  have hp : q ^ n * Ring.inverse q ^ n = 1 := by rw [← mul_pow, h, one_pow]
  have hQ : (q ^ 2 - 1) * Ring.inverse (q - Ring.inverse q) = q := by
    linear_combination Ring.inverse (q - Ring.inverse q) * h + q * h1
  unfold qIntBal
  linear_combination (q ^ n * q ^ n - q ^ n * Ring.inverse q ^ n) * hQ - q * hp

/-- `q² − 1 = q (q − q⁻¹)` is a unit when `q` and `q − q⁻¹` are. -/
theorem isUnit_sq_sub_one {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) :
    IsUnit (q ^ 2 - 1) := by
  have e : q ^ 2 - 1 = q * (q - Ring.inverse q) := by
    linear_combination Ring.mul_inverse_cancel q hq
  rw [e]; exact hq.mul hq1

/-- Numerator of `cos β_k` over any commutative ring (as in `HyperbolicLadderAngles.lean`). -/
theorem cosBeta_numerator {R : Type*} [CommRing R] (Q : R) (k : ℕ) :
    (Q + 1) * (Q ^ (k + 1) - 1) - 2 * Q * (Q ^ k - 1) = (Q - 1) * (Q ^ (k + 1) + 1) := by
  ring

/-- `(1 − cos β_k) D_k = 2Q(Qᵏ − 1)` (over any commutative ring). -/
theorem one_sub_cos {R : Type*} [CommRing R] (Q : R) (k : ℕ) :
    (Q + 1) * (Q ^ (k + 1) - 1) - (Q - 1) * (Q ^ (k + 1) + 1) = 2 * Q * (Q ^ k - 1) := by
  ring

/-- `(1 + cos β_k) D_k = 2(Q^{k+2} − 1)` (over any commutative ring). -/
theorem one_add_cos {R : Type*} [CommRing R] (Q : R) (k : ℕ) :
    (Q + 1) * (Q ^ (k + 1) - 1) + (Q - 1) * (Q ^ (k + 1) + 1) = 2 * (Q ^ (k + 2) - 1) := by
  ring

/-- `cos β_k = (Q − 1)(Q^{k+1} + 1)/((Q + 1)(Q^{k+1} − 1))`. -/
noncomputable def cosBeta (Q : K) (k : ℕ) : K :=
  (Q - 1) * (Q ^ (k + 1) + 1) * Ring.inverse ((Q + 1) * (Q ^ (k + 1) - 1))

/-- Cleared-denominator specification of `cosBeta` over any commutative ring. -/
theorem cosBeta_mul_denom (Q : K) (k : ℕ) (hD : IsUnit ((Q + 1) * (Q ^ (k + 1) - 1))) :
    cosBeta Q k * ((Q + 1) * (Q ^ (k + 1) - 1)) = (Q - 1) * (Q ^ (k + 1) + 1) := by
  rw [cosBeta, mul_assoc, Ring.inverse_mul_cancel _ hD, mul_one]

/-- **Coupling = Kenyon rhombus weight.** `tan²(β_k/2) = (1 − cos β_k)/(1 + cos β_k)` equals
`Q(Qᵏ − 1)/(Q^{k+2} − 1)`. -/
theorem tan_sq_half (Q : K) (k : ℕ) (h2 : IsUnit (2 : K)) (hQ1 : IsUnit (Q + 1))
    (hk1 : IsUnit (Q ^ (k + 1) - 1)) (hk2 : IsUnit (Q ^ (k + 2) - 1)) :
    (1 - cosBeta Q k) * Ring.inverse (1 + cosBeta Q k)
      = Q * (Q ^ k - 1) * Ring.inverse (Q ^ (k + 2) - 1) := by
  have hD := Ring.mul_inverse_cancel _ (hQ1.mul hk1)
  have e2 := Ring.mul_inverse_cancel _ hk2
  obtain ⟨t, ht⟩ := h2.exists_right_inv
  have hp := one_add_cos Q k
  have hm := one_sub_cos Q k
  unfold cosBeta
  generalize Ring.inverse ((Q + 1) * (Q ^ (k + 1) - 1)) = i at hD ⊢
  generalize Ring.inverse (Q ^ (k + 2) - 1) = j at e2 ⊢
  have hplus : 1 + (Q - 1) * (Q ^ (k + 1) + 1) * i = 2 * (Q ^ (k + 2) - 1) * i := by
    linear_combination i * hp - hD
  have hminus : 1 - (Q - 1) * (Q ^ (k + 1) + 1) * i = 2 * Q * (Q ^ k - 1) * i := by
    linear_combination i * hm - hD
  rw [hplus, hminus, inverse_eq_of_mul_eq_one
    (b := t * j * ((Q + 1) * (Q ^ (k + 1) - 1))) (by
      linear_combination 2 * t * (Q ^ (k + 2) - 1) * j * hD + 2 * t * e2 + ht)]
  linear_combination 2 * t * Q * (Q ^ k - 1) * j * hD + Q * (Q ^ k - 1) * j * ht

/-- `[m]/[n] = (Q^m − 1) qⁿ / (q^m (Qⁿ − 1))`, cleared of the inverse of `[n]`. -/
theorem qIntBal_ratio (q : K) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) (k j : ℕ)
    (hn : IsUnit ((q ^ 2) ^ (k + j) - 1)) :
    qIntBal q k * Ring.inverse (qIntBal q (k + j))
      = q ^ j * ((q ^ 2) ^ k - 1) * Ring.inverse ((q ^ 2) ^ (k + j) - 1) := by
  have a := qIntBal_Qform q hq hq1 k
  have b := qIntBal_Qform q hq hq1 (k + j)
  have e := Ring.mul_inverse_cancel _ hn
  have eq := Ring.mul_inverse_cancel _ hq
  obtain ⟨w, hw⟩ := ((isUnit_sq_sub_one hq hq1).mul (hq.pow k)).exists_right_inv
  generalize Ring.inverse ((q ^ 2) ^ (k + j) - 1) = i at e ⊢
  generalize Ring.inverse q = s at eq
  rw [inverse_eq_of_mul_eq_one (a := qIntBal q (k + j))
    (b := (q ^ 2 - 1) * q ^ (k + j) * s * i) (by
      linear_combination s * i * b + q * s * e + eq)]
  rw [pow_add]
  linear_combination q ^ j * s * i * a + q ^ j * ((q ^ 2) ^ k - 1) * i * eq

/-- **The pivot-normalised coupling squared**, `1/(r_k r_{k+1}) = [k]/[k+2]`, is
`tan²(β_k/2)`. -/
theorem coupling_sq_eq_tan_sq (q : K) (k : ℕ) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q))
    (h2 : IsUnit (2 : K)) (hQ1 : IsUnit (q ^ 2 + 1)) (hk1 : IsUnit ((q ^ 2) ^ (k + 1) - 1))
    (hk2 : IsUnit ((q ^ 2) ^ (k + 2) - 1)) :
    qIntBal q k * Ring.inverse (qIntBal q (k + 2))
      = (1 - cosBeta (q ^ 2) k) * Ring.inverse (1 + cosBeta (q ^ 2) k) := by
  rw [tan_sq_half (q ^ 2) k h2 hQ1 hk1 hk2, qIntBal_ratio q hq hq1 k 2 hk2]

/-- **The pivot-normalised diagonal**, `[2]/r_k = [2][k]/[k+1]`, is
`[2]² sin²(β_k/2) = [2]² (1 − cos β_k)/2`; in `Q`-form both are `(Q + 1)(Qᵏ − 1)/(Q^{k+1} − 1)`. -/
theorem diag_eq_sin_sq (q : K) (k : ℕ) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q))
    (h2 : IsUnit (2 : K)) (hQ1 : IsUnit (q ^ 2 + 1)) (hk1 : IsUnit ((q ^ 2) ^ (k + 1) - 1)) :
    (q + Ring.inverse q) * qIntBal q k * Ring.inverse (qIntBal q (k + 1))
      = (q + Ring.inverse q) ^ 2 * ((1 - cosBeta (q ^ 2) k) * Ring.inverse 2) := by
  rw [mul_assoc, qIntBal_ratio q hq hq1 k 1 hk1, pow_one]
  have hD := Ring.mul_inverse_cancel _ (hQ1.mul hk1)
  have e := Ring.mul_inverse_cancel _ hk1
  have eq := Ring.mul_inverse_cancel _ hq
  have ht := Ring.mul_inverse_cancel _ h2
  have hm := one_sub_cos (q ^ 2) k
  unfold cosBeta
  generalize Ring.inverse ((q ^ 2 + 1) * ((q ^ 2) ^ (k + 1) - 1)) = i at hD ⊢
  generalize Ring.inverse ((q ^ 2) ^ (k + 1) - 1) = j at e ⊢
  generalize Ring.inverse q = s at eq ⊢
  generalize Ring.inverse (2 : K) = t at ht ⊢
  generalize (q ^ 2) ^ (k + 1) = Y at *
  generalize (q ^ 2) ^ k = X at *
  have hij : (q ^ 2 + 1) * i = j := by linear_combination j * hD - (q ^ 2 + 1) * i * e
  have hs : 1 - (q ^ 2 - 1) * (Y + 1) * i = 2 * q ^ 2 * (X - 1) * i := by
    linear_combination i * hm - hD
  have hq2 : q * (q + s) = q ^ 2 + 1 := by linear_combination eq
  rw [hs, ← hij]
  linear_combination -(q + s) * q * (X - 1) * i * hq2 - (q + s) ^ 2 * q ^ 2 * (X - 1) * i * ht

/-! ### Rates (exact error terms) -/

theorem coupling_sq_rate (Q : K) (k : ℕ) (hQ : IsUnit Q) (hk2 : IsUnit (Q ^ (k + 2) - 1)) :
    Q * (Q ^ k - 1) * Ring.inverse (Q ^ (k + 2) - 1) - Ring.inverse Q
      = -(Q ^ 2 - 1) * Ring.inverse (Q * (Q ^ (k + 2) - 1)) := by
  rw [inverse_mul_of_isUnit hQ hk2]
  have e := Ring.mul_inverse_cancel _ hk2
  have eQ := Ring.mul_inverse_cancel _ hQ
  linear_combination Ring.inverse Q * e
    - (Q ^ (k + 1) - Q) * Ring.inverse (Q ^ (k + 2) - 1) * eQ

theorem diag_rate (Q : K) (k : ℕ) (hQ : IsUnit Q) (hk1 : IsUnit (Q ^ (k + 1) - 1)) :
    (Q + 1) * (Q ^ k - 1) * Ring.inverse (Q ^ (k + 1) - 1) - (1 + Ring.inverse Q)
      = -(Q ^ 2 - 1) * Ring.inverse (Q * (Q ^ (k + 1) - 1)) := by
  rw [inverse_mul_of_isUnit hQ hk1]
  have e := Ring.mul_inverse_cancel _ hk1
  have eQ := Ring.mul_inverse_cancel _ hQ
  linear_combination (1 + Ring.inverse Q) * e
    + (Q - Q ^ k) * Ring.inverse (Q ^ (k + 1) - 1) * eQ

theorem cos_rate (Q : K) (k : ℕ) (hQ1 : IsUnit (Q + 1)) (hk1 : IsUnit (Q ^ (k + 1) - 1)) :
    cosBeta Q k - (Q - 1) * Ring.inverse (Q + 1)
      = 2 * (Q - 1) * Ring.inverse ((Q + 1) * (Q ^ (k + 1) - 1)) := by
  unfold cosBeta
  rw [inverse_mul_of_isUnit hQ1 hk1]
  have e := Ring.mul_inverse_cancel _ hk1
  linear_combination (Q - 1) * Ring.inverse (Q + 1) * e

end Ring

/-! ### G3 — the fan does not Kron-reduce to a ladder -/

/-- Eliminating the hub `u` of a fan puts the conductance `c_{au} c_{ub} d_u⁻¹ ≠ 0` between rim
vertices `a, b` that were not adjacent (`c a b = 0`), so the reduced network is not a path. -/
theorem fan_kron_not_ladder {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    [IsDomain R] (c : V → V → R) (u a b : V) (dinv : R) (hab : c a b = 0)
    (hau : c a u ≠ 0) (hub : c u b ≠ 0) (hd : dinv ≠ 0) :
    MathlibExt.Electrical.starMesh c u dinv a b ≠ 0 := by
  unfold MathlibExt.Electrical.starMesh
  rw [hab, zero_add]
  exact mul_ne_zero (mul_ne_zero hau hub) hd

end QOU.MassTheory.MTower.MassiveKenyonChain
