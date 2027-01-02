import BraidKnotOctonion.AJFigureEight
import BraidKnotOctonion.AJFigureEightTelescope
import MathlibExt.UnitSpecialization

/-!
# QOU.BraidKnot.AJFigureEightAnnihilation

**The general-`N` annihilation, proved — `StrongAJFigureEight` is now
sorry-free** (bean `udmw`, assembly tranche).

This file discharges the one remaining `sorry` of the AJ-in-QOU tranche:
the explicit order-2 operator (`figureEightOperator`) annihilates the
colored Jones tower of `4₁` at **every** `q ≠ 0` — including roots of
unity.  The proof is the qZeilberger certificate telescope
(`computations/aj_figure_eight_certificate.py`), reassembled
**division-free**: the rational certificate's `(q^k − q^N)(q^k − q^{N+1})`
denominators vanish at the tower boundary and at roots of unity, so the
telescoping sequence `certW` is defined through the split products of
`AJFigureEightTelescope` with divisions only by powers of `q`, `x = q^N`
and the nonvanishing clearing product `clearD`.  The B-side shift
denominators are consumed exactly by factors the operator itself supplies
(`a₂ ∋ (xq²−1)`, `a₁ ∋ (xq−1)²`, the A-shift `∋ (qx−1)`) — the structural
reason the telescope closes without genericity hypotheses.

Every identity transcribed here is pre-verified exactly in
`computations/aj_figure_eight_telescope_assembly_check.py`
(master local identity [K3], boundary `W(0) = −rhs` [W0], the `N = 0`
instance [N0], and a full simulation of this file's `certW` telescope for
`N = 1..6` [SIM]).

## Structure

* `clearD` — the clearing product `∏_{j<k} x·q^{j+1}` (nonzero for `q ≠ 0`).
* `certW` — the division-free telescoping sequence (`k = 0, 1` boundary
  values; `k ≥ 2` the pole-cleared certificate form).
* `certW_local_step_zero/_one/certW_local_step` — the local identity
  `a₂F(N+2,k) + a₁F(N+1,k) + a₀F(N,k) = certW(k+1) − certW(k)` at
  `k = 0`, `k = 1`, `k ≥ 2`.
* `certW_top_eq_zero` — `certW(N+2) = 0` (the `risingA` termination zero).
* `figureEightOperator_annihilates_field` — the summed telescope, all `N`, all
  `q ≠ 0` in a field; `figureEightOperator_annihilates` — the same at every unit
  of a commutative ring.
* The **sorry-free instance** `StrongAJFigureEight K` (superseding the
  cited-sorry instance formerly in `AJFigureEight.lean`).

## Base ring (§7c)

The result `figureEightOperator_annihilates` holds at every unit `q` of every
commutative ring.  The certificate telescope clears denominators in a field; the
identity is then moved to the ring by `LaurentAtUnit.atUnit_eq_of_field`, since
both sides are the images of elements of `ℤ[T;T⁻¹]`, which embeds in its field of
fractions.  The instance asks for `[Algebra ℚ K]`, inherited from its nontriviality
witness.  No `ℝ`, no ordering, no archimedean constructs.
-/

namespace QOU.BraidKnot.AJFigureEight

open Finset
open QOU.BraidKnot.HabiroNewtonLadder

/-- Generic fraction field `Frac(ℤ[T; T⁻¹])` used for the pole-cleared certificate telescope. -/
private abbrev FEFrac := FractionRing (LaurentPolynomial ℤ)

/-! ## The clearing product -/

/-- `clearD q x k = ∏_{j<k} x·q^{j+1}` — the per-factor denominators of the
    Newton ladder at `x + x⁻¹`, as one product (nonzero for `q, x ≠ 0`). -/
noncomputable def clearD (q x : FEFrac) (k : ℕ) : FEFrac :=
  ∏ j ∈ Finset.range k, (x * q ^ (j + 1))

theorem clearD_succ (q x : FEFrac) (k : ℕ) :
    clearD q x (k + 1) = clearD q x k * (x * q ^ (k + 1)) := by
  unfold clearD; rw [Finset.prod_range_succ]

theorem clearD_ne_zero {q x : FEFrac} (hq : q ≠ 0) (hx : x ≠ 0) (k : ℕ) :
    clearD q x k ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun _ _ => mul_ne_zero hx (pow_ne_zero _ hq)

/-- Color shift of the clearing product: `clearD_{qx}(k) = q^k · clearD_x(k)`. -/
theorem clearD_shift (q x : FEFrac) (k : ℕ) :
    clearD q (q * x) k = q ^ k * clearD q x k := by
  unfold clearD
  have h : ∀ j ∈ Finset.range k,
      q * x * q ^ (j + 1) = q * (x * q ^ (j + 1)) := by
    intro j _; ring
  rw [Finset.prod_congr rfl h, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.card_range]

/-! ## The division-free telescoping sequence -/

/-- The certificate telescoping sequence, division-free.  `certW q x k` is
    the pole-cleared value of `Cert(q, x, q^k) · F(N, k)`:

    * `k = 0`: `−rhs(q,x)` (the boundary value `−Cert(x,1)` — the content
      of `feCert_boundary`);
    * `k = 1`: the explicit cleared value;
    * `k ≥ 2`: `−C·(1−x)(1−qx)·q^k·A(k−2)·B(k) / (q²x⁷·clearD(k))` with
      `C = (qx+1)(qx²−1)(q³x²−1)` — divisions only by powers and `clearD`,
      all nonzero for `q, x ≠ 0`. -/
noncomputable def certW (q x : FEFrac) : ℕ → FEFrac
  | 0 => -feRhs q x
  | 1 => -((q * x - 1) ^ 2 * (q * x + 1) * (q * x ^ 2 - 1)
      * (q ^ 3 * x ^ 2 - 1)) / (q ^ 2 * x ^ 8)
  | (m + 2) =>
      -((q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x ^ 2 - 1)
          * (1 - x) * (1 - q * x) * q ^ (m + 2)
          * risingA q x m * risingB q x (m + 2))
        / (q ^ 2 * x ^ 7 * clearD q x (m + 2))

/-- **Top of the tower**: at `x = q^N` with `N ≥ 1` the telescoping
    sequence vanishes at `k = N + 2` — the `j = N − 1` factor of
    `risingA q (q^N) N` is `q^N − q^N = 0`.  Division-free, so no
    genericity hypothesis is needed. -/
theorem certW_top_eq_zero (q : FEFrac) {N : ℕ} (hN : 1 ≤ N) :
    certW q (q ^ N) (N + 2) = 0 := by
  have hA : risingA q (q ^ N) N = 0 := by
    refine Finset.prod_eq_zero (i := N - 1)
      (Finset.mem_range.mpr (by omega)) ?_
    have h1 : N - 1 + 1 = N := by omega
    rw [h1, sub_self]
  show -((q * q ^ N + 1) * (q * (q ^ N) ^ 2 - 1) * (q ^ 3 * (q ^ N) ^ 2 - 1)
      * (1 - q ^ N) * (1 - q * q ^ N) * q ^ (N + 2)
      * risingA q (q ^ N) N * risingB q (q ^ N) (N + 2))
    / (q ^ 2 * (q ^ N) ^ 7 * clearD q (q ^ N) (N + 2)) = 0
  rw [hA]
  simp

/-! ## The local telescope steps -/

section LocalSteps
set_option maxHeartbeats 1600000
set_option maxRecDepth 16384

/-- Local step at `k = 0` (all three ladder values are `1`):
    `a₂ + a₁ + a₀ = certW(1) − certW(0)` — the boundary identity
    `W(0) = −rhs` in step form ([W0] in the pre-verification). -/
