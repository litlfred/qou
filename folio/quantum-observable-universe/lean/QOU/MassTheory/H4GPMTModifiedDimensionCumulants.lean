import Mathlib.Tactic
import QOU.MassTheory.GPMTThreeRowCumulantBridge

/-!
# `H_4(q)` Ocneanu/Wedderburn Weights, Killed 3- and 4-Row GPMT Modified Quantum Dimensions, and Per-Partition `A = 4` Cumulants

This module extends the `H_3(q)` Wedderburn weight and Geer–Patureau-Mirand–Turaev (GPMT)
modified-trace formalization of `QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace` and
`QOU.MassTheory.GPMTThreeRowCumulantBridge` from `A = 3` (`H_3(q)`) to `A = 4` (`H_4(q)`).

## Main Results

1. **Section 1 — The 5 Ocneanu/Wedderburn Weights on `H_4(q)` (`w4`, `w31`, `w22`, `w211`, `w1111`):**
   Defines the five rational Wedderburn weights `w_λ(q, z)` corresponding to the five
   partitions of `4`:
   * `λ = (4)` (Specht dimension `f^{(4)} = 1`, `1` row),
   * `λ = (3,1)` (Specht dimension `f^{(3,1)} = 3`, `2` rows),
   * `λ = (2,2)` (Specht dimension `f^{(2,2)} = 2`, `2` rows),
   * `λ = (2,1,1)` (Specht dimension `f^{(2,1,1)} = 3`, `3` rows),
   * `λ = (1^4)` (Specht dimension `f^{(1^4)} = 1`, `4` rows).
   Establishes all five Markov character equations on the minimal-length
   conjugacy-class representatives of `H_4(q)`:
   * `C_1 = 1` (`tr_M(1) = 1`, `w4_add_three_w31_add_two_w22_add_three_w211_add_w1111`),
   * `C_2 = T_1` (`tr_M(T_1) = z`, `h4_markov_char_T1`),
   * `C_3 = T_1 T_2` (`tr_M(T_1 T_2) = z^2`, `h4_markov_char_T1T2`),
   * `C_4 = T_1 T_3` (`tr_M(T_1 T_3) = z^2`, `h4_markov_char_T1T3`),
   * `C_5 = T_1 T_2 T_3` (`tr_M(T_1 T_2 T_3) = z^3`, `h4_markov_char_T1T2T3`).

2. **Section 2 — Convention-D Specialization (`z_D = q^3 / (q^2 + 1)`) & Two-Row Survival:**
   At the `N = 2` Convention-D Markov parameter `z_D = q^3 / (q^2 + 1)`:
   * Both `≥ 3`-row sectors vanish identically:
     `w211_conventionD : w211 q (zD q) = 0` and `w1111_conventionD : w1111 q (zD q) = 0`.
   * The three `≤ 2`-row sectors evaluate to exact positive rational functions of `q`:
     `w4_conventionD`, `w31_conventionD`, `w22_conventionD`, satisfying the two-row
     normalization `w4 q (zD q) + 3 * w31 q (zD q) + 2 * w22 q (zD q) = 1`
     (`weights_h4_conventionD_twoRow_sum_eq_one`).

3. **Section 3 — First-Order GPMT Modified Quantum Dimensions `d_D(S^{(2,1,1)})` and `d_D(S^{(1^4)})`:**
   Because both `w_{(2,1,1)}(q, z)` and `w_{(1^4)}(q, z)` contain the simple factor
   `((q^2 + 1) z - q^3) = (q^2 + 1)(z - z_D)` coming from the row-3 cell `(3, 1)` of content
   `c = -2`, both have a **simple first-order zero** at `z = z_D` (`w211_factor_zD`,
   `w1111_factor_zD`). Their first-order GPMT modified quantum dimensions
   `d_D(S^λ) = ∂w_λ(q, z)/∂z |_{z = z_D}` (`dMod211`, `dMod1111`) satisfy:
   * `dMod211 q = -q^3 (q^4 + q^2 + 1) / ((q^2 + 1)^3 (q^4 + 1)) = -[3]_q / ([2]_q^2 [4]_q) < 0`
     for all `q > 0` (`dMod211_neg_of_pos`, `dMod211_eq_neg_qInt3_div`),
   * `dMod1111 q = +q^7 / ((q^2 + 1)^3 (q^4 + 1) (q^4 + q^2 + 1)) = +1 / ([2]_q^2 [3]_q [4]_q) > 0`
     for all `q > 0` (`dMod1111_pos_of_pos`, `dMod1111_eq_inv_qInts`).
   Why do `dMod211` and `dMod1111` have opposite signs? Because `z_D = z_2` lies strictly
   between the row-2 root `z_1 = q` and the row-4 root `z_3 = q^5 / (q^4 + q^2 + 1)`:
   `z_3 < z_D < z_1` (`zD_sub_z3_pos_of_pos`), so the extra row-4 factor
   `((q^4 + q^2 + 1) z_D - q^5) = q^3 / (q^2 + 1) > 0` flips the sign of `d_D(S^{(1^4)})`
   from negative to positive.

4. **Section 4 — Per-Partition GPMT-Weighted `≥ 3`-Row Stratum & `A = 4` Cumulants:**
   In the unweighted `≥ 3`-row stratum at `A = 4`, the signed Springer dimensions
   `Δ_{(2,1,1)} = (-1)^3 · 3 = -3` and `Δ_{(1^4)} = (-1)^6 · 1 = +1` have opposite signs
   and partially cancel (`-3 + 1 = -2`). When weighted by their per-partition GPMT modified
   quantum dimensions `dMod211 q < 0` and `dMod1111 q > 0`, the row-depth sign flip
   aligns with the Springer parity sign flip so that **both** terms in
   `sRow3GPMT_H4 q 4 = (-3) * dMod211 q + 1 * dMod1111 q` are strictly positive for all
   `q > 0` (`sRow3GPMT_H4_four_both_terms_pos`). The resulting 4-body Mayer cumulant
   `mu4GPMT_H4 q = sRow3GPMT_H4 q 4 - 4 * mu3GPMT_H4 q` has the exact closed form
   `-q^3 (q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1) / ((q^2 + 1)^3 (q^4 + 1) (q^4 + q^2 + 1))`
   and is strictly negative for all `q > 0` (`mu4GPMT_H4_neg_of_pos`), preserving the
   physical `(μ₂ = 0, μ₃ > 0, μ₄ < 0)` nuclear binding sign window.
