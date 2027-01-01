import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace
import Mathlib.Tactic.LinearCombination

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Hyperbolic Full-Twist Framing & GPMT `(1^3)` Base Bridge for Convention-D `Q_β` (`qou-pdix` → `qou-cds1`)

This module formalizes the exact algebraic and ordered-field bridge theorems connecting the two
active candidate mechanisms for the Convention-D `Q_β` ladder & base gap (`qou-pdix` → `qou-cds1`,
formulated algebraically over `[Field K]` and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
with zero transcendental imports per `qou-dk7p`):

## Section 1: Lever B — GPMT `(1^3)` Modified-Trace Completion of `tr_M^{z_D}` Where `w_{(1^3)}(z_D) = 0`
* `trM_conventionD_gpmtPos_eq_threeBlock_sum` and `trM_conventionD_gpmtSigned_eq_threeBlock_sum`:
  exact 3-block Wedderburn character expansions of `tr_M^{D,GPMT±}(v) = tr_M^{z_D}(v) ∓ t_D^{(1^3)}(v)`.
* `chi3_nucleonDiffCoord`, `chi111_nucleonDiffCoord`, and
  `chi111_nucleonDiffCoord_eq_q_inv_pow_four_mul_chi3`:
  `χ_{(1^3)}(n - p) = q^{-4} χ_{(3)}(n - p)` on the 11-crossing nucleon difference.
* `chi3_deltaSNF`, `chi21_deltaSNF_eq_zero`, `chi111_deltaSNF`, `chi111_deltaSNF_eq_neg_chi3`,
  and `trM_conventionD_gpmtSigned_deltaSNF_ratio`:
  opposite-sign extremal sector identity on `Δ_S`.

## Section 2: Lever A — 6-Crossing Full-Twist Hyperbolic Kohno–Drinfeld Character `C_KD^{(6)}(q)`
* `kdFullTwistChar_eq_avg_fullTwist`, `kdFullTwistChar_sub_one`, `kdFullTwistChar_sub_singleWrap`.

## Section 3: Ordered-Field Positivity & Elliptic Trace-Discriminant Admissibility
* `one_le_kdFullTwistChar`, `kdSingleWrap_lt_kdFullTwistChar`,
  `subunit_remaining_factor_of_kdFullTwist_boost`, and
  `elliptic_discriminant_nonneg_of_kdFullTwist_boost` (`0 ≤ 1 - F_rem²` and `|2 F_rem| ≤ 2`).

Compute companion: `computations/qbeta/qbeta_pdix_cds1_cosh_gpmt_bridge_probe.py`
Witness: `computations/qbeta/qbeta-pdix-cds1-cosh-gpmt-bridge.witness.json`
-/

namespace QOU.QBeta.CoshHolonomyAndGPMTBaseBridge

open Matrix
open QOU.Machinery.H3
open QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace

/-! ## Section 1: Lever B — GPMT `(1^3)` Modified-Trace Completion of `tr_M^{z_D}` -/

section GPMTConventionDBridge

variable {K : Type*} [CommRing K]

/-- Positive magnitude `|d_D(S^{(1^3)})| = -d_D(S^{(1^3)}) = q^3 / ((q^2 + 1)(q^4 + q^2 + 1))`
of the Geer–Patureau-Mirand–Turaev modified quantum dimension on the Convention-D killed `(1^3)` sector. -/
noncomputable def dMod111Abs (q : K) : K := -dMod111 q

/-- Explicit rational formula for `dMod111Abs q`. -/
theorem dMod111Abs_eq_div (q : K) :
    dMod111Abs q = q ^ 3 * (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1)) := by
  unfold dMod111Abs dMod111
  ring

/-- Positive-weight GPMT-completed Convention-D trace functional. -/
noncomputable def trM_conventionD_gpmtPos (q : K) (v : Fin 6 → K) : K :=
  trM (zD q) (q - Ring.inverse q) v - tMod111 q v

/-- Signed GPMT-completed Convention-D trace functional. -/
noncomputable def trM_conventionD_gpmtSigned (q : K) (v : Fin 6 → K) : K :=
  trM (zD q) (q - Ring.inverse q) v + tMod111 q v

/-- **Three-Block Positive-Weight Wedderburn Decomposition of `tr_M^{D,GPMT+}`.** -/
theorem trM_conventionD_gpmtPos_eq_threeBlock_sum (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq4 : IsUnit (q ^ 4 + q ^ 2 + 1)) (v : Fin 6 → K) :
    trM_conventionD_gpmtPos q v =
      (q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 * chi3 q v +
      q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 * chi21 q v +
      q ^ 3 * (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1)) * chi111 q v := by
  unfold trM_conventionD_gpmtPos tMod111 dMod111
  rw [trM_conventionD_eq_twoRow_sum q hq hq2 hq4 v]
  ring