theorem certW_local_step_zero {q x : FEFrac} (hq : q ≠ 0) (hx : x ≠ 0) :
    feCoeff 2 q x + feCoeff 1 q x + feCoeff 0 q x
      = certW q x 1 - certW q x 0 := by
  show feCoeff 2 q x + feCoeff 1 q x + feCoeff 0 q x
      = -((q * x - 1) ^ 2 * (q * x + 1) * (q * x ^ 2 - 1)
          * (q ^ 3 * x ^ 2 - 1)) / (q ^ 2 * x ^ 8) - -feRhs q x
  simp only [feCoeff, feRhs, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-x⁻¹^6*(q*x
      + 1)*(q^5*x^5*q⁻¹^2*x⁻¹^2 - q^5*x^4*q⁻¹^2*x⁻¹ - q^4*x^4*q⁻¹*x⁻¹ - q^4*x^3*q⁻¹^2*x⁻¹^2
      + q^4*x^2*q⁻¹^2*x⁻¹ + q^3*x^2*q⁻¹*x⁻¹ + 2*q^3*x^2*q⁻¹ - q^3*x*q⁻¹ - q^2*x^3*q⁻¹^2*x⁻¹^2
      + q^2*x^2*q⁻¹^2*x⁻¹ + 2*q^2*x^2 - 2*q^2*x*q⁻¹ - q^2*x + q*x^2*q⁻¹*x⁻¹
      + q*x*q⁻¹^2*x⁻¹^2 - q*x*q⁻¹ - 2*q*x - q*q⁻¹^2*x⁻¹ + 2*q*q⁻¹ - x - q⁻¹*x⁻¹
      + 2)) * (mul_inv_cancel₀ hq) + (q^2*q⁻¹^2*x⁻¹^6*(q*x
      + 1)*(q^4*x^4*q⁻¹*x⁻¹ - q^3*x^2*q⁻¹*x⁻¹ - 2*q^2*x^3*x⁻¹ + q^2*x^2*x⁻¹ - 2*q^2*x^2
      + q^2*x - q*x^2*q⁻¹*x⁻¹ + 2*q*x^2*x⁻¹ + 2*q*x + x^2*x⁻¹ - 2*x*x⁻¹ + x
      + q⁻¹*x⁻¹ - 2)) * (mul_inv_cancel₀ hx)

/-- Local step at `k = 1`: the three ladder factors are the explicit
    `Λ_M − λ₁`, and `certW 2` is the explicit cleared form. -/