-/

namespace QOU.MassTheory
namespace H4GPMTModifiedDimensionCumulants

open QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace (zD dMod111)
open QOU.MassTheory.GPMTThreeRowCumulantBridge

/-! ## Section 1: The 5 Ocneanu/Wedderburn Weights on `H_4(q)` -/

section H4WedderburnWeights

variable {K : Type*} [CommRing K]

/-- Ocneanu/Wedderburn weight `w_{(4)}(q, z)` of the 1D totally symmetric `(4)` sector of `H_4(q)`. -/
noncomputable def w4 (q z : K) : K :=
  (q * z + 1) * (q ^ 3 * z + q * z + 1) * (q ^ 5 * z + q ^ 3 * z + q * z + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- Ocneanu/Wedderburn weight `w_{(3,1)}(q, z)` of the 3D standard `(3,1)` sector of `H_4(q)`. -/
noncomputable def w31 (q z : K) : K :=
  q * (q - z) * (q * z + 1) * (q ^ 3 * z + q * z + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1))

/-- Ocneanu/Wedderburn weight `w_{(2,2)}(q, z)` of the 2D two-row `(2,2)` sector of `H_4(q)`. -/
noncomputable def w22 (q z : K) : K :=
  q ^ 3 * (q - z) * (q * z + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1))

/-- Ocneanu/Wedderburn weight `w_{(2,1,1)}(q, z)` of the 3D three-row `(2,1,1)` sector of `H_4(q)`. -/
noncomputable def w211 (q z : K) : K :=
  q ^ 2 * (z - q) * (q * z + 1) * ((q ^ 2 + 1) * z - q ^ 3) * Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1))

/-- Ocneanu/Wedderburn weight `w_{(1^4)}(q, z)` of the 1D totally antisymmetric `(1^4)` sector of `H_4(q)`. -/
noncomputable def w1111 (q z : K) : K :=
  -q ^ 3 * (z - q) * ((q ^ 2 + 1) * z - q ^ 3) * ((q ^ 4 + q ^ 2 + 1) * z - q ^ 5) * Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- Common denominator `D_4(q) = (q^2 + 1)^2 (q^4 + 1) (q^4 + q^2 + 1)` of the `H_4(q)` Wedderburn weights. -/
noncomputable def h4Denom (q : K) : K :=
  (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)

theorem isUnit_h4Denom (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    IsUnit (h4Denom q) :=
  ((hq2.pow 2).mul hq41).mul hq421

theorem w4_over_h4Denom (q z : K) :
    w4 q z =
      (q * z + 1) * (q ^ 3 * z + q * z + 1) * (q ^ 5 * z + q ^ 3 * z + q * z + 1) * Ring.inverse (h4Denom q) :=
  rfl

theorem w31_over_h4Denom (q z : K) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w31 q z =
      q * (q - z) * (q * z + 1) * (q ^ 3 * z + q * z + 1) * (q ^ 4 + q ^ 2 + 1) * Ring.inverse (h4Denom q) := by
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w31, h4Denom, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind
theorem w22_over_h4Denom (q z : K) (hq41 : IsUnit (q ^ 4 + 1)) :
    w22 q z =
      q ^ 3 * (q - z) * (q * z + 1) * (q ^ 4 + 1) * Ring.inverse (h4Denom q) := by
  have hx := Ring.mul_inverse_cancel _ hq41
  simp only [w22, h4Denom, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind
theorem w211_over_h4Denom (q z : K) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w211 q z =
      q ^ 2 * (z - q) * (q * z + 1) * ((q ^ 2 + 1) * z - q ^ 3) * (q ^ 4 + q ^ 2 + 1) * Ring.inverse (h4Denom q) := by
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w211, h4Denom, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind
theorem w1111_over_h4Denom (q z : K) :
    w1111 q z =
      -q ^ 3 * (z - q) * ((q ^ 2 + 1) * z - q ^ 3) * ((q ^ 4 + q ^ 2 + 1) * z - q ^ 5) * Ring.inverse (h4Denom q) :=
  rfl

/-- **First `H_4(q)` Markov Character Equation (Identity Class `1`, Cycle Type `(1^4)`)**:
The Specht-dimension-weighted sum of the 5 Wedderburn weights on `H_4(q)` equals `tr_M(1) = 1`:
`1 · w_{(4)} + 3 · w_{(3,1)} + 2 · w_{(2,2)} + 3 · w_{(2,1,1)} + 1 · w_{(1^4)} = 1`. -/
theorem w4_add_three_w31_add_two_w22_add_three_w211_add_w1111
    (q z : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w4 q z + 3 * w31 q z + 2 * w22 q z + 3 * w211 q z + w1111 q z = 1 := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, w31, w22, w211, w1111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- **Second `H_4(q)` Markov Character Equation (Single Generator `T_1`, Cycle Type `(2,1,1)`)**:
Weighted by the irreducible characters `χ_λ(T_1)`
(`q`, `2q - q⁻¹`, `q - q⁻¹`, `q - 2q⁻¹`, `-q⁻¹`), the 5 Wedderburn weights sum to `tr_M(T_1) = z`. -/
theorem h4_markov_char_T1
    (q z : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    q * w4 q z + (2 * q - Ring.inverse q) * w31 q z + (q - Ring.inverse q) * w22 q z +
      (q - 2 * Ring.inverse q) * w211 q z + (-Ring.inverse q) * w1111 q z = z := by
  have hu := Ring.mul_inverse_cancel _ hq
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, w31, w22, w211, w1111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z ^ 3 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z - 4*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z ^ 3 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3*z ^ 2 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 2*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 3 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 3 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z + 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3 + 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z + z) * hu + (Ring.inverse (q)*Ring.inverse (q ^ 2 + 1)*q ^ 3*z + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1)*q*z + Ring.inverse (q)*q*z) * hv + (-Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 2 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6 + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z ^ 2 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3*z + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 5*z + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 3*z + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*q*z) * hx + (-Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 3 + 4*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 2 + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6 + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 3 - 4*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z + 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 2 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 3 + 4*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2) * hw

/-- **Third `H_4(q)` Markov Character Equation (Adjacent Product `T_1 T_2`, Cycle Type `(3,1)`)**:
Weighted by the irreducible characters `χ_λ(T_1 T_2)`
(`q^2`, `q^2 - 1`, `-1`, `-1 + q⁻²`, `q⁻²`), the 5 Wedderburn weights sum to `tr_M(T_1 T_2) = z^2`. -/
theorem h4_markov_char_T1T2
    (q z : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    q ^ 2 * w4 q z + (q ^ 2 - 1) * w31 q z + (-1) * w22 q z +
      (-1 + Ring.inverse (q ^ 2)) * w211 q z + Ring.inverse (q ^ 2) * w1111 q z = z ^ 2 := by
  have hu := Ring.mul_inverse_cancel _ hq
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, w31, w22, w211, w1111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 12*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 11*z ^ 2 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z ^ 3 - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z ^ 2 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z - 4*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z ^ 2 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 3 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z ^ 2 - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 9*z ^ 2 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 2 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 3 - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 2 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5 + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 2 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2*z + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z ^ 2 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z + Ring.inverse (q)*q*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 11*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z ^ 3 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z - 4*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z ^ 3 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z ^ 2 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 3 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z + 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4 + 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2*z ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q*z + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3*z + z ^ 2) * hu + (Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1)*q ^ 4*z ^ 2 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1)*q ^ 2*z ^ 2 + Ring.inverse (q) ^ 2*q ^ 2*z ^ 2) * hv + (Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 2 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 6*z ^ 2 + 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 4*z ^ 2 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 2*z ^ 2) * hx + (Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 9*z ^ 3 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z ^ 2 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 3 - 4*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z + 6*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 2 - 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 3 + 4*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 2 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 3) * hw

