import MathlibExt.Electrical.LadderContinuedFraction
import Mathlib.Tactic.FieldSimp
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

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder

section Field

variable {K : Type*} [Field K]

/-! ### G1 — the ladder is a massive discrete Laplacian -/

theorem qIntBal_zero (q : K) : qIntBal q 0 = 0 := by simp [qIntBal]

theorem qIntBal_one (q : K) (hq1 : q - q⁻¹ ≠ 0) : qIntBal q 1 = 1 := by
  simp [qIntBal, div_self hq1]

/-- **Mass term.** `[2] − 2 = (q − 1)²/q`, the mass² of the chain. -/
theorem mass_sq (q : K) (hq : q ≠ 0) : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by
  field_simp
  ring

/-- **Splitting.** The ladder diagonal `[2]` is the Laplacian diagonal `2` plus `m² = [2] − 2`. -/
theorem ladder_eq_laplacian_add_mass (q : K) : q + q⁻¹ = 2 + (q + q⁻¹ - 2) := by ring

/-- **Off-diagonal rows of the Green function.** The column `i ↦ [i]` is harmonic for the
massive Laplacian: `[2][k+1] − [k] − [k+2] = 0`. -/
theorem green_row_off (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (k : ℕ) :
    (q + q⁻¹) * qIntBal q (k + 1) - qIntBal q k - qIntBal q (k + 2) = 0 := by
  rw [qIntBal_three_term q hq hq1 k]
  ring

/-- `[a+1][b+2] − [a][b+1] = [a+b+2]`, by induction on `a` from the three-term recurrence. -/
theorem casoratian_aux (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (a : ℕ) :
    ∀ b : ℕ, qIntBal q (a + 1) * qIntBal q (b + 2) - qIntBal q a * qIntBal q (b + 1)
      = qIntBal q (a + b + 2) := by
  induction a with
  | zero => intro b; simp [qIntBal_one q hq1, qIntBal_zero]
  | succ a ih =>
    intro b
    have t1 := qIntBal_three_term q hq hq1 a
    have t2 := qIntBal_three_term q hq hq1 (b + 1)
    have hb := ih (b + 1)
    have e : a + (b + 1) + 2 = a + 1 + b + 2 := by ring
    rw [e] at hb
    show qIntBal q (a + 2) * qIntBal q (b + 2) - qIntBal q (a + 1) * qIntBal q (b + 1)
      = qIntBal q (a + 1 + b + 2)
    rw [t1]
    linear_combination hb - qIntBal q (a + 1) * t2

/-- **Casoratian identity.** `[2][a+1][b+1] − [a][b+1] − [a+1][b] = [a+b+2]`. -/
theorem casoratian (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (a b : ℕ) :
    (q + q⁻¹) * qIntBal q (a + 1) * qIntBal q (b + 1) - qIntBal q a * qIntBal q (b + 1)
      - qIntBal q (a + 1) * qIntBal q b = qIntBal q (a + b + 2) := by
  have t := qIntBal_three_term q hq hq1 b
  linear_combination casoratian_aux q hq hq1 a b - qIntBal q (a + 1) * t

/-- **Diagonal rows of the Green function.** With `G(i, j) = [i<][N+1−i>]/[N+1]` on `N = a + b + 1`
sites, at `i = j = a + 1` the row `[2]G(i,i) − G(i−1,i) − G(i+1,i)` equals `1`. -/
theorem green_row_diag (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (a b : ℕ)
    (hN : qIntBal q (a + b + 2) ≠ 0) :
    ((q + q⁻¹) * qIntBal q (a + 1) * qIntBal q (b + 1) - qIntBal q a * qIntBal q (b + 1)
      - qIntBal q (a + 1) * qIntBal q b) / qIntBal q (a + b + 2) = 1 := by
  rw [casoratian q hq hq1 a b, div_self hN]

/-- **Infinite chain, centre row.** `g(x) = q^{−|x|}/h`: `[2] g(0) − 2 g(1) = 1`. -/
theorem green_infinite_centre (q : K) (hq1 : q - q⁻¹ ≠ 0) :
    (q + q⁻¹) * (1 / (q - q⁻¹)) - 2 * (q⁻¹ / (q - q⁻¹)) = 1 := by
  have e : (q + q⁻¹) * (1 / (q - q⁻¹)) - 2 * (q⁻¹ / (q - q⁻¹)) = (q - q⁻¹) / (q - q⁻¹) := by
    ring
  rw [e, div_self hq1]

/-- **Infinite chain, tail rows.** `[2] q^{−(x+1)} − q^{−x} − q^{−(x+2)} = 0`. -/
theorem green_infinite_tail (q : K) (hq : q ≠ 0) (x : ℕ) :
    (q + q⁻¹) * q⁻¹ ^ (x + 1) - q⁻¹ ^ x - q⁻¹ ^ (x + 2) = 0 := by
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  linear_combination q⁻¹ ^ x * h

/-! ### G2 — pivot-normalised couplings and diagonal are rhombus angles (`Q = q²`) -/

/-- `[n] · ((q² − 1) qⁿ) = q (Q^n − 1)`: the balanced `q`-integer in `Q`-form. -/
theorem qIntBal_Qform (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (n : ℕ) :
    qIntBal q n * ((q ^ 2 - 1) * q ^ n) = q * ((q ^ 2) ^ n - 1) := by
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have hp : q ^ n * q⁻¹ ^ n = 1 := by rw [← mul_pow, h, one_pow]
  unfold qIntBal
  rw [div_mul_eq_mul_div, div_eq_iff hq1]
  linear_combination ((q ^ 2) ^ n - 1) * h - (q ^ 2 - 1) * hp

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
def cosBeta (Q : K) (k : ℕ) : K := (Q - 1) * (Q ^ (k + 1) + 1) / ((Q + 1) * (Q ^ (k + 1) - 1))

/-- **Coupling = Kenyon rhombus weight.** `tan²(β_k/2) = (1 − cos β_k)/(1 + cos β_k)` equals
`Q(Qᵏ − 1)/(Q^{k+2} − 1)`. -/
theorem tan_sq_half (Q : K) (k : ℕ) (h2 : (2 : K) ≠ 0) (hQ1 : Q + 1 ≠ 0)
    (hk1 : Q ^ (k + 1) - 1 ≠ 0) (hk2 : Q ^ (k + 2) - 1 ≠ 0) :
    (1 - cosBeta Q k) / (1 + cosBeta Q k) = Q * (Q ^ k - 1) / (Q ^ (k + 2) - 1) := by
  have hD : (Q + 1) * (Q ^ (k + 1) - 1) ≠ 0 := mul_ne_zero hQ1 hk1
  have hplus : 1 + cosBeta Q k = 2 * (Q ^ (k + 2) - 1) / ((Q + 1) * (Q ^ (k + 1) - 1)) := by
    unfold cosBeta; field_simp; ring
  have hminus : 1 - cosBeta Q k = 2 * Q * (Q ^ k - 1) / ((Q + 1) * (Q ^ (k + 1) - 1)) := by
    unfold cosBeta; field_simp; ring
  rw [hplus, hminus, div_div_div_cancel_right₀ hD]
  field_simp

/-- **The pivot-normalised coupling squared**, `1/(r_k r_{k+1}) = [k]/[k+2]`, is
`tan²(β_k/2)`. -/
theorem coupling_sq_eq_tan_sq (q : K) (k : ℕ) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0)
    (h2 : (2 : K) ≠ 0) (hQ1 : q ^ 2 + 1 ≠ 0) (hk1 : (q ^ 2) ^ (k + 1) - 1 ≠ 0)
    (hk2 : (q ^ 2) ^ (k + 2) - 1 ≠ 0) :
    qIntBal q k / qIntBal q (k + 2) = (1 - cosBeta (q ^ 2) k) / (1 + cosBeta (q ^ 2) k) := by
  rw [tan_sq_half (q ^ 2) k h2 hQ1 hk1 hk2]
  have hs : q ^ 2 - 1 ≠ 0 := by
    intro h0; apply hq1; field_simp; linear_combination h0
  have a := qIntBal_Qform q hq hq1 k
  have b := qIntBal_Qform q hq hq1 (k + 2)
  have ek : qIntBal q k = q * ((q ^ 2) ^ k - 1) / ((q ^ 2 - 1) * q ^ k) := by
    rw [eq_div_iff (mul_ne_zero hs (pow_ne_zero _ hq))]; exact a
  have ek2 : qIntBal q (k + 2) = q * ((q ^ 2) ^ (k + 2) - 1) / ((q ^ 2 - 1) * q ^ (k + 2)) := by
    rw [eq_div_iff (mul_ne_zero hs (pow_ne_zero _ hq))]; exact b
  rw [ek, ek2]
  field_simp
  ring

/-- **The pivot-normalised diagonal**, `[2]/r_k = [2][k]/[k+1]`, is
`[2]² sin²(β_k/2) = [2]² (1 − cos β_k)/2`; in `Q`-form both are `(Q + 1)(Qᵏ − 1)/(Q^{k+1} − 1)`. -/
theorem diag_eq_sin_sq (q : K) (k : ℕ) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0)
    (h2 : (2 : K) ≠ 0) (hQ1 : q ^ 2 + 1 ≠ 0) (hk1 : (q ^ 2) ^ (k + 1) - 1 ≠ 0) :
    (q + q⁻¹) * qIntBal q k / qIntBal q (k + 1)
      = (q + q⁻¹) ^ 2 * ((1 - cosBeta (q ^ 2) k) / 2) := by
  have hs : q ^ 2 - 1 ≠ 0 := by
    intro h0; apply hq1; field_simp; linear_combination h0
  have a := qIntBal_Qform q hq hq1 k
  have b := qIntBal_Qform q hq hq1 (k + 1)
  have ek : qIntBal q k = q * ((q ^ 2) ^ k - 1) / ((q ^ 2 - 1) * q ^ k) := by
    rw [eq_div_iff (mul_ne_zero hs (pow_ne_zero _ hq))]; exact a
  have ek1 : qIntBal q (k + 1) = q * ((q ^ 2) ^ (k + 1) - 1) / ((q ^ 2 - 1) * q ^ (k + 1)) := by
    rw [eq_div_iff (mul_ne_zero hs (pow_ne_zero _ hq))]; exact b
  rw [ek, ek1]
  unfold cosBeta
  field_simp
  ring

/-! ### Rates (exact error terms) -/

theorem coupling_sq_rate (Q : K) (k : ℕ) (hQ : Q ≠ 0) (hk2 : Q ^ (k + 2) - 1 ≠ 0) :
    Q * (Q ^ k - 1) / (Q ^ (k + 2) - 1) - 1 / Q = -(Q ^ 2 - 1) / (Q * (Q ^ (k + 2) - 1)) := by
  field_simp
  ring

theorem diag_rate (Q : K) (k : ℕ) (hQ : Q ≠ 0) (hk1 : Q ^ (k + 1) - 1 ≠ 0) :
    (Q + 1) * (Q ^ k - 1) / (Q ^ (k + 1) - 1) - (1 + 1 / Q)
      = -(Q ^ 2 - 1) / (Q * (Q ^ (k + 1) - 1)) := by
  field_simp
  ring

theorem cos_rate (Q : K) (k : ℕ) (hQ1 : Q + 1 ≠ 0) (hk1 : Q ^ (k + 1) - 1 ≠ 0) :
    cosBeta Q k - (Q - 1) / (Q + 1) = 2 * (Q - 1) / ((Q + 1) * (Q ^ (k + 1) - 1)) := by
  unfold cosBeta
  field_simp
  ring

end Field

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