/-- **Three-Block Signed Wedderburn Decomposition of `tr_M^{D,GPMT-}`.** -/
theorem trM_conventionD_gpmtSigned_eq_threeBlock_sum (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq4 : IsUnit (q ^ 4 + q ^ 2 + 1)) (v : Fin 6 → K) :
    trM_conventionD_gpmtSigned q v =
      (q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 * chi3 q v +
      q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 * chi21 q v -
      q ^ 3 * (Ring.inverse (q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1)) * chi111 q v := by
  unfold trM_conventionD_gpmtSigned tMod111 dMod111
  rw [trM_conventionD_eq_twoRow_sum q hq hq2 hq4 v]
  ring

/-- The 11-crossing production nucleon `(n - p)` normal-form difference vector in `H_3(q)`. -/
noncomputable def nucleonDiffCoord (h a : K) : Fin 6 → K :=
  neutronCoord h a - protonCoord h a

/-- Linearity of `chiNF` on vector differences `u - v`. -/
theorem chiNF_sub (x : K) (u v : Fin 6 → K) :
    chiNF x (u - v) = chiNF x u - chiNF x v := by
  unfold chiNF
  simp [Pi.sub_apply]
  ring

/-- **Symmetric `(3)` Character on the 11-Crossing Nucleon Difference `n - p`.** -/
theorem chi3_nucleonDiffCoord (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    chi3 q (nucleonDiffCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) =
      -(q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * (Ring.inverse 2 ^ 2 * Ring.inverse q) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  unfold nucleonDiffCoord chi3
  rw [chiNF_sub]
  change chi3 q (neutronCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) -
      chi3 q (protonCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) = _
  rw [chi3_neutronCoord q hq h2, chi3_protonCoord q hq h2]
  linear_combination (q ^ 2 + 1) ^ 2 * Ring.inverse 2 ^ 2 * q * hu

/-- **Antisymmetric `(1^3)` Character on the 11-Crossing Nucleon Difference `n - p`.** -/
theorem chi111_nucleonDiffCoord (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    chi111 q (nucleonDiffCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) =
      -(q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * (Ring.inverse 2 ^ 2 * Ring.inverse q ^ 5) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  unfold nucleonDiffCoord chi111
  rw [chiNF_sub]
  change chi111 q (neutronCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) -
      chi111 q (protonCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) = _
  rw [chi111_neutronCoord q hq h2, chi111_protonCoord q hq h2]
  linear_combination (q ^ 2 + 1) ^ 2 * Ring.inverse 2 ^ 2 * Ring.inverse q ^ 3 * (q * Ring.inverse q + 1) * hu

/-- **Same-Sign Extremal Sector Scaling on the 11-Crossing Nucleon Difference `n - p`.** -/
theorem chi111_nucleonDiffCoord_eq_q_inv_pow_four_mul_chi3 (q : K) (hq : IsUnit q)
    (h2 : IsUnit (2 : K)) :
    chi111 q (nucleonDiffCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) =
      Ring.inverse q ^ 4 * chi3 q (nucleonDiffCoord (q - Ring.inverse q) (-(q - Ring.inverse q) * Ring.inverse 2)) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  rw [chi111_nucleonDiffCoord q hq h2, chi3_nucleonDiffCoord q hq h2]
  grind

/-- The single-crossing linear generator element `Δ_S = (h^2/2)·1 - (h/2)(σ_0 + σ_1)` in `H_3(q)`. -/
noncomputable def deltaSNF (h : K) : Fin 6 → K :=
  ![h ^ 2 * Ring.inverse 2, -h * Ring.inverse 2, -h * Ring.inverse 2, 0, 0, 0]

@[simp] theorem deltaSNF_5 (h : K) : deltaSNF h 5 = 0 := rfl

/-- Symmetric `(3)` character of `Δ_S`: `χ_{(3)}(Δ_S) = -(q^4 - 1) / (2 q^2)`. -/
theorem chi3_deltaSNF (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    chi3 q (deltaSNF (q - Ring.inverse q)) = -(q ^ 4 - 1) * (Ring.inverse 2 * Ring.inverse q ^ 2) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  unfold chi3 chiNF
  rw [deltaSNF_5]
  simp only [deltaSNF, cons_val_zero, cons_val_one, cons_val_two, cons_val_three,
    cons_val_four, head_cons, tail_cons]
  grind

/-- Mixed-symmetry `(2,1)` character of `Δ_S` vanishes identically in `H_3(q)`. -/
theorem chi21_deltaSNF_eq_zero (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : K)) :
    chi21 q (deltaSNF (q - Ring.inverse q)) = 0 := by
  have hu := Ring.mul_inverse_cancel q hq
  have hv := Ring.mul_inverse_cancel _ hq2
  have h2u := Ring.mul_inverse_cancel _ h2
  rw [chi21, chiM_eq_closed q hq hq2]
  unfold deltaSNF
  simp only [cons_val_zero, cons_val_one, cons_val_two, cons_val_three,
    cons_val_four, head_cons, tail_cons]
  grind

/-- Antisymmetric `(1^3)` character of `Δ_S`: `χ_{(1^3)}(Δ_S) = +(q^4 - 1) / (2 q^2)`. -/
theorem chi111_deltaSNF (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    chi111 q (deltaSNF (q - Ring.inverse q)) = (q ^ 4 - 1) * (Ring.inverse 2 * Ring.inverse q ^ 2) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  unfold chi111 chiNF
  rw [deltaSNF_5]
  simp only [deltaSNF, cons_val_zero, cons_val_one, cons_val_two, cons_val_three,
    cons_val_four, head_cons, tail_cons]
  grind

/-- **Opposite-Sign Extremal Sector Identity on `Δ_S`:** `χ_{(1^3)}(Δ_S) = -χ_{(3)}(Δ_S)`. -/
theorem chi111_deltaSNF_eq_neg_chi3 (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    chi111 q (deltaSNF (q - Ring.inverse q)) = -chi3 q (deltaSNF (q - Ring.inverse q)) := by
  rw [chi111_deltaSNF q hq h2, chi3_deltaSNF q hq h2]
  ring

/-- Exact multiplicative enhancement factor of the signed GPMT trace `tr_M^{D,GPMT-}` on `Δ_S`. -/
theorem trM_conventionD_gpmtSigned_deltaSNF_ratio (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq4 : IsUnit (q ^ 4 + q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) (h2 : IsUnit (2 : K)) :
    trM_conventionD_gpmtSigned q (deltaSNF (q - Ring.inverse q)) =
      (1 + q ^ 3 * (q ^ 2 + 1) * (Ring.inverse (q ^ 4 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1))) *
        trM (zD q) (q - Ring.inverse q) (deltaSNF (q - Ring.inverse q)) := by
  have hu := Ring.mul_inverse_cancel q hq
  have hv := Ring.mul_inverse_cancel _ hq2
  have hw := Ring.mul_inverse_cancel _ hq4
  have hx := Ring.mul_inverse_cancel _ hq41
  have h2u := Ring.mul_inverse_cancel _ h2
  rw [trM_conventionD_gpmtSigned_eq_threeBlock_sum q hq hq2 hq4,
      trM_conventionD_eq_twoRow_sum q hq hq2 hq4,
      chi21_deltaSNF_eq_zero q hq hq2 h2,
      chi111_deltaSNF_eq_neg_chi3 q hq h2]
  grind

end GPMTConventionDBridge

/-! ## Section 2: Lever A — 6-Crossing Full-Twist Hyperbolic Kohno–Drinfeld Character `C_KD^{(6)}(q)` -/

section FullTwistHyperbolicHolonomyBridge

variable {K : Type*} [CommRing K]

/-- The 6-crossing full-twist Kohno–Drinfeld hyperbolic character `C_KD^{(6)}(q) = (q^6 + q^{-6}) / 2`. -/
noncomputable def kdFullTwistChar (q : K) : K :=
  (q ^ 6 + Ring.inverse q ^ 6) * Ring.inverse 2

/-- **Full-Twist Framing Character Average Identity on `H_3(q)`.** -/
theorem kdFullTwistChar_eq_avg_fullTwist (q : K) (hq : IsUnit q) :
    (chi3 q (fullTwistNF (q - Ring.inverse q)) + chi111 q (fullTwistNF (q - Ring.inverse q))) * Ring.inverse 2 =
      kdFullTwistChar q := by
  unfold chi3 chi111 kdFullTwistChar
  rw [chi3_fullTwist q hq, chi111_fullTwist q hq]

/-- `(q^6 + q^{-6}) / 2 - 1 = (q^6 - 1)^2 / (2 q^6)`. -/
theorem kdFullTwistChar_sub_one (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    kdFullTwistChar q - 1 = (q ^ 6 - 1) ^ 2 * (Ring.inverse 2 * Ring.inverse q ^ 6) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  unfold kdFullTwistChar
  linear_combination h2u + (-Ring.inverse q ^ 5*q ^ 11*Ring.inverse 2 + 2*Ring.inverse q ^ 5*q ^ 5*Ring.inverse 2 - Ring.inverse q ^ 4*q ^ 10*Ring.inverse 2 + 2*Ring.inverse q ^ 4*q ^ 4*Ring.inverse 2 - Ring.inverse q ^ 3*q ^ 9*Ring.inverse 2 + 2*Ring.inverse q ^ 3*q ^ 3*Ring.inverse 2 - Ring.inverse q ^ 2*q ^ 8*Ring.inverse 2 + 2*Ring.inverse q ^ 2*q ^ 2*Ring.inverse 2 - Ring.inverse q*q ^ 7*Ring.inverse 2 + 2*Ring.inverse q*q*Ring.inverse 2 - q ^ 6*Ring.inverse 2 + 2*Ring.inverse 2) * hu

/-- `C_KD^{(6)}(q) - C_KD^{(1)}(q) = (q^5 - 1) (q^7 - 1) / (2 q^6)`. -/
theorem kdFullTwistChar_sub_singleWrap (q : K) (hq : IsUnit q) (h2 : IsUnit (2 : K)) :
    kdFullTwistChar q - (q + Ring.inverse q) * Ring.inverse 2 =
      (q ^ 5 - 1) * (q ^ 7 - 1) * (Ring.inverse 2 * Ring.inverse q ^ 6) := by
  have hu := Ring.mul_inverse_cancel q hq
  have h2u := Ring.mul_inverse_cancel _ h2
  unfold kdFullTwistChar
  linear_combination (-Ring.inverse q ^ 5*q ^ 11*Ring.inverse 2 + Ring.inverse q ^ 5*q ^ 6*Ring.inverse 2 + Ring.inverse q ^ 5*q ^ 4*Ring.inverse 2 - Ring.inverse q ^ 4*q ^ 10*Ring.inverse 2 + Ring.inverse q ^ 4*q ^ 5*Ring.inverse 2 + Ring.inverse q ^ 4*q ^ 3*Ring.inverse 2 - Ring.inverse q ^ 3*q ^ 9*Ring.inverse 2 + Ring.inverse q ^ 3*q ^ 4*Ring.inverse 2 + Ring.inverse q ^ 3*q ^ 2*Ring.inverse 2 - Ring.inverse q ^ 2*q ^ 8*Ring.inverse 2 + Ring.inverse q ^ 2*q ^ 3*Ring.inverse 2 + Ring.inverse q ^ 2*q*Ring.inverse 2 - Ring.inverse q*q ^ 7*Ring.inverse 2 + Ring.inverse q*q ^ 2*Ring.inverse 2 + Ring.inverse q*Ring.inverse 2 - q ^ 6*Ring.inverse 2 + q*Ring.inverse 2) * hu

end FullTwistHyperbolicHolonomyBridge

/-! ## Section 3: Ordered-Field Positivity & Elliptic Trace-Discriminant Restoration -/

section OrderedEllipticReachabilityRestoration

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private lemma ringInverse_pos_of_pos {a : K} (ha : 0 < a) (hau : IsUnit a) :
    0 < Ring.inverse a := by
  by_contra hle
  push Not at hle
  have h1 : a * Ring.inverse a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le hle
  rw [Ring.mul_inverse_cancel a hau] at h1
  linarith

/-- For every `q > 0` with `q` and `2` units in a strict linear ordered commutative ring,
`1 ≤ C_KD^{(6)}(q)`. -/
theorem one_le_kdFullTwistChar {q : K} (hq : 0 < q) (hqU : IsUnit q) (h2 : IsUnit (2 : K)) :
    1 ≤ kdFullTwistChar q := by
  have hsub := kdFullTwistChar_sub_one q hqU h2
  have h2pos : 0 < Ring.inverse (2 : K) := ringInverse_pos_of_pos (by norm_num) h2
  have hqinv : 0 < Ring.inverse q := ringInverse_pos_of_pos hq hqU
  have hpos : 0 ≤ (q ^ 6 - 1) ^ 2 * (Ring.inverse 2 * Ring.inverse q ^ 6) :=
    mul_nonneg (sq_nonneg _) (mul_nonneg h2pos.le (pow_nonneg hqinv.le 6))
  linarith

/-- For every `q > 1` with `q` and `2` units, `(q + q⁻¹) / 2 < C_KD^{(6)}(q)`. -/
theorem kdSingleWrap_lt_kdFullTwistChar {q : K} (hq : 1 < q) (hqU : IsUnit q)
    (h2 : IsUnit (2 : K)) :
    (q + Ring.inverse q) * Ring.inverse 2 < kdFullTwistChar q := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hdiff := kdFullTwistChar_sub_singleWrap q hqU h2
  have hq5 : 1 < q ^ 5 := one_lt_pow₀ hq (by norm_num)
  have hq7 : 1 < q ^ 7 := one_lt_pow₀ hq (by norm_num)
  have hnum : 0 < (q ^ 5 - 1) * (q ^ 7 - 1) :=
    mul_pos (sub_pos.mpr hq5) (sub_pos.mpr hq7)
  have h2pos : 0 < Ring.inverse (2 : K) := ringInverse_pos_of_pos (by norm_num) h2
  have hqinv : 0 < Ring.inverse q := ringInverse_pos_of_pos hq0 hqU
  have hden : 0 < Ring.inverse 2 * Ring.inverse q ^ 6 := mul_pos h2pos (pow_pos hqinv 6)
  have hpos : 0 < kdFullTwistChar q - (q + Ring.inverse q) * Ring.inverse 2 := by
    rw [hdiff]
    exact mul_pos hnum hden
  linarith

/-- **Sub-Unit Remaining Factor Restoration via 6-Crossing Full-Twist Hyperbolic Boost:**
if `0 < qBase`, `0 < qTarget`, `0 < q`, and `qTarget ≤ qBase * kdFullTwistChar q`, then
`F_rem = qTarget * Ring.inverse (qBase * kdFullTwistChar q)` lies in `(0, 1]`. -/
theorem subunit_remaining_factor_of_kdFullTwist_boost {qBase qTarget q : K}
    (hBase : 0 < qBase) (hTarget : 0 < qTarget) (hq : 0 < q) (hqU : IsUnit q) (h2 : IsUnit (2 : K))
    (hDenU : IsUnit (qBase * kdFullTwistChar q))
    (hBoost : qTarget ≤ qBase * kdFullTwistChar q) :
    0 < qTarget * Ring.inverse (qBase * kdFullTwistChar q) ∧
      qTarget * Ring.inverse (qBase * kdFullTwistChar q) ≤ 1 := by
  have hkd : 1 ≤ kdFullTwistChar q := one_le_kdFullTwistChar hq hqU h2
  have hkd_pos : 0 < kdFullTwistChar q := lt_of_lt_of_le zero_lt_one hkd
  have hDen : 0 < qBase * kdFullTwistChar q := mul_pos hBase hkd_pos
  have hInv : 0 < Ring.inverse (qBase * kdFullTwistChar q) := ringInverse_pos_of_pos hDen hDenU
  refine ⟨mul_pos hTarget hInv, ?_⟩
  have hle : qTarget * Ring.inverse (qBase * kdFullTwistChar q) ≤
      (qBase * kdFullTwistChar q) * Ring.inverse (qBase * kdFullTwistChar q) :=
    mul_le_mul_of_nonneg_right hBoost hInv.le
  rwa [Ring.mul_inverse_cancel _ hDenU] at hle

/-- **Algebraic Elliptic Discriminant & Trace-Interval Admissibility After Full-Twist Boost:**
under the hypotheses of `subunit_remaining_factor_of_kdFullTwist_boost`, the remaining factor
`F_rem = qTarget * Ring.inverse (qBase * kdFullTwistChar q)` satisfies the Pell-circle / `SL₂`
elliptic admissibility conditions `0 ≤ 1 - F_rem ^ 2` and `|2 * F_rem| ≤ 2`. -/
theorem elliptic_discriminant_nonneg_of_kdFullTwist_boost {qBase qTarget q : K}
    (hBase : 0 < qBase) (hTarget : 0 < qTarget) (hq : 0 < q) (hqU : IsUnit q) (h2 : IsUnit (2 : K))
    (hDenU : IsUnit (qBase * kdFullTwistChar q))
    (hBoost : qTarget ≤ qBase * kdFullTwistChar q) :
    0 ≤ 1 - (qTarget * Ring.inverse (qBase * kdFullTwistChar q)) ^ 2 ∧
      |2 * (qTarget * Ring.inverse (qBase * kdFullTwistChar q))| ≤ 2 := by
  obtain ⟨hPos, hLeOne⟩ :=
    subunit_remaining_factor_of_kdFullTwist_boost hBase hTarget hq hqU h2 hDenU hBoost
  refine ⟨?_, ?_⟩
  · nlinarith [mul_nonneg hPos.le (sub_nonneg.mpr hLeOne)]
  · rw [abs_of_pos (mul_pos (by norm_num) hPos)]
    linarith

end OrderedEllipticReachabilityRestoration

end QOU.QBeta.CoshHolonomyAndGPMTBaseBridge