/-- **Fourth `H_4(q)` Markov Character Equation (Commuting Pair `T_1 T_3`, Cycle Type `(2,2)`)**:
Weighted by the irreducible characters `χ_λ(T_1 T_3)`
(`q^2`, `q^2 - 2`, `q^2 + q⁻²`, `-2 + q⁻²`, `q⁻²`), the 5 Wedderburn weights sum to `tr_M(T_1 T_3) = z^2`. -/
theorem h4_markov_char_T1T3
    (q z : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    q ^ 2 * w4 q z + (q ^ 2 - 2) * w31 q z + (q ^ 2 + Ring.inverse (q ^ 2)) * w22 q z +
      (-2 + Ring.inverse (q ^ 2)) * w211 q z + Ring.inverse (q ^ 2) * w1111 q z = z ^ 2 := by
  have hu := Ring.mul_inverse_cancel _ hq
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, w31, w22, w211, w1111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- **Fifth `H_4(q)` Markov Character Equation (Coxeter Element `T_1 T_2 T_3`, Cycle Type `(4)`)**:
Weighted by the irreducible characters `χ_λ(T_1 T_2 T_3)`
(`q^3`, `-q`, `0`, `q⁻¹`, `-q⁻³`), the 5 Wedderburn weights sum to `tr_M(T_1 T_2 T_3) = z^3`. -/
theorem h4_markov_char_T1T2T3
    (q z : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    q ^ 3 * w4 q z + (-q) * w31 q z + 0 * w22 q z +
      Ring.inverse q * w211 q z + (-Ring.inverse (q ^ 3)) * w1111 q z = z ^ 3 := by
  have hu := Ring.mul_inverse_cancel _ hq
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, w31, w22, w211, w1111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 14*z ^ 3 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 13*z ^ 2 - 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 12*z ^ 3 - 3*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 11*z ^ 2 - 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z ^ 3 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z - 4*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z ^ 2 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z ^ 3 - 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z - 3*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z ^ 2 - 3*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 9*z ^ 2 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z ^ 3 + 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 2 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7 - 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 3 + 4*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z - 2*Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 2 + Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 3 - Ring.inverse (q) ^ 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 2 + Ring.inverse (q) ^ 2*q ^ 2*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 13*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 12*z ^ 2 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 11*z ^ 3 - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z ^ 2 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z - 4*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z ^ 2 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z ^ 3 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 2 - 3*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z ^ 2 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 3 + 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 2 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6 - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 3 + 4*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z - 2*Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 2 + Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 3 - Ring.inverse (q)*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2*z ^ 2 + Ring.inverse (q)*q*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 12*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 11*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10*z ^ 3 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 9*z ^ 2 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8*z - 4*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z ^ 3 - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6*z - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5*z ^ 2 - 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 3 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 3 + 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z - 2*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2*z + z ^ 3) * hu + (Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1)*q ^ 5*z ^ 3 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1)*q ^ 3*z ^ 3 + Ring.inverse (q) ^ 3*q ^ 3*z ^ 3) * hv + (Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 7*z ^ 3 + 2*Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 5*z ^ 3 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*q ^ 3*z ^ 3) * hx + (Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 11*z ^ 3 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 10*z ^ 2 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 9*z ^ 3 + 2*Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8*z ^ 2 - Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 8 + 4*Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 7*z - 2*Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6*z ^ 2 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 6 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 5*z ^ 3 - Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 4*z ^ 2 + Ring.inverse (q) ^ 3*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 3*z ^ 3) * hw