theorem certW_local_step_one {q : FEFrac} (hq : q ≠ 0) (N : ℕ) :
    feCoeff 2 q (q ^ N) * (lam q (N + 2) - lam q 1)
        + feCoeff 1 q (q ^ N) * (lam q (N + 1) - lam q 1)
        + feCoeff 0 q (q ^ N) * (lam q N - lam q 1)
      = certW q (q ^ N) 2 - certW q (q ^ N) 1 := by
  have hx : (q : FEFrac) ^ N ≠ 0 := pow_ne_zero _ hq
  have hxq1 : (q : FEFrac) ^ (N + 1) = q * q ^ N := by rw [pow_succ]; ring
  have hxq2 : (q : FEFrac) ^ (N + 2) = q * (q * q ^ N) := by
    rw [pow_succ, pow_succ]; ring
  have hl0 : lam q N - lam q 1
      = (q ^ N - q) * (q ^ N * q - 1) / (q ^ N * q) := by
    simp only [lam, Ring.inverse_eq_inv']
    rw [pow_one]
    have f1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
    have f2 : q ^ N * q⁻¹ ^ N = 1 := by rw [← mul_pow, f1, one_pow]
    simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    generalize q⁻¹ ^ N = y at f2 ⊢
    generalize q ^ N = x at f2 ⊢
    generalize q⁻¹ = u at f1 ⊢
    linear_combination (q + u - x) * f2 + (q*x*y - x^2*y - y) * f1
  have hl1 : lam q (N + 1) - lam q 1
      = (q * q ^ N - q) * (q * q ^ N * q - 1) / (q * q ^ N * q) := by
    simp only [lam, Ring.inverse_eq_inv']
    rw [pow_one, hxq1]
    have f1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
    have f2 : q ^ N * q⁻¹ ^ N = 1 := by rw [← mul_pow, f1, one_pow]
    simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    generalize q⁻¹ ^ N = y at f2 ⊢
    generalize q ^ N = x at f2 ⊢
    generalize q⁻¹ = u at f1 ⊢
    linear_combination (-q*x + q + u) * f2 + (-q^2*u*x^2*y + q^2*u*x*y - q*x^2*y + q*x*y + u*x*y - u*y) * f1
  have hl2 : lam q (N + 2) - lam q 1
      = (q * (q * q ^ N) - q) * (q * (q * q ^ N) * q - 1)
          / (q * (q * q ^ N) * q) := by
    simp only [lam, Ring.inverse_eq_inv']
    rw [pow_one, hxq2]
    have f1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
    have f2 : q ^ N * q⁻¹ ^ N = 1 := by rw [← mul_pow, f1, one_pow]
    simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    generalize q⁻¹ ^ N = y at f2 ⊢
    generalize q ^ N = x at f2 ⊢
    generalize q⁻¹ = u at f1 ⊢
    linear_combination (-q^2*x + q + u) * f2 + (-q^4*u^2*x^2*y + q^3*u^2*x*y - q^3*u*x^2*y + q^2*u*x*y - q^2*x^2*y + q*u^2*x*y + q*x*y - u^2*y + u*x*y) * f1
  rw [hl0, hl1, hl2]
  show feCoeff 2 q (q ^ N)
        * ((q * (q * q ^ N) - q) * (q * (q * q ^ N) * q - 1)
            / (q * (q * q ^ N) * q))
      + feCoeff 1 q (q ^ N)
        * ((q * q ^ N - q) * (q * q ^ N * q - 1) / (q * q ^ N * q))
      + feCoeff 0 q (q ^ N)
        * ((q ^ N - q) * (q ^ N * q - 1) / (q ^ N * q))
    = -((q * q ^ N + 1) * (q * (q ^ N) ^ 2 - 1) * (q ^ 3 * (q ^ N) ^ 2 - 1)
          * (1 - q ^ N) * (1 - q * q ^ N) * q ^ (0 + 2)
          * risingA q (q ^ N) 0 * risingB q (q ^ N) (0 + 2))
        / (q ^ 2 * (q ^ N) ^ 7 * clearD q (q ^ N) (0 + 2))
      - -((q * q ^ N - 1) ^ 2 * (q * q ^ N + 1) * (q * (q ^ N) ^ 2 - 1)
          * (q ^ 3 * (q ^ N) ^ 2 - 1)) / (q ^ 2 * (q ^ N) ^ 8)
  simp only [feCoeff, Ring.inverse_eq_inv', ← div_eq_mul_inv, risingA, risingB, clearD,
    Finset.prod_range_succ, Finset.prod_range_zero]
  norm_num
  have f1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have f2 : q ^ N * q⁻¹ ^ N = 1 := by rw [← mul_pow, f1, one_pow]
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  generalize q⁻¹ ^ N = y at f2 ⊢
  generalize q ^ N = x at f2 ⊢
  generalize q⁻¹ = u at f1 ⊢
  linear_combination (-q^8*u^3*x^6*y^8 - q^8*u^3*x^5*y^7 + q^7*u^3*x^5*y^8 + q^7*u^3*x^4*y^8 + q^7*u^3*x^4*y^7 + q^7*u^3*x^3*y^7 + q^7*u^2*x^7*y^8 + q^6*u^3*x^5*y^8 + q^6*u^3*x^4*y^7 - q^6*u^3*x^3*y^8 - q^6*u^3*x^2*y^7 - q^6*u^2*x^6*y^8 - q^6*u^2*x^5*y^8 + q^5*u^3*x^5*y^8 - q^5*u^3*x^4*y^8 + q^5*u^3*x^4*y^7 - q^5*u^3*x^3*y^8 - q^5*u^3*x^3*y^7 - q^5*u^3*x^2*y^7 - q^5*u^2*x^5*y^8 + q^5*u^2*x^4*y^8 + q^5*u*x^5*y^8 - q^5*u*x^4*y^8 + q^5*u*x^4*y^7 - q^5*u*x^3*y^7 - q^4*u^3*x^4*y^8 - q^4*u^3*x^3*y^8 - q^4*u^3*x^3*y^7 + q^4*u^3*x^2*y^8 - q^4*u^3*x^2*y^7 + q^4*u^3*x*y^7 - q^4*u^2*x^5*y^8 + q^4*u^2*x^4*y^8 + q^4*u^2*x^3*y^8 - q^4*u*x^6*y^8 + q^4*u*x^5*y^8 - q^4*u*x^5*y^7 - q^4*u*x^4*y^8 + q^4*u*x^4*y^7 + q^4*u*x^3*y^8 - q^4*u*x^3*y^7 + q^4*u*x^2*y^7 - q^3*u^3*x^4*y^8 - q^3*u^3*x^3*y^7 + q^3*u^3*x^2*y^8 + q^3*u^3*x*y^7 + q^3*u^2*x^4*y^8 + q^3*u^2*x^3*y^8 - q^3*u^2*x^2*y^8 + q^3*u*x^5*y^8 - q^3*u*x^4*y^8 + q^3*u*x^4*y^7 - q^3*u*x^3*y^7 + q^2*u^3*x^3*y^8 + q^2*u^3*x^2*y^8 + q^2*u^3*x^2*y^7 + q^2*u^3*x*y^7 + q^2*u^2*x^3*y^8 - q^2*u^2*x^2*y^8 - q^2*u*x^3*y^8 + q^2*u*x^2*y^8 - q^2*u*x^2*y^7 + q^2*u*x*y^7 - q*u^3*x*y^8 - q*u^3*y^7 - q*u^2*x^2*y^8 - q*u^2*x*y^8 + q*u*x^4*y^8 - q*u*x^3*y^8 + q*u*x^3*y^7 + q*u*x^2*y^8 - q*u*x^2*y^7 - q*u*x*y^8 + q*u*x*y^7 - q*u*y^7 + u^2*y^8 - u*x^3*y^8 + u*x^2*y^8 - u*x^2*y^7 + u*x*y^7) * f2 + (q^10*u^4*x^9*y^9 - q^10*u^4*x^8*y^9 - q^9*u^4*x^8*y^9 + q^9*u^4*x^6*y^9 - q^8*u^4*x^8*y^9 + 2*q^8*u^4*x^6*y^9 - q^8*u^4*x^5*y^9 + q^8*u^3*x^8*y^9 - q^8*u^3*x^7*y^9 + 2*q^7*u^4*x^6*y^9 - q^7*u^4*x^5*y^9 - q^7*u^4*x^4*y^9 - q^7*u^3*x^7*y^9 + q^7*u^3*x^6*y^9 + q^7*u^2*x^8*y^9 + 2*q^6*u^4*x^6*y^9 - 2*q^6*u^4*x^5*y^9 - q^6*u^4*x^4*y^9 + q^6*u^4*x^3*y^9 - q^6*u^3*x^7*y^9 + q^6*u^3*x^6*y^9 - q^6*u^2*x^7*y^9 - q^6*u^2*x^5*y^9 + q^5*u^4*x^6*y^9 - q^5*u^4*x^5*y^9 - 2*q^5*u^4*x^4*y^9 + 2*q^5*u^4*x^3*y^9 + q^5*u^3*x^6*y^9 - q^5*u^3*x^5*y^9 - q^5*u^2*x^7*y^9 + q^5*u^2*x^4*y^9 + q^5*u*x^6*y^9 - q^5*u*x^5*y^9 - q^4*u^4*x^5*y^9 - q^4*u^4*x^4*y^9 + 2*q^4*u^4*x^3*y^9 - q^4*u^3*x^4*y^9 + q^4*u^3*x^3*y^9 + q^4*u^2*x^4*y^9 - q^4*u*x^7*y^9 + q^4*u*x^6*y^9 - q^4*u*x^5*y^9 + q^4*u*x^4*y^9 - q^3*u^4*x^4*y^9 + 2*q^3*u^4*x^3*y^9 - q^3*u^4*x*y^9 + q^3*u^3*x^3*y^9 - q^3*u^3*x^2*y^9 + q^3*u^2*x^5*y^9 + q^3*u*x^6*y^9 - q^3*u*x^5*y^9 + q^2*u^4*x^3*y^9 - q^2*u^4*x*y^9 + q^2*u^3*x^3*y^9 - q^2*u^3*x^2*y^9 + q^2*u^2*x^5*y^9 - q^2*u^2*x^2*y^9 - q^2*u*x^4*y^9 + q^2*u*x^3*y^9 - q*u^4*x*y^9 + q*u^4*y^9 - q*u^3*x^2*y^9 + q*u^3*x*y^9 - q*u^2*x^4*y^9 - q*u^2*x^2*y^9 + q*u*x^5*y^9 - q*u*x^4*y^9 + q*u*x^3*y^9 - q*u*x^2*y^9 + u^2*x*y^9 - u*x^4*y^9 + u*x^3*y^9) * f1

/-- **Local step at `k = m + 2` — the master identity.**  All divisions are
    by powers of `q`, `x` and by `clearD` (nonzero); the B-side shift
    denominators `(xq−1)`, `(xq²−1)` are consumed exactly by the factors
    the operator supplies, so the identity holds for every `q ≠ 0` —
    roots of unity included ([K3] + [SIM] in the pre-verification). -/
theorem certW_local_step {q : FEFrac} (hq : q ≠ 0) (N m : ℕ) :
    feCoeff 2 q (q ^ N) * newtonLadder (lam q) (lam q (N + 2)) (m + 2)
        + feCoeff 1 q (q ^ N) * newtonLadder (lam q) (lam q (N + 1)) (m + 2)
        + feCoeff 0 q (q ^ N) * newtonLadder (lam q) (lam q N) (m + 2)
      = certW q (q ^ N) (m + 3) - certW q (q ^ N) (m + 2) := by
  have hx : (q : FEFrac) ^ N ≠ 0 := pow_ne_zero _ hq
  have hD : clearD q (q ^ N) (m + 2) ≠ 0 := clearD_ne_zero hq hx _
  have hqp : ∀ a : ℕ, (q : FEFrac) ^ a ≠ 0 := fun a => pow_ne_zero _ hq
  have hxq1 : (q : FEFrac) ^ (N + 1) = q * q ^ N := by rw [pow_succ]; ring
  have hxq2 : (q : FEFrac) ^ (N + 2) = q * (q * q ^ N) := by
    rw [pow_succ, pow_succ]; ring
  -- B-side constraints (division-free)
  have hc1 : (q ^ N * q - 1) * risingB q (q * q ^ N) (m + 2)
      = risingB q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1) - 1) := by
    rw [risingB_shift, risingB_succ]
  have hc2 : (q * q ^ N * q - 1) * risingB q (q * (q * q ^ N)) (m + 2)
      = risingB q (q * q ^ N) (m + 2) * (q * q ^ N * q ^ (m + 2 + 1) - 1) := by
    rw [risingB_shift, risingB_succ]
  -- ladder value at color N
  have hF0 : newtonLadder (lam q) (lam q N) (m + 2)
      = risingA q (q ^ N) m * (q ^ N - q ^ (m + 1)) * (q ^ N - q ^ (m + 2))
          * risingB q (q ^ N) (m + 2) / clearD q (q ^ N) (m + 2) := by
    rw [eq_div_iff hD]
    calc newtonLadder (lam q) (lam q N) (m + 2) * clearD q (q ^ N) (m + 2)
        = risingA q (q ^ N) (m + 2) * risingB q (q ^ N) (m + 2) :=
          newtonLadder_lam_split hq.isUnit N (m + 2)
      _ = risingA q (q ^ N) m * (q ^ N - q ^ (m + 1)) * (q ^ N - q ^ (m + 2))
            * risingB q (q ^ N) (m + 2) := by
          rw [risingA_succ, risingA_succ]
  -- ladder value at color N + 1
  have hF1 : newtonLadder (lam q) (lam q (N + 1)) (m + 2)
      = (q ^ N - 1) * risingA q (q ^ N) m * (q ^ N - q ^ (m + 1))
          * risingB q (q * q ^ N) (m + 2) / clearD q (q ^ N) (m + 2) := by
    rw [eq_div_iff hD]
    refine mul_left_cancel₀ (hqp (m + 2)) ?_
    have hsplit := newtonLadder_lam_split hq.isUnit (N + 1) (m + 2)
    rw [hxq1] at hsplit
    have hfold : (∏ j ∈ Finset.range (m + 2), (q * q ^ N * q ^ (j + 1)))
        = clearD q (q * q ^ N) (m + 2) := rfl
    rw [hfold] at hsplit
    calc q ^ (m + 2)
            * (newtonLadder (lam q) (lam q (N + 1)) (m + 2)
                * clearD q (q ^ N) (m + 2))
        = newtonLadder (lam q) (lam q (N + 1)) (m + 2)
            * (q ^ (m + 2) * clearD q (q ^ N) (m + 2)) := by ring
      _ = newtonLadder (lam q) (lam q (N + 1)) (m + 2)
            * clearD q (q * q ^ N) (m + 2) := by rw [← clearD_shift]
      _ = risingA q (q * q ^ N) (m + 2) * risingB q (q * q ^ N) (m + 2) :=
          hsplit
      _ = q ^ (m + 2) * (q ^ N - 1) * risingA q (q ^ N) (m + 1)
            * risingB q (q * q ^ N) (m + 2) := by rw [risingA_shift]
      _ = q ^ (m + 2) * (q ^ N - 1)
            * (risingA q (q ^ N) m * (q ^ N - q ^ (m + 1)))
            * risingB q (q * q ^ N) (m + 2) := by rw [risingA_succ]
      _ = q ^ (m + 2)
            * ((q ^ N - 1) * risingA q (q ^ N) m * (q ^ N - q ^ (m + 1))
                * risingB q (q * q ^ N) (m + 2)) := by ring
  -- ladder value at color N + 2
  have hF2 : newtonLadder (lam q) (lam q (N + 2)) (m + 2)
      = (q * q ^ N - 1) * (q ^ N - 1) * risingA q (q ^ N) m
          * risingB q (q * (q * q ^ N)) (m + 2)
          / (q * clearD q (q ^ N) (m + 2)) := by
    rw [eq_div_iff (mul_ne_zero hq hD)]
    refine mul_left_cancel₀ (mul_ne_zero (hqp (m + 2)) (hqp (m + 1))) ?_
    have hsplit := newtonLadder_lam_split hq.isUnit (N + 2) (m + 2)
    rw [hxq2] at hsplit
    have hfold : (∏ j ∈ Finset.range (m + 2), (q * (q * q ^ N) * q ^ (j + 1)))
        = clearD q (q * (q * q ^ N)) (m + 2) := rfl
    rw [hfold] at hsplit
    calc q ^ (m + 2) * q ^ (m + 1)
            * (newtonLadder (lam q) (lam q (N + 2)) (m + 2)
                * (q * clearD q (q ^ N) (m + 2)))
        = newtonLadder (lam q) (lam q (N + 2)) (m + 2)
            * (q ^ (m + 2) * (q ^ (m + 1) * q * clearD q (q ^ N) (m + 2))) := by
          ring
      _ = newtonLadder (lam q) (lam q (N + 2)) (m + 2)
            * (q ^ (m + 2) * (q ^ (m + 2) * clearD q (q ^ N) (m + 2))) := by
          rw [pow_succ]
      _ = newtonLadder (lam q) (lam q (N + 2)) (m + 2)
            * (q ^ (m + 2) * clearD q (q * q ^ N) (m + 2)) := by
          rw [← clearD_shift]
      _ = newtonLadder (lam q) (lam q (N + 2)) (m + 2)
            * clearD q (q * (q * q ^ N)) (m + 2) := by
          rw [← clearD_shift q (q * q ^ N)]
      _ = risingA q (q * (q * q ^ N)) (m + 2)
            * risingB q (q * (q * q ^ N)) (m + 2) := hsplit
      _ = q ^ (m + 2) * (q * q ^ N - 1) * risingA q (q * q ^ N) (m + 1)
            * risingB q (q * (q * q ^ N)) (m + 2) := by rw [risingA_shift]
      _ = q ^ (m + 2) * (q * q ^ N - 1)
            * (q ^ (m + 1) * (q ^ N - 1) * risingA q (q ^ N) m)
            * risingB q (q * (q * q ^ N)) (m + 2) := by rw [risingA_shift]
      _ = q ^ (m + 2) * q ^ (m + 1)
            * ((q * q ^ N - 1) * (q ^ N - 1) * risingA q (q ^ N) m
                * risingB q (q * (q * q ^ N)) (m + 2)) := by ring
  -- eliminate B2 (the a2-factor (xq^2-1) and the A-shift factor (qx-1)
  -- exactly consume both shift denominators)
  have hB2elim : (q ^ N * q ^ 2 - 1)
        * ((q * q ^ N - 1) * risingB q (q * (q * q ^ N)) (m + 2))
      = risingB q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1) - 1)
          * (q * q ^ N * q ^ (m + 2 + 1) - 1) := by
    calc (q ^ N * q ^ 2 - 1)
            * ((q * q ^ N - 1) * risingB q (q * (q * q ^ N)) (m + 2))
        = (q * q ^ N * q - 1) * risingB q (q * (q * q ^ N)) (m + 2)
            * (q ^ N * q - 1) := by ring
      _ = risingB q (q * q ^ N) (m + 2) * (q * q ^ N * q ^ (m + 2 + 1) - 1)
            * (q ^ N * q - 1) := by rw [hc2]
      _ = (q ^ N * q - 1) * risingB q (q * q ^ N) (m + 2)
            * (q * q ^ N * q ^ (m + 2 + 1) - 1) := by ring
      _ = risingB q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1) - 1)
            * (q * q ^ N * q ^ (m + 2 + 1) - 1) := by rw [hc1]
  -- assemble
  rw [hF0, hF1, hF2]
  show feCoeff 2 q (q ^ N)
        * ((q * q ^ N - 1) * (q ^ N - 1) * risingA q (q ^ N) m
            * risingB q (q * (q * q ^ N)) (m + 2)
            / (q * clearD q (q ^ N) (m + 2)))
      + feCoeff 1 q (q ^ N)
        * ((q ^ N - 1) * risingA q (q ^ N) m * (q ^ N - q ^ (m + 1))
            * risingB q (q * q ^ N) (m + 2) / clearD q (q ^ N) (m + 2))
      + feCoeff 0 q (q ^ N)
        * (risingA q (q ^ N) m * (q ^ N - q ^ (m + 1)) * (q ^ N - q ^ (m + 2))
            * risingB q (q ^ N) (m + 2) / clearD q (q ^ N) (m + 2))
    = -((q * q ^ N + 1) * (q * (q ^ N) ^ 2 - 1) * (q ^ 3 * (q ^ N) ^ 2 - 1)
          * (1 - q ^ N) * (1 - q * q ^ N) * q ^ (m + 3)
          * risingA q (q ^ N) (m + 1) * risingB q (q ^ N) (m + 2 + 1))
        / (q ^ 2 * (q ^ N) ^ 7 * clearD q (q ^ N) (m + 2 + 1))
      - -((q * q ^ N + 1) * (q * (q ^ N) ^ 2 - 1) * (q ^ 3 * (q ^ N) ^ 2 - 1)
          * (1 - q ^ N) * (1 - q * q ^ N) * q ^ (m + 2)
          * risingA q (q ^ N) m * risingB q (q ^ N) (m + 2))
        / (q ^ 2 * (q ^ N) ^ 7 * clearD q (q ^ N) (m + 2))
  rw [show risingA q (q ^ N) (m + 1)
        = risingA q (q ^ N) m * (q ^ N - q ^ (m + 1)) from
      risingA_succ q (q ^ N) m,
    show risingB q (q ^ N) (m + 2 + 1)
        = risingB q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1) - 1) from
      risingB_succ q (q ^ N) (m + 2),
    show clearD q (q ^ N) (m + 2 + 1)
        = clearD q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1)) from
      clearD_succ q (q ^ N) (m + 2)]
  -- expose the eliminations inside the a2 and a1 terms
  have ha2 : feCoeff 2 q (q ^ N)
        * ((q * q ^ N - 1) * (q ^ N - 1) * risingA q (q ^ N) m
            * risingB q (q * (q * q ^ N)) (m + 2)
            / (q * clearD q (q ^ N) (m + 2)))
      = ((q ^ N) ^ 2 * q - 1) * (q ^ N - 1) * risingA q (q ^ N) m
          * (risingB q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1) - 1)
              * (q * q ^ N * q ^ (m + 2 + 1) - 1))
        / ((q ^ N) ^ 6 * (q * clearD q (q ^ N) (m + 2))) := by
    simp only [feCoeff, Ring.inverse_eq_inv', ← div_eq_mul_inv]
    rw [← hB2elim]
    ring
  have ha1 : feCoeff 1 q (q ^ N)
        * ((q ^ N - 1) * risingA q (q ^ N) m * (q ^ N - q ^ (m + 1))
            * risingB q (q * q ^ N) (m + 2) / clearD q (q ^ N) (m + 2))
      = -((q ^ N * q - 1) * (q ^ N * q + 1)
          * ((q ^ N) ^ 4 * q ^ 4 - (q ^ N) ^ 3 * q ^ 3 - (q ^ N) ^ 2 * q ^ 3
              - (q ^ N) ^ 2 * q - q ^ N * q + 1)
          * (q ^ N - 1) * risingA q (q ^ N) m * (q ^ N - q ^ (m + 1))
          * (risingB q (q ^ N) (m + 2) * (q ^ N * q ^ (m + 2 + 1) - 1)))
        / ((q ^ N) ^ 8 * q ^ 2 * clearD q (q ^ N) (m + 2)) := by
    simp only [feCoeff, Ring.inverse_eq_inv', ← div_eq_mul_inv]
    rw [← hc1]
    ring
  rw [ha2, ha1]
  simp only [feCoeff, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have e1 : (q : FEFrac) ^ (m + 2) = q ^ (m + 1) * q := by ring
  have e2 : (q : FEFrac) ^ (m + 3) = q ^ (m + 1) * q ^ 2 := by ring
  rw [e1, e2]
  have f1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have f2 : q ^ N * q⁻¹ ^ N = 1 := by rw [← mul_pow, f1, one_pow]
  have fP : q ^ (m + 1) * q⁻¹ ^ (m + 1) = 1 := by rw [← mul_pow, f1, one_pow]
  have fC : clearD q (q ^ N) (m + 2) * (clearD q (q ^ N) (m + 2))⁻¹ = 1 := mul_inv_cancel₀ hD
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  generalize (clearD q (q ^ N) (m + 2))⁻¹ = iC at fC ⊢
  generalize clearD q (q ^ N) (m + 2) = C at fC ⊢
  generalize risingA q (q ^ N) m = RA
  generalize risingB q (q ^ N) (m + 2) = RB
  generalize q⁻¹ ^ (m + 1) = iP at fP ⊢
  generalize q ^ (m + 1) = P at fP ⊢
  generalize q⁻¹ ^ N = y at f2 ⊢
  generalize q ^ N = x at f2 ⊢
  generalize q⁻¹ = u at f1 ⊢
  linear_combination (-P^2*RA*RB*iC*q^8*u^2*x^8*y^8 + P^2*RA*RB*iC*q^8*u^2*x^7*y^8 + P^2*RA*RB*iC*q^7*u^2*x^7*y^8 - P^2*RA*RB*iC*q^7*u^2*x^5*y^8 + P^2*RA*RB*iC*q^6*u^2*x^6*y^8 - P^2*RA*RB*iC*q^6*u^2*x^5*y^8 - P^2*RA*RB*iC*q^6*u*x^5*y^6 + P^2*RA*RB*iC*q^6*u*x^4*y^6 + P^2*RA*RB*iC*q^5*u^2*x^6*y^8 - P^2*RA*RB*iC*q^5*u^2*x^5*y^8 - P^2*RA*RB*iC*q^5*u^2*x^4*y^8 + P^2*RA*RB*iC*q^5*u^2*x^3*y^8 + P^2*RA*RB*iC*q^5*u*x^3*y^6 - P^2*RA*RB*iC*q^5*u*x^2*y^6 - P^2*RA*RB*iC*q^4*u^2*x^4*y^8 + P^2*RA*RB*iC*q^4*u^2*x^3*y^8 - P^2*RA*RB*iC*q^4*x^3*y^6 + P^2*RA*RB*iC*q^4*x^2*y^6 - P^2*RA*RB*iC*q^3*u^2*x^4*y^8 + P^2*RA*RB*iC*q^3*u^2*x^2*y^8 + P^2*RA*RB*iC*q^2*u^2*x^2*y^8 - P^2*RA*RB*iC*q^2*u^2*x*y^8 + P^2*RA*RB*iC*q*x*y^6 - P^2*RA*RB*iC*q*y^6 + P*RA*RB*iC*q^8*u^2*x^9*y^8 - P*RA*RB*iC*q^8*u^2*x^8*y^8 - P*RA*RB*iC*q^7*u^2*x^8*y^8 + P*RA*RB*iC*q^7*u^2*x^7*y^7 + P*RA*RB*iC*q^7*u^2*x^6*y^8 - P*RA*RB*iC*q^7*u^2*x^6*y^7 - P*RA*RB*iC*q^6*u^2*x^5*y^7 + P*RA*RB*iC*q^6*u^2*x^4*y^7 - P*RA*RB*iC*q^5*u^2*x^7*y^8 + P*RA*RB*iC*q^5*u^2*x^5*y^8 - P*RA*RB*iC*q^5*u^2*x^5*y^7 + P*RA*RB*iC*q^5*u^2*x^4*y^7 - P*RA*RB*iC*q^4*u^2*x^5*y^7 + P*RA*RB*iC*q^4*u^2*x^4*y^7 + P*RA*RB*iC*q^4*u^2*x^3*y^7 - P*RA*RB*iC*q^4*u^2*x^2*y^7 + P*RA*RB*iC*q^4*u*x^4*y^6 - P*RA*RB*iC*q^4*u*x^3*y^6 + P*RA*RB*iC*q^4*x^4*y^6 - P*RA*RB*iC*q^4*x^3*y^6 + P*RA*RB*iC*q^3*u^2*x^4*y^8 + P*RA*RB*iC*q^3*u^2*x^3*y^7 - P*RA*RB*iC*q^3*u^2*x^2*y^8 - P*RA*RB*iC*q^3*u^2*x^2*y^7 + P*RA*RB*iC*q^3*u*x^4*y^6 - P*RA*RB*iC*q^3*u*x^3*y^6 - P*RA*RB*iC*q^3*u*x^2*y^6 + P*RA*RB*iC*q^3*u*x*y^6 + P*RA*RB*iC*q^3*x^4*y^6 - P*RA*RB*iC*q^3*x^3*y^6 + P*RA*RB*iC*q^2*u^2*x^3*y^7 - P*RA*RB*iC*q^2*u^2*x^2*y^7 - P*RA*RB*iC*q^2*u*x^2*y^6 + P*RA*RB*iC*q^2*u*x*y^6 + P*RA*RB*iC*q*u^2*x^3*y^8 - P*RA*RB*iC*q*u^2*x*y^8 - P*RA*RB*iC*q*u^2*x*y^7 + P*RA*RB*iC*q*u^2*y^7 - P*RA*RB*iC*q*x^2*y^6 + P*RA*RB*iC*q*x*y^6 - P*RA*RB*iC*u^2*x*y^8 + P*RA*RB*iC*u^2*y^8 - P*RA*RB*iC*x^2*y^6 + P*RA*RB*iC*x*y^6 - RA*RB*iC*q^6*u^2*x^8*y^8 + RA*RB*iC*q^6*u^2*x^7*y^8 + RA*RB*iC*q^5*u^2*x^7*y^8 - RA*RB*iC*q^5*u^2*x^5*y^8 + RA*RB*iC*q^4*u^2*x^6*y^8 - RA*RB*iC*q^4*u^2*x^5*y^8 + RA*RB*iC*q^3*u^2*x^6*y^8 - RA*RB*iC*q^3*u^2*x^5*y^8 - RA*RB*iC*q^3*u^2*x^4*y^8 + RA*RB*iC*q^3*u^2*x^3*y^8 - RA*RB*iC*q^3*x^5*y^6 + RA*RB*iC*q^3*x^4*y^6 - RA*RB*iC*q^2*u^2*x^4*y^8 + RA*RB*iC*q^2*u^2*x^3*y^8 - RA*RB*iC*q*u^2*x^4*y^8 + RA*RB*iC*q*u^2*x^2*y^8 - RA*RB*iC*q*u*x^3*y^6 + RA*RB*iC*q*u*x^2*y^6 + RA*RB*iC*u^2*x^2*y^8 - RA*RB*iC*u^2*x*y^8 + RA*RB*iC*u*x*y^6 - RA*RB*iC*u*y^6 + RA*RB*iC*x^3*y^6 - RA*RB*iC*x^2*y^6) * fP + (-P^3*RA*RB*iC*iP*q^6*u*x^6*y^7 + P^3*RA*RB*iC*iP*q^6*u*x^5*y^7 - P^3*RA*RB*iC*iP*q^6*u*x^5*y^6 + P^3*RA*RB*iC*iP*q^6*u*x^4*y^6 + P^3*RA*RB*iC*iP*q^5*u*x^4*y^7 - P^3*RA*RB*iC*iP*q^5*u*x^3*y^7 + P^3*RA*RB*iC*iP*q^5*u*x^3*y^6 - P^3*RA*RB*iC*iP*q^5*u*x^2*y^6 - P^3*RA*RB*iC*iP*q^4*x^4*y^7 + P^3*RA*RB*iC*iP*q^4*x^3*y^7 - P^3*RA*RB*iC*iP*q^4*x^3*y^6 + P^3*RA*RB*iC*iP*q^4*x^2*y^6 + P^3*RA*RB*iC*iP*q*x^2*y^7 - P^3*RA*RB*iC*iP*q*x*y^7 + P^3*RA*RB*iC*iP*q*x*y^6 - P^3*RA*RB*iC*iP*q*y^6 + P^2*RA*RB*iC*iP*q^7*u^2*x^7*y^7 - P^2*RA*RB*iC*iP*q^7*u^2*x^6*y^7 - P^2*RA*RB*iC*iP*q^6*u^2*x^5*y^7 + P^2*RA*RB*iC*iP*q^6*u^2*x^4*y^7 - P^2*RA*RB*iC*iP*q^5*u^2*x^5*y^7 + P^2*RA*RB*iC*iP*q^5*u^2*x^4*y^7 - P^2*RA*RB*iC*iP*q^4*u^2*x^5*y^7 + P^2*RA*RB*iC*iP*q^4*u^2*x^4*y^7 + P^2*RA*RB*iC*iP*q^4*u^2*x^3*y^7 - P^2*RA*RB*iC*iP*q^4*u^2*x^2*y^7 + P^2*RA*RB*iC*iP*q^4*u*x^5*y^7 - P^2*RA*RB*iC*iP*q^4*u*x^4*y^7 + P^2*RA*RB*iC*iP*q^4*u*x^4*y^6 - P^2*RA*RB*iC*iP*q^4*u*x^3*y^6 + P^2*RA*RB*iC*iP*q^4*x^5*y^7 - P^2*RA*RB*iC*iP*q^4*x^4*y^7 + P^2*RA*RB*iC*iP*q^4*x^4*y^6 - P^2*RA*RB*iC*iP*q^4*x^3*y^6 + P^2*RA*RB*iC*iP*q^3*u^2*x^3*y^7 - P^2*RA*RB*iC*iP*q^3*u^2*x^2*y^7 + P^2*RA*RB*iC*iP*q^3*u*x^5*y^7 - P^2*RA*RB*iC*iP*q^3*u*x^4*y^7 + P^2*RA*RB*iC*iP*q^3*u*x^4*y^6 - P^2*RA*RB*iC*iP*q^3*u*x^3*y^7 - P^2*RA*RB*iC*iP*q^3*u*x^3*y^6 + P^2*RA*RB*iC*iP*q^3*u*x^2*y^7 - P^2*RA*RB*iC*iP*q^3*u*x^2*y^6 + P^2*RA*RB*iC*iP*q^3*u*x*y^6 + P^2*RA*RB*iC*iP*q^3*x^5*y^7 - P^2*RA*RB*iC*iP*q^3*x^4*y^7 + P^2*RA*RB*iC*iP*q^3*x^4*y^6 - P^2*RA*RB*iC*iP*q^3*x^3*y^6 + P^2*RA*RB*iC*iP*q^2*u^2*x^3*y^7 - P^2*RA*RB*iC*iP*q^2*u^2*x^2*y^7 - P^2*RA*RB*iC*iP*q^2*u*x^3*y^7 + P^2*RA*RB*iC*iP*q^2*u*x^2*y^7 - P^2*RA*RB*iC*iP*q^2*u*x^2*y^6 + P^2*RA*RB*iC*iP*q^2*u*x*y^6 - P^2*RA*RB*iC*iP*q*u^2*x*y^7 + P^2*RA*RB*iC*iP*q*u^2*y^7 - P^2*RA*RB*iC*iP*q*x^3*y^7 + P^2*RA*RB*iC*iP*q*x^2*y^7 - P^2*RA*RB*iC*iP*q*x^2*y^6 + P^2*RA*RB*iC*iP*q*x*y^6 - P^2*RA*RB*iC*iP*x^3*y^7 + P^2*RA*RB*iC*iP*x^2*y^7 - P^2*RA*RB*iC*iP*x^2*y^6 + P^2*RA*RB*iC*iP*x*y^6 - P*RA*RB*iC*iP*q^3*x^6*y^7 + P*RA*RB*iC*iP*q^3*x^5*y^7 - P*RA*RB*iC*iP*q^3*x^5*y^6 + P*RA*RB*iC*iP*q^3*x^4*y^6 - P*RA*RB*iC*iP*q*u*x^4*y^7 + P*RA*RB*iC*iP*q*u*x^3*y^7 - P*RA*RB*iC*iP*q*u*x^3*y^6 + P*RA*RB*iC*iP*q*u*x^2*y^6 + P*RA*RB*iC*iP*u*x^2*y^7 - P*RA*RB*iC*iP*u*x*y^7 + P*RA*RB*iC*iP*u*x*y^6 - P*RA*RB*iC*iP*u*y^6 + P*RA*RB*iC*iP*x^4*y^7 - P*RA*RB*iC*iP*x^3*y^7 + P*RA*RB*iC*iP*x^3*y^6 - P*RA*RB*iC*iP*x^2*y^6) * f2 + (-P^3*RA*RB*iC*iP*q^9*u^3*x^8*y^8 + P^3*RA*RB*iC*iP*q^9*u^3*x^7*y^8 + P^3*RA*RB*iC*iP*q^8*u^3*x^6*y^8 - P^3*RA*RB*iC*iP*q^8*u^3*x^5*y^8 - P^3*RA*RB*iC*iP*q^8*u^2*x^8*y^8 + P^3*RA*RB*iC*iP*q^8*u^2*x^7*y^8 + P^3*RA*RB*iC*iP*q^7*u^3*x^6*y^8 - P^3*RA*RB*iC*iP*q^7*u^3*x^5*y^8 + P^3*RA*RB*iC*iP*q^7*u^2*x^6*y^8 - P^3*RA*RB*iC*iP*q^7*u^2*x^5*y^8 + P^3*RA*RB*iC*iP*q^6*u^3*x^6*y^8 - P^3*RA*RB*iC*iP*q^6*u^3*x^5*y^8 - P^3*RA*RB*iC*iP*q^6*u^3*x^4*y^8 + P^3*RA*RB*iC*iP*q^6*u^3*x^3*y^8 + P^3*RA*RB*iC*iP*q^6*u^2*x^6*y^8 - P^3*RA*RB*iC*iP*q^6*u^2*x^5*y^8 - P^3*RA*RB*iC*iP*q^6*u*x^7*y^8 + P^3*RA*RB*iC*iP*q^6*u*x^6*y^8 - P^3*RA*RB*iC*iP*q^5*u^3*x^4*y^8 + P^3*RA*RB*iC*iP*q^5*u^3*x^3*y^8 + P^3*RA*RB*iC*iP*q^5*u^2*x^6*y^8 - P^3*RA*RB*iC*iP*q^5*u^2*x^5*y^8 - P^3*RA*RB*iC*iP*q^5*u^2*x^4*y^8 + P^3*RA*RB*iC*iP*q^5*u^2*x^3*y^8 - P^3*RA*RB*iC*iP*q^4*u^3*x^4*y^8 + P^3*RA*RB*iC*iP*q^4*u^3*x^3*y^8 - P^3*RA*RB*iC*iP*q^4*u^2*x^4*y^8 + P^3*RA*RB*iC*iP*q^4*u^2*x^3*y^8 - P^3*RA*RB*iC*iP*q^4*x^5*y^8 + P^3*RA*RB*iC*iP*q^4*x^4*y^8 + P^3*RA*RB*iC*iP*q^3*u^3*x^2*y^8 - P^3*RA*RB*iC*iP*q^3*u^3*x*y^8 - P^3*RA*RB*iC*iP*q^3*u^2*x^4*y^8 + P^3*RA*RB*iC*iP*q^3*u^2*x^3*y^8 + P^3*RA*RB*iC*iP*q^2*u^2*x^2*y^8 - P^3*RA*RB*iC*iP*q^2*u^2*x*y^8 + P^3*RA*RB*iC*iP*q^2*u*x^3*y^8 - P^3*RA*RB*iC*iP*q^2*u*x^2*y^8 + P^3*RA*RB*iC*iP*q*x^3*y^8 - P^3*RA*RB*iC*iP*q*x^2*y^8 + P^2*RA*RB*iC*iP*q^9*u^3*x^9*y^8 - P^2*RA*RB*iC*iP*q^9*u^3*x^8*y^8 - P^2*RA*RB*iC*iP*q^8*u^3*x^7*y^8 + P^2*RA*RB*iC*iP*q^8*u^3*x^6*y^8 + P^2*RA*RB*iC*iP*q^8*u^2*x^9*y^8 - P^2*RA*RB*iC*iP*q^8*u^2*x^8*y^8 - P^2*RA*RB*iC*iP*q^7*u^2*x^7*y^8 + P^2*RA*RB*iC*iP*q^7*u^2*x^6*y^8 - P^2*RA*RB*iC*iP*q^6*u^3*x^7*y^8 + P^2*RA*RB*iC*iP*q^6*u^3*x^6*y^8 - P^2*RA*RB*iC*iP*q^5*u^2*x^7*y^8 + P^2*RA*RB*iC*iP*q^5*u^2*x^6*y^8 + P^2*RA*RB*iC*iP*q^5*u*x^6*y^8 - P^2*RA*RB*iC*iP*q^5*u*x^5*y^8 + P^2*RA*RB*iC*iP*q^4*u^3*x^3*y^8 - P^2*RA*RB*iC*iP*q^4*u^3*x^2*y^8 + 2*P^2*RA*RB*iC*iP*q^4*u*x^6*y^8 - 2*P^2*RA*RB*iC*iP*q^4*u*x^5*y^8 + P^2*RA*RB*iC*iP*q^4*x^6*y^8 - P^2*RA*RB*iC*iP*q^4*x^5*y^8 + P^2*RA*RB*iC*iP*q^3*u^2*x^3*y^8 - P^2*RA*RB*iC*iP*q^3*u^2*x^2*y^8 + P^2*RA*RB*iC*iP*q^3*u*x^6*y^8 - P^2*RA*RB*iC*iP*q^3*u*x^5*y^8 - P^2*RA*RB*iC*iP*q^3*u*x^4*y^8 + P^2*RA*RB*iC*iP*q^3*u*x^3*y^8 + P^2*RA*RB*iC*iP*q^3*x^6*y^8 - P^2*RA*RB*iC*iP*q^3*x^5*y^8 + P^2*RA*RB*iC*iP*q^2*u^3*x^3*y^8 - P^2*RA*RB*iC*iP*q^2*u^3*x^2*y^8 - 2*P^2*RA*RB*iC*iP*q^2*u*x^4*y^8 + 2*P^2*RA*RB*iC*iP*q^2*u*x^3*y^8 - P^2*RA*RB*iC*iP*q*u^3*x*y^8 + P^2*RA*RB*iC*iP*q*u^3*y^8 + P^2*RA*RB*iC*iP*q*u^2*x^3*y^8 - P^2*RA*RB*iC*iP*q*u^2*x^2*y^8 - P^2*RA*RB*iC*iP*q*u*x^4*y^8 + P^2*RA*RB*iC*iP*q*u*x^3*y^8 - P^2*RA*RB*iC*iP*q*x^4*y^8 + P^2*RA*RB*iC*iP*q*x^3*y^8 - P^2*RA*RB*iC*iP*u^2*x*y^8 + P^2*RA*RB*iC*iP*u^2*y^8 - P^2*RA*RB*iC*iP*x^4*y^8 + P^2*RA*RB*iC*iP*x^3*y^8 - P*RA*RB*iC*iP*q^7*u^3*x^8*y^8 + P*RA*RB*iC*iP*q^7*u^3*x^7*y^8 + P*RA*RB*iC*iP*q^6*u^3*x^6*y^8 - P*RA*RB*iC*iP*q^6*u^3*x^5*y^8 - P*RA*RB*iC*iP*q^6*u^2*x^8*y^8 + P*RA*RB*iC*iP*q^6*u^2*x^7*y^8 + P*RA*RB*iC*iP*q^5*u^3*x^6*y^8 - P*RA*RB*iC*iP*q^5*u^3*x^5*y^8 + P*RA*RB*iC*iP*q^5*u^2*x^6*y^8 - P*RA*RB*iC*iP*q^5*u^2*x^5*y^8 + P*RA*RB*iC*iP*q^4*u^3*x^6*y^8 - P*RA*RB*iC*iP*q^4*u^3*x^5*y^8 - P*RA*RB*iC*iP*q^4*u^3*x^4*y^8 + P*RA*RB*iC*iP*q^4*u^3*x^3*y^8 + P*RA*RB*iC*iP*q^4*u^2*x^6*y^8 - P*RA*RB*iC*iP*q^4*u^2*x^5*y^8 - P*RA*RB*iC*iP*q^4*u*x^7*y^8 + P*RA*RB*iC*iP*q^4*u*x^6*y^8 - P*RA*RB*iC*iP*q^3*u^3*x^4*y^8 + P*RA*RB*iC*iP*q^3*u^3*x^3*y^8 + P*RA*RB*iC*iP*q^3*u^2*x^6*y^8 - P*RA*RB*iC*iP*q^3*u^2*x^5*y^8 - P*RA*RB*iC*iP*q^3*u^2*x^4*y^8 + P*RA*RB*iC*iP*q^3*u^2*x^3*y^8 - P*RA*RB*iC*iP*q^3*x^7*y^8 + P*RA*RB*iC*iP*q^3*x^6*y^8 - P*RA*RB*iC*iP*q^2*u^3*x^4*y^8 + P*RA*RB*iC*iP*q^2*u^3*x^3*y^8 - P*RA*RB*iC*iP*q^2*u^2*x^4*y^8 + P*RA*RB*iC*iP*q^2*u^2*x^3*y^8 + P*RA*RB*iC*iP*q*u^3*x^2*y^8 - P*RA*RB*iC*iP*q*u^3*x*y^8 - P*RA*RB*iC*iP*q*u^2*x^4*y^8 + P*RA*RB*iC*iP*q*u^2*x^3*y^8 + P*RA*RB*iC*iP*u^2*x^2*y^8 - P*RA*RB*iC*iP*u^2*x*y^8 + P*RA*RB*iC*iP*u*x^3*y^8 - P*RA*RB*iC*iP*u*x^2*y^8 + P*RA*RB*iC*iP*x^5*y^8 - P*RA*RB*iC*iP*x^4*y^8) * f1

end LocalSteps

/-! ## The summed telescope -/

section Summed
set_option maxHeartbeats 800000

/-- **General-`N` annihilation, proved for every `q ≠ 0`** (roots of unity
    included): the explicit operator annihilates the colored Jones tower
    of the figure-eight.  `N = 0` is a direct computation; `N ≥ 1` is the
    division-free certificate telescope. -/
theorem figureEightOperator_annihilates_field {q : FEFrac} (hq : q ≠ 0) :
    Annihilates (figureEightOperator (K := FEFrac)) q (coloredJones41 q) := by
  intro N
  show ∑ j ∈ Finset.range (2 + 1),
      feCoeff j q (q ^ N) * coloredJones41 q (N + j) = feRhs q (q ^ N)
  match N with
  | 0 =>
      have h2 : q ^ 2 ≠ 0 := pow_ne_zero _ hq
      have h3 : q ^ 3 ≠ 0 := pow_ne_zero _ hq
      have hJ0 : coloredJones41 q 0 = 0 := by simp [coloredJones41]
      have hJ1 : coloredJones41 q 1 = 1 := by
        simp [coloredJones41, habiroTerm]
      rw [Finset.sum_range_succ, Finset.sum_range_succ,
        Finset.sum_range_one]
      show feCoeff 0 q (q ^ 0) * coloredJones41 q (0 + 0)
          + feCoeff 1 q (q ^ 0) * coloredJones41 q (0 + 1)
          + feCoeff 2 q (q ^ 0) * coloredJones41 q (0 + 2)
        = feRhs q (q ^ 0)
      rw [show (0 + 0 : ℕ) = 0 from rfl, show (0 + 1 : ℕ) = 1 from rfl,
        show (0 + 2 : ℕ) = 2 from rfl, hJ0, hJ1, coloredJones41_two hq.isUnit,
        pow_zero]
      simp only [feCoeff, feRhs, Ring.inverse_eq_inv', ← div_eq_mul_inv]
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · linear_combination (-(q - 1)^2*(q + 1)*(q^3*q⁻¹ - 2*q^2*q⁻¹ + q^2 - q - 2*q⁻¹
          + 1)) * (mul_inv_cancel₀ (ne_zero_pow (by norm_num) h3))
  | (M + 1) =>
      have hN : 1 ≤ M + 1 := by omega
      have hx : (q : FEFrac) ^ (M + 1) ≠ 0 := pow_ne_zero _ hq
      have hJ0 : coloredJones41 q (M + 1)
          = ∑ k ∈ Finset.range (M + 1 + 2),
              newtonLadder (lam q) (lam q (M + 1)) k :=
        coloredJones41_sum_stable hq.isUnit hN (by omega)
      have hJ1 : coloredJones41 q (M + 1 + 1)
          = ∑ k ∈ Finset.range (M + 1 + 2),
              newtonLadder (lam q) (lam q (M + 1 + 1)) k :=
        coloredJones41_sum_stable hq.isUnit (by omega) (by omega)
      have hJ2 : coloredJones41 q (M + 1 + 2)
          = ∑ k ∈ Finset.range (M + 1 + 2),
              newtonLadder (lam q) (lam q (M + 1 + 2)) k :=
        coloredJones41_eq_newton_sum hq.isUnit (M + 1 + 2)
      rw [Finset.sum_range_succ, Finset.sum_range_succ,
        Finset.sum_range_one]
      show feCoeff 0 q (q ^ (M + 1)) * coloredJones41 q (M + 1 + 0)
          + feCoeff 1 q (q ^ (M + 1)) * coloredJones41 q (M + 1 + 1)
          + feCoeff 2 q (q ^ (M + 1)) * coloredJones41 q (M + 1 + 2)
        = feRhs q (q ^ (M + 1))
      rw [show (M + 1 + 0 : ℕ) = M + 1 from rfl, hJ0, hJ1, hJ2,
        Finset.mul_sum, Finset.mul_sum, Finset.mul_sum,
        ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      have hstep : ∀ k ∈ Finset.range (M + 1 + 2),
          feCoeff 0 q (q ^ (M + 1))
              * newtonLadder (lam q) (lam q (M + 1)) k
            + feCoeff 1 q (q ^ (M + 1))
              * newtonLadder (lam q) (lam q (M + 1 + 1)) k
            + feCoeff 2 q (q ^ (M + 1))
              * newtonLadder (lam q) (lam q (M + 1 + 2)) k
          = certW q (q ^ (M + 1)) (k + 1) - certW q (q ^ (M + 1)) k := by
        intro k _
        match k with
        | 0 =>
            simp only [newtonLadder_zero, mul_one]
            rw [show (0 + 1 : ℕ) = 1 from rfl]
            linear_combination certW_local_step_zero (q := q)
              (x := q ^ (M + 1)) hq hx
        | 1 =>
            have hL : ∀ M' : ℕ, newtonLadder (lam q) (lam q M') 1
                = lam q M' - lam q 1 := by
              intro M'
              show ∏ j ∈ Finset.range 1, (lam q M' - lam q (j + 1))
                  = lam q M' - lam q 1
              rw [Finset.prod_range_one]
            rw [hL (M + 1), hL (M + 1 + 1), hL (M + 1 + 2),
              show (1 + 1 : ℕ) = 2 from rfl]
            linear_combination certW_local_step_one hq (M + 1)
        | (m + 2) =>
            rw [show m + 2 + 1 = m + 3 from rfl]
            linear_combination certW_local_step hq (M + 1) m
      rw [Finset.sum_congr rfl hstep,
        Finset.sum_range_sub (f := fun k => certW q (q ^ (M + 1)) k)]
      show certW q (q ^ (M + 1)) (M + 1 + 2) - certW q (q ^ (M + 1)) 0
          = feRhs q (q ^ (M + 1))
      rw [certW_top_eq_zero q hN]
      show 0 - -feRhs q (q ^ (M + 1)) = feRhs q (q ^ (M + 1))
      ring

end Summed

/-! ## From the field to every commutative ring -/

section Ring

open LaurentPolynomial LaurentAtUnit

variable {A B : Type*} [CommRing A] [CommRing B]

/-- The operator's coefficients commute with ring homomorphisms on units. -/
theorem map_feCoeff (f : A →+* B) {q m : A} (hq : IsUnit q) (hm : IsUnit m) (j : ℕ) :
    f (feCoeff j q m) = feCoeff j (f q) (f m) := by
  match j with
  | 0 => simp only [feCoeff, map_mul, map_sub, map_pow, map_one, map_ringInverse_of_isUnit f (hm.pow 6)]
  | 1 =>
      simp only [feCoeff, map_mul, map_neg, map_sub, map_add, map_pow, map_one,
        map_ringInverse_of_isUnit f ((hm.pow 8).mul (hq.pow 2))]
  | 2 => simp only [feCoeff, map_mul, map_sub, map_pow, map_one, map_ringInverse_of_isUnit f (hm.pow 6)]
  | _ + 3 => simp only [feCoeff, map_zero]

theorem map_feRhs (f : A →+* B) {q m : A} (hq : IsUnit q) (hm : IsUnit m) :
    f (feRhs q m) = feRhs (f q) (f m) := by
  simp only [feRhs, map_mul, map_sub, map_add, map_pow, map_one,
    map_ringInverse_of_isUnit f ((hm.pow 7).mul hq)]

theorem map_figureEight_sum (f : A →+* B) {q : A} (hq : IsUnit q) (N : ℕ) :
    f (∑ j ∈ range (2 + 1), feCoeff j q (q ^ N) * coloredJones41 q (N + j))
      = ∑ j ∈ range (2 + 1), feCoeff j (f q) (f q ^ N) * coloredJones41 (f q) (N + j) := by
  simp only [map_sum, map_mul, map_feCoeff f hq (hq.pow N), map_coloredJones41 f hq, map_pow]

/-- **The explicit operator annihilates the figure-eight colored Jones tower at every unit `q`
of every commutative ring**, roots of unity included. -/
theorem figureEightOperator_annihilates {q : A} (hq : IsUnit q) :
    Annihilates (figureEightOperator (K := A)) q (coloredJones41 q) := by
  obtain ⟨u, rfl⟩ := hq
  intro N
  show ∑ j ∈ range (2 + 1), feCoeff j (u : A) ((u : A) ^ N) * coloredJones41 (u : A) (N + j)
    = feRhs (u : A) ((u : A) ^ N)
  have key := atUnit_eq_of_field
    (x := ∑ j ∈ range (2 + 1),
      feCoeff j (T 1 : ℤ[T;T⁻¹]) (T 1 ^ N) * coloredJones41 (T 1) (N + j))
    (y := feRhs (T 1) (T 1 ^ N))
    (by
      rw [map_figureEight_sum _ isUnit_T_one, map_feRhs _ isUnit_T_one (isUnit_T_one.pow N),
        map_pow]
      exact figureEightOperator_annihilates_field genericQ_ne_zero N) u
  rwa [map_figureEight_sum _ isUnit_T_one, map_feRhs _ isUnit_T_one (isUnit_T_one.pow N),
    map_pow, atUnit_T] at key

/-- The base colour `N = 1`. -/
theorem figureEightOperator_annihilates_one {q : A} (hq : IsUnit q) :
    ∑ j ∈ range (2 + 1),
        (figureEightOperator (K := A)).coeff j q (q ^ 1) * coloredJones41 q (1 + j)
      = (figureEightOperator (K := A)).rhs q (q ^ 1) :=
  figureEightOperator_annihilates hq 1

end Ring

/-! ## The sorry-free instance -/

/-- A positive integer is a unit in a `ℚ`-algebra. -/
theorem isUnit_ofNat_of_ratAlgebra {A : Type*} [CommRing A] [Algebra ℚ A] (n : ℕ)
    [n.AtLeastTwo] : IsUnit (OfNat.ofNat n : A) := by
  have h : IsUnit (OfNat.ofNat n : ℚ) := (OfNat.ofNat_ne_zero n).isUnit
  simpa only [map_ofNat] using h.map (algebraMap ℚ A)

/-- **Strong AJ for the figure-eight — every field is machine-checked.**
    Supersedes the cited-sorry instance formerly in `AJFigureEight.lean`:
    the general-`N` annihilation is the proved
    `figureEightOperator_annihilates` (division-free certificate
    telescope, valid at every unit `q` including roots of unity). -/
noncomputable instance {A : Type*} [CommRing A] [Algebra ℚ A] [Nontrivial A] : StrongAJFigureEight A where
  op := figureEightOperator
  order_eq := rfl
  nontrivial := fun _ hq => figureEightOperator_nontrivial (isUnit_ofNat_of_ratAlgebra 6) hq
  annihilates := fun _ hq => figureEightOperator_annihilates hq
  unit := feUnit
  unit_nondegenerate := feUnit_nondegenerate (isUnit_ofNat_of_ratAlgebra 2)
    (isUnit_ofNat_of_ratAlgebra 45).ne_zero
  specializes := figureEightOperator_specializes

end QOU.BraidKnot.AJFigureEight