end H4WedderburnWeights

/-! ## Section 2: Convention-D Specialization (`z_D = q^3 / (q^2 + 1)`) & Two-Row Survival -/

section H4ConventionDSpecialization

variable {K : Type*} [CommRing K]

/-- Helper factor `q21 q = q^2 + 1` so `field_simp` treats `q^2 + 1` as an atomic nonzero denominator. -/
noncomputable def q21 (q : K) : K := q ^ 2 + 1

/-- At Convention D (`z_D = q^3 / (q^2 + 1)`), the 3-row `(2,1,1)` Wedderburn weight vanishes
identically: `w_{(2,1,1)}(q, z_D) = 0`. -/
theorem w211_conventionD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) :
    w211 q (zD q) = 0 := by
  have hv := Ring.mul_inverse_cancel _ hq2
  simp only [w211, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- At Convention D (`z_D = q^3 / (q^2 + 1)`), the 4-row `(1^4)` Wedderburn weight vanishes
identically: `w_{(1^4)}(q, z_D) = 0`. -/
theorem w1111_conventionD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) :
    w1111 q (zD q) = 0 := by
  have hv := Ring.mul_inverse_cancel _ hq2
  simp only [w1111, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- At Convention D, the symmetric `(4)` weight evaluates to
`(q^8 + q^6 + q^4 + q^2 + 1) / (q^2 + 1)^4 = [5]_q / [2]_q^4`. -/
theorem w4_conventionD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w4 q (zD q) = (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 4) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 14 - 3*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 12 - 5*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 10 - 6*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8 - 5*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6 - 4*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4 - 2*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 8 + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 6 + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 4 + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 4 - Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 8 - 2*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 6 - 3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 4 - Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1) - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)) * hv + (Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 10 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 8 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 6 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 4 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 5) * hx + (Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 14 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 12 + 3*Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 10 + 4*Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 8 + 4*Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 6 + 3*Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 4 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)*q ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 5*Ring.inverse (q ^ 4 + 1)) * hw

/-- At Convention D, the 2-row `(3,1)` weight evaluates to
`q^2 (q^4 + q^2 + 1) / (q^2 + 1)^4 = [3]_q / [2]_q^4`. -/
theorem w31_conventionD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w31 q (zD q) = q ^ 2 * (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 4) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w31, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*q ^ 12 - Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*q ^ 10 - Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*q ^ 8 - 2*Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*q ^ 6 - Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*q ^ 4 - Ring.inverse (q ^ 2 + 1) ^ 4*Ring.inverse (q ^ 4 + 1)*q ^ 2 + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 6 + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 4 + Ring.inverse (q ^ 2 + 1) ^ 4*q ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 8 - 2*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 6 - Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 2 - Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + 1)*q ^ 2) * hv + (Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 8 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 6 + 2*Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 4 + Ring.inverse (q ^ 2 + 1) ^ 5*q ^ 2) * hx

/-- At Convention D, the 2-row `(2,2)` weight evaluates to
`q^4 / (q^2 + 1)^4 = 1 / [2]_q^4`. -/
theorem w22_conventionD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w22 q (zD q) = q ^ 4 * Ring.inverse ((q ^ 2 + 1) ^ 4) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w22, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- **Two-Row Normalization at Convention D on `H_4(q)`**:
Because both `≥ 3`-row sectors `(2,1,1)` and `(1^4)` vanish at `z = z_D`, the surviving
two-row Wedderburn weights satisfy `w_{(4)}(z_D) + 3 w_{(3,1)}(z_D) + 2 w_{(2,2)}(z_D) = 1`. -/
theorem weights_h4_conventionD_twoRow_sum_eq_one
    (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    w4 q (zD q) + 3 * w31 q (zD q) + 2 * w22 q (zD q) = 1 := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [w4, w31, w22, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

end H4ConventionDSpecialization

/-! ## Section 3: First-Order GPMT Modified Quantum Dimensions `d_D(S^{(2,1,1)})` & `d_D(S^{(1^4)})` -/

section H4GPMTModifiedDimensions

variable {K : Type*} [CommRing K]

/-- **GPMT First-Order Factorization of `w_{(2,1,1)}(q, z)`**:
`w_{(2,1,1)}(q, z)` factors as `(z - z_D)` times the regular factor
`q^2 (z - q) (q z + 1) / ((q^2 + 1)(q^4 + 1))`. -/
theorem w211_factor_zD (q z : K) (hq2 : IsUnit (q ^ 2 + 1)) :
    w211 q z =
      (z - zD q) * (q ^ 2 * (z - q) * (q * z + 1) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  simp only [w211, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- **GPMT First-Order Factorization of `w_{(1^4)}(q, z)`**:
`w_{(1^4)}(q, z)` factors as `(z - z_D)` times the regular factor
`-q^3 (z - q) ((q^4 + q^2 + 1) z - q^5) / ((q^2 + 1)(q^4 + 1)(q^4 + q^2 + 1))`. -/
theorem w1111_factor_zD (q z : K) (hq2 : IsUnit (q ^ 2 + 1)) :
    w1111 q z =
      (z - zD q) *
        (-q ^ 3 * (z - q) * ((q ^ 4 + q ^ 2 + 1) * z - q ^ 5) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1))) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  simp only [w1111, zD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- The first-order Geer–Patureau-Mirand–Turaev modified quantum dimension
`d_D(S^{(2,1,1)}) = ∂w_{(2,1,1)}(q, z)/∂z |_{z = z_D}` of the killed 3-row `(2,1,1)`
sector of `H_4(q)` at Convention D. -/
noncomputable def dMod211 (q : K) : K :=
  -q ^ 3 * (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 3 * (q ^ 4 + 1))

/-- The first-order Geer–Patureau-Mirand–Turaev modified quantum dimension
`d_D(S^{(1^4)}) = ∂w_{(1^4)}(q, z)/∂z |_{z = z_D}` of the killed 4-row `(1^4)`
sector of `H_4(q)` at Convention D. -/
noncomputable def dMod1111 (q : K) : K :=
  q ^ 7 * Ring.inverse ((q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- The regular factor of `w_{(2,1,1)}(q, z) / (z - z_D)` evaluated at `z = z_D` equals `dMod211 q`. -/
theorem w211_slope_at_zD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) :
    q ^ 2 * (zD q - q) * (q * zD q + 1) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) = dMod211 q := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  simp only [zD, dMod211, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- The regular factor of `w_{(1^4)}(q, z) / (z - z_D)` evaluated at `z = z_D` equals `dMod1111 q`. -/
theorem w1111_slope_at_zD (q : K) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    -q ^ 3 * (zD q - q) * ((q ^ 4 + q ^ 2 + 1) * zD q - q ^ 5) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) = dMod1111 q := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [zD, dMod1111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

end H4GPMTModifiedDimensions

/-! ## Section 3a: Quantum-integer forms of `dMod211`, `dMod1111` over a field -/

section H4GPMTQuantumIntegerForms

variable {K : Type*} [Field K]

/-- Over a field, `dMod111` in division form. -/
theorem dMod111_eq_div (q : K) :
    dMod111 q = -q ^ 3 / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  simp only [dMod111, Ring.inverse_eq_inv', div_eq_mul_inv, mul_inv]

/-- Over a field, `dMod211` in division form. -/
theorem dMod211_eq_div (q : K) :
    dMod211 q = -q ^ 3 * (q ^ 4 + q ^ 2 + 1) / ((q ^ 2 + 1) ^ 3 * (q ^ 4 + 1)) := by
  simp only [dMod211, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Over a field, `dMod1111` in division form. -/
theorem dMod1111_eq_div (q : K) :
    dMod1111 q = q ^ 7 / ((q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  simp only [dMod1111, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Symmetric quantum integer `[4]_q = q^3 + q + q⁻¹ + q⁻³`. -/
def qInt4 (q : K) : K := q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3

/-- **Quantum-Integer Form of `dMod211`**:
For every `q ≠ 0` with `q^2 + 1 ≠ 0` and `q^4 + 1 ≠ 0`,
`dMod211 q = -[3]_q / ([2]_q^2 [4]_q)`. -/
theorem dMod211_eq_neg_qInt3_div (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hq41 : q ^ 4 + 1 ≠ 0) :
    dMod211 q = -qInt3 q / (qInt2 q ^ 2 * qInt4 q) := by
  unfold dMod211 qInt2 qInt3 qInt4
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have e := mul_inv_cancel₀ hq
  have hfac2 : q + q⁻¹ = (q ^ 2 + 1) / q := by
    rw [div_eq_mul_inv]; linear_combination (-q) * e
  have hfac3 : q ^ 2 + 1 + q⁻¹ ^ 2 = (q ^ 4 + q ^ 2 + 1) / q ^ 2 := by
    rw [div_eq_mul_inv]; linear_combination (-(q ^ 2 + 1) * (q * q⁻¹ + 1)) * e
  have hfac4 : q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 = (q ^ 2 + 1) * (q ^ 4 + 1) / q ^ 3 := by
    rw [div_eq_mul_inv]
    linear_combination (-q ^ 5 * q⁻¹ ^ 2 - q ^ 4 * q⁻¹ - q ^ 3 * q⁻¹ ^ 2 - q ^ 3 - q ^ 2 * q⁻¹
      - q * q⁻¹ ^ 2 - q - q⁻¹) * e
  rw [hfac2, hfac3, hfac4]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^3*(q ^ 2 + 1)⁻¹^3*(q ^ 4 + 1)⁻¹*(q*q⁻¹ + 1)*(q^2 - q + 1)*(q^2 + q
      + 1)) * (mul_inv_cancel₀ hq)

/-- **Quantum-Integer Form of `dMod1111`**:
For every `q ≠ 0` with `q^2 + 1 ≠ 0` and `q^4 + 1 ≠ 0`,
`dMod1111 q = 1 / ([2]_q^2 [3]_q [4]_q)`. -/
theorem dMod1111_eq_inv_qInts (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hq41 : q ^ 4 + 1 ≠ 0) :
    dMod1111 q = 1 / (qInt2 q ^ 2 * qInt3 q * qInt4 q) := by
  unfold dMod1111 qInt2 qInt3 qInt4
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have e := mul_inv_cancel₀ hq
  have hfac2 : q + q⁻¹ = (q ^ 2 + 1) / q := by
    rw [div_eq_mul_inv]; linear_combination (-q) * e
  have hfac3 : q ^ 2 + 1 + q⁻¹ ^ 2 = (q ^ 4 + q ^ 2 + 1) / q ^ 2 := by
    rw [div_eq_mul_inv]; linear_combination (-(q ^ 2 + 1) * (q * q⁻¹ + 1)) * e
  have hfac4 : q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 = (q ^ 2 + 1) * (q ^ 4 + 1) / q ^ 3 := by
    rw [div_eq_mul_inv]
    linear_combination (-q ^ 5 * q⁻¹ ^ 2 - q ^ 4 * q⁻¹ - q ^ 3 * q⁻¹ ^ 2 - q ^ 3 - q ^ 2 * q⁻¹
      - q * q⁻¹ ^ 2 - q - q⁻¹) * e
  rw [hfac2, hfac3, hfac4]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · ring

end H4GPMTQuantumIntegerForms

/-! ## Section 3b: Strict Sign Theorems for `dMod211` and `dMod1111` over Ordered Fields -/

section H4GPMTModifiedDimensionSigns

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For any `q : R`, `q^4 + 1` is strictly positive in a strict ordered ring. -/
theorem pow_four_add_one_pos (q : R) : 0 < q ^ 4 + 1 := by
  positivity

/-- The ring inverse of a positive unit is positive. -/
theorem ringInverse_pos_of_isUnit {u : R} (hu : IsUnit u) (h : 0 < u) : 0 < Ring.inverse u :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel u hu]; exact one_pos) h.le

/-- The rank-3 hook-content Markov root `z_3 = q^5 (q^4 + q^2 + 1)⁻¹`, over a ring. -/
noncomputable def z3R (q : R) : R := q ^ 5 * Ring.inverse (q ^ 4 + q ^ 2 + 1)

/-- Ring form of the root gap `z_D − z_3 = q^3 / ((q^2 + 1)(q^4 + q^2 + 1))`. -/
theorem zD_sub_z3R_eq (q : R) (hq2 : IsUnit (q ^ 2 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    zD q - z3R q = q ^ 3 * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [zD, z3R, Ring.mul_inverse_rev]
  linear_combination (-q ^ 3 * Ring.inverse (q ^ 2 + 1)) * hw +
    (q ^ 5 * Ring.inverse (q ^ 4 + q ^ 2 + 1)) * hv

/-- Ring form of `z_3 < z_D` for `q > 0`. -/
theorem zD_sub_z3R_pos_of_pos (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) : 0 < zD q - z3R q := by
  rw [zD_sub_z3R_eq q hq2 hq421]
  exact mul_pos (pow_pos hq 3) (ringInverse_pos_of_isUnit (hq2.mul hq421) (by positivity))

/-- Ring form of `dMod111 q < 0` for `q > 0`. -/
theorem dMod111_neg_of_posR (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) : dMod111 q < 0 := by
  unfold dMod111
  rw [neg_mul]
  exact neg_neg_of_pos (mul_pos (pow_pos hq 3) (mul_pos
    (ringInverse_pos_of_isUnit hq2 (by positivity))
    (ringInverse_pos_of_isUnit hq421 (by positivity))))

/-- Ring form of `dMod211 q < 0` for `q > 0`. -/
theorem dMod211_neg_of_posR (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) : dMod211 q < 0 := by
  unfold dMod211
  rw [neg_mul, neg_mul]
  exact neg_neg_of_pos (mul_pos (by positivity)
    (ringInverse_pos_of_isUnit ((hq2.pow 3).mul hq41) (by positivity)))

/-- Ring form of `0 < dMod1111 q` for `q > 0`. -/
theorem dMod1111_pos_of_posR (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) : 0 < dMod1111 q := by
  unfold dMod1111
  exact mul_pos (pow_pos hq 7)
    (ringInverse_pos_of_isUnit (((hq2.pow 3).mul hq41).mul hq421) (by positivity))

end H4GPMTModifiedDimensionSigns

/-! ## Section 4: Per-Partition GPMT-Weighted `≥ 3`-Row Stratum & `A = 4` Cumulants -/

section PerPartitionGPMTCumulants

variable {R : Type*} [CommRing R]

/-- Common denominator `D_{\mathrm{mod}}(q) = (q^2 + 1)^3 (q^4 + 1) (q^4 + q^2 + 1)`
of the `H_4(q)` GPMT modified quantum dimensions `dMod211` and `dMod1111`. -/
noncomputable def h4ModDenom (q : R) : R :=
  (q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)

theorem isUnit_h4ModDenom (q : R) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    IsUnit (h4ModDenom q) :=
  ((hq2.pow 3).mul hq41).mul hq421

theorem dMod211_over_h4ModDenom (q : R) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    dMod211 q = -q ^ 3 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * Ring.inverse (h4ModDenom q) := by
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [dMod211, h4ModDenom, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind
theorem dMod1111_over_h4ModDenom (q : R) :
    dMod1111 q = q ^ 7 * Ring.inverse (h4ModDenom q) :=
  rfl

theorem dMod111_over_h4ModDenom (q : R) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1)) :
    dMod111 q = -q ^ 3 * ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) * Ring.inverse (h4ModDenom q) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  simp only [dMod111, h4ModDenom, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- The per-partition GPMT-weighted `≥ 3`-row single-algebra trace stratum at cluster size `A`:
* For `A ≤ 2`: `0` (no partition has `≥ 3` rows),
* For `A = 3`: `Δ_{(1^3)} · d_D(S^{(1^3)}) = (-1) · dMod111 q = -dMod111 q`,
* For `A = 4`: `Δ_{(2,1,1)} · d_D(S^{(2,1,1)}) + Δ_{(1^4)} · d_D(S^{(1^4)}) = -3 · dMod211 q + dMod1111 q`. -/
noncomputable def sRow3GPMT_H4 (q : R) : ℕ → R
  | 3 => -dMod111 q
  | 4 => -3 * dMod211 q + dMod1111 q
  | _ => 0

/-- Per-partition GPMT-weighted 2-body (edge) Mayer cumulant `μ₂^{\mathrm{GPMT}, H_4}(q)`. -/
noncomputable def mu2GPMT_H4 (q : R) : R :=
  sRow3GPMT_H4 q 2

/-- Per-partition GPMT-weighted 3-body (triangle) Mayer cumulant
`μ₃^{\mathrm{GPMT}, H_4}(q) = S(3) - 3 · μ₂(q)`. -/
noncomputable def mu3GPMT_H4 (q : R) : R :=
  sRow3GPMT_H4 q 3 - 3 * mu2GPMT_H4 q

/-- Per-partition GPMT-weighted 4-body (tetrahedron) Mayer cumulant
`μ₄^{\mathrm{GPMT}, H_4}(q) = S(4) - 6 · μ₂(q) - 4 · μ₃(q)`. -/
noncomputable def mu4GPMT_H4 (q : R) : R :=
  sRow3GPMT_H4 q 4 - 6 * mu2GPMT_H4 q - 4 * mu3GPMT_H4 q

/-- At `A = 2` and `A = 3`, `mu2GPMT_H4` and `mu3GPMT_H4` agree identically with `mu2GPMT`
and `mu3GPMT` of `QOU.MassTheory.GPMTThreeRowCumulantBridge`. -/
theorem mu2_mu3_H4_eq_bridge (q : R) :
    mu2GPMT_H4 q = 0 ∧
    mu3GPMT_H4 q = -dMod111 q ∧
    mu3GPMT_H4 q = mu3GPMT q := by
  rcases muGPMT_closed_forms q with ⟨_, h3, _⟩
  have h2 : mu2GPMT_H4 q = 0 := rfl
  have h3_H4 : mu3GPMT_H4 q = -dMod111 q := by
    unfold mu3GPMT_H4
    rw [h2]
    change -dMod111 q - 3 * 0 = -dMod111 q
    ring
  refine ⟨h2, h3_H4, ?_⟩
  rw [h3_H4, h3]

/-- Ring form of `sRow3GPMT_H4_four_both_terms_pos`: both `A = 4` contributions are positive. -/
theorem sRow3GPMT_H4_four_both_terms_posR [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    0 < -3 * dMod211 q ∧
    0 < dMod1111 q ∧
    0 < sRow3GPMT_H4 q 4 := by
  have hd211 : dMod211 q < 0 := dMod211_neg_of_posR q hq hq2 hq41
  have hd1111 : 0 < dMod1111 q := dMod1111_pos_of_posR q hq hq2 hq41 hq421
  unfold sRow3GPMT_H4
  refine ⟨by linarith, hd1111, by linarith⟩

/-- Exact rational closed form of the per-partition GPMT-weighted `A = 4` stratum:
`sRow3GPMT_H4 q 4 = q^3 (3 q^8 + 6 q^6 + 10 q^4 + 6 q^2 + 3) / ((q^2 + 1)^3 (q^4 + 1) (q^4 + q^2 + 1))`. -/
theorem sRow3GPMT_H4_four_closed_form (q : R) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    sRow3GPMT_H4 q 4 =
      q ^ 3 * (3 * q ^ 8 + 6 * q ^ 6 + 10 * q ^ 4 + 6 * q ^ 2 + 3) * Ring.inverse ((q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [sRow3GPMT_H4, mu4GPMT_H4, mu3GPMT_H4, mu2GPMT_H4, dMod211, dMod1111, dMod111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (0) * hv + (0) * hx + (-3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 7 - 3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 5 - 3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 3) * hw

/-- Exact rational closed form of the per-partition GPMT-weighted 4-body Mayer cumulant:
`mu4GPMT_H4 q = -q^3 (q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1) / ((q^2 + 1)^3 (q^4 + 1) (q^4 + q^2 + 1))`. -/
theorem mu4GPMT_H4_closed_form (q : R) (hq2 : IsUnit (q ^ 2 + 1))
    (hq41 : IsUnit (q ^ 4 + 1)) (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    mu4GPMT_H4 q =
      -q ^ 3 * (q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  have hv := Ring.mul_inverse_cancel _ hq2
  have hx := Ring.mul_inverse_cancel _ hq41
  have hw := Ring.mul_inverse_cancel _ hq421
  simp only [sRow3GPMT_H4, mu4GPMT_H4, mu3GPMT_H4, mu2GPMT_H4, dMod211, dMod1111, dMod111, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (4*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5 + 4*Ring.inverse (q ^ 2 + 1) ^ 2*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3 + 4*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3) * hv + (4*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 7 + 8*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 5 + 4*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + q ^ 2 + 1)*q ^ 3) * hx + (-3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 7 - 3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 5 - 3*Ring.inverse (q ^ 2 + 1) ^ 3*Ring.inverse (q ^ 4 + 1)*q ^ 3) * hw

/-- Sum-of-squares decomposition of the octic numerator polynomial
`q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1 = (q^4 - 1)^2 + 2 q^6 + 2 q^2`. -/
theorem octic_numerator_eq_sum_of_squares (q : R) :
    q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 + 1 =
      (q ^ 4 - 1) ^ 2 + 2 * q ^ 6 + 2 * q ^ 2 := by
  ring

/-- Strict positivity of `q^8 + 2 q^6 - 2 q^4 + 2 q^2 + 1` for all `q > 0`. -/
theorem octic_numerator_pos_of_pos [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 0 < q) :
    0 < q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 + 1 := by
  rw [octic_numerator_eq_sum_of_squares q]
  have h1 : 0 ≤ (q ^ 4 - 1) ^ 2 := sq_nonneg (q ^ 4 - 1)
  have h2 : 0 < 2 * q ^ 6 := mul_pos zero_lt_two (pow_pos hq 6)
  have h3 : 0 < 2 * q ^ 2 := mul_pos zero_lt_two (pow_pos hq 2)
  linarith

/-- Ring form of `mu4GPMT_H4_neg_of_pos`. -/
theorem mu4GPMT_H4_neg_of_posR [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    mu4GPMT_H4 q < 0 := by
  rw [mu4GPMT_H4_closed_form q hq2 hq41 hq421, neg_mul, neg_mul]
  exact neg_neg_of_pos (mul_pos (mul_pos (pow_pos hq 3) (octic_numerator_pos_of_pos q hq))
    (ringInverse_pos_of_isUnit (((hq2.pow 3).mul hq41).mul hq421) (by positivity)))

/-- Ring form of `h4_gpmt_cumulant_sign_window`. -/
theorem h4_gpmt_cumulant_sign_windowR [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 0 < q) (hq2 : IsUnit (q ^ 2 + 1)) (hq41 : IsUnit (q ^ 4 + 1))
    (hq421 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    mu2GPMT_H4 q = 0 ∧
    0 < mu3GPMT_H4 q ∧
    mu4GPMT_H4 q < 0 := by
  rcases mu2_mu3_H4_eq_bridge q with ⟨h2, h3, _⟩
  have hd111 : dMod111 q < 0 := dMod111_neg_of_posR q hq hq2 hq421
  refine ⟨h2, by linarith, mu4GPMT_H4_neg_of_posR q hq hq2 hq41 hq421⟩

end PerPartitionGPMTCumulants

/-! ## Section 5: Ordered-field forms (corollaries of the ring forms above) -/

section H4GPMTOrderedFieldCorollaries

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem units3 (q : R) :
    IsUnit (q ^ 2 + 1) ∧ IsUnit (q ^ 4 + 1) ∧ IsUnit (q ^ 4 + q ^ 2 + 1) :=
  ⟨isUnit_iff_ne_zero.mpr (sq_add_one_pos q).ne', isUnit_iff_ne_zero.mpr (pow_four_add_one_pos q).ne',
    isUnit_iff_ne_zero.mpr (pow_four_add_sq_add_one_pos q).ne'⟩

/-- The rank-3 hook-content Markov root `z_3 = q^5 / (q^4 + q^2 + 1)`. -/
def z3 (q : R) : R := q ^ 5 / (q ^ 4 + q ^ 2 + 1)

theorem z3_eq_z3R (q : R) : z3 q = z3R q := by
  simp only [z3, z3R, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Root Ordering Theorem (`z_3 < z_D < q` for all `q > 0`)**:
The Convention-D root `z_D = q^3 / (q^2 + 1)` lies strictly above the rank-3 root
`z_3 = q^5 / (q^4 + q^2 + 1)`, with exact gap
`zD q - z3 q = q^3 / ((q^2 + 1)(q^4 + q^2 + 1)) > 0`.
Combined with `zD q - q < 0` (`zD_sub_self_neg_of_pos`), this explains why the 3-row
modified quantum dimension `dMod211 q` is negative while the 4-row modified quantum
dimension `dMod1111 q` is positive. -/
theorem zD_sub_z3_eq (q : R) :
    zD q - z3 q = q ^ 3 / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) := by
  obtain ⟨u2, -, u421⟩ := units3 q
  rw [z3_eq_z3R, zD_sub_z3R_eq q u2 u421, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- For all `q > 0`, `0 < zD q - z3 q` (`z_3 < z_D`). -/
theorem zD_sub_z3_pos_of_pos (q : R) (hq : 0 < q) :
    0 < zD q - z3 q := by
  obtain ⟨u2, -, u421⟩ := units3 q
  rw [z3_eq_z3R]; exact zD_sub_z3R_pos_of_pos q hq u2 u421

/-- **Strict Negativity of the 3-Row GPMT Modified Quantum Dimension `d_D(S^{(2,1,1)})`**:
For every `q > 0`, `dMod211 q < 0`. -/
theorem dMod211_neg_of_pos (q : R) (hq : 0 < q) :
    dMod211 q < 0 :=
  dMod211_neg_of_posR q hq (units3 q).1 (units3 q).2.1

/-- **Strict Positivity of the 4-Row GPMT Modified Quantum Dimension `d_D(S^{(1^4)})`**:
For every `q > 0`, `0 < dMod1111 q`. -/
theorem dMod1111_pos_of_pos (q : R) (hq : 0 < q) :
    0 < dMod1111 q :=
  dMod1111_pos_of_posR q hq (units3 q).1 (units3 q).2.1 (units3 q).2.2

/-- **Constructive Reinforcement of the `A = 4` `≥ 3`-Row Stratum**:
For all `q > 0`, because `dMod211 q < 0` matches the negative Springer sign `Δ_{(2,1,1)} = -3 < 0`
while `dMod1111 q > 0` matches the positive Springer sign `Δ_{(1^4)} = +1 > 0`, **both**
per-partition contributions `-3 * dMod211 q` and `dMod1111 q` in `sRow3GPMT_H4 q 4` are
strictly positive (`0 < -3 * dMod211 q`, `0 < dMod1111 q`, `0 < sRow3GPMT_H4 q 4`). -/
theorem sRow3GPMT_H4_four_both_terms_pos (q : R) (hq : 0 < q) :
    0 < -3 * dMod211 q ∧
    0 < dMod1111 q ∧
    0 < sRow3GPMT_H4 q 4 :=
  sRow3GPMT_H4_four_both_terms_posR q hq (units3 q).1 (units3 q).2.1 (units3 q).2.2

/-- **Strict Negativity of the Per-Partition GPMT 4-Body Mayer Cumulant `mu4GPMT_H4`**:
For every `q > 0`, `mu4GPMT_H4 q < 0`, so the per-partition `H_4(q)` GPMT modified-dimension
weighting preserves the physical `(μ₂ = 0, μ₃ > 0, μ₄ < 0)` nuclear binding sign window. -/
theorem mu4GPMT_H4_neg_of_pos (q : R) (hq : 0 < q) :
    mu4GPMT_H4 q < 0 :=
  mu4GPMT_H4_neg_of_posR q hq (units3 q).1 (units3 q).2.1 (units3 q).2.2

/-- **Combined Sign-Window Theorem for the Per-Partition `H_3(q)` / `H_4(q)` GPMT Cumulants**:
For all `q > 0`, `mu2GPMT_H4 q = 0`, `0 < mu3GPMT_H4 q`, and `mu4GPMT_H4 q < 0`. -/
theorem h4_gpmt_cumulant_sign_window (q : R) (hq : 0 < q) :
    mu2GPMT_H4 q = 0 ∧
    0 < mu3GPMT_H4 q ∧
    mu4GPMT_H4 q < 0 :=
  h4_gpmt_cumulant_sign_windowR q hq (units3 q).1 (units3 q).2.1 (units3 q).2.2

end H4GPMTOrderedFieldCorollaries

end H4GPMTModifiedDimensionCumulants
end QOU.MassTheory
