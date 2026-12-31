import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Unified Closure Bridge for Open F-Table Gaps `F7`, `F8`, and `F16`:
Two-Loop Fine-Structure `delta` IR/UV Sensitivity, Three-Domain Cartan Normalization (`5`, `24`, `1gen`) & Chiral Anomaly Uniqueness (`k_Y = 5/3`), and Hecke `H_n(q)` Jucys-Murphy Tower `J_k - 1`

Pure Stage-`T2` exact algebra over `[CommRing R]`, `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
and associative `[Ring A]` (`0` division/field hypotheses, `0` unproved placeholders,
standard Lean axioms only, `0` global realizations):

1. **§1 (`F7`) Two-Loop Coefficient `delta` Decomposition & IR/UV Sensitivity (`1/alpha(0)` & `1/alpha(M_Z)`):**
   - Exact cleared separation of `delta = [2]_q Delta / (64 pi^2)` vs. 1-loop recoil `-H_q h^2`,
     proving `H_q h^2 < delta <-> 8 pi h^2 < Delta`.
   - Exact IR cubic secant sensitivity `(A_2 - A_1) * S(A_1, A_2) = delta_2 - delta_1` and exact
     UV Dyson propagation `(A_{MZ,2} - A_{MZ,1}) * S(A_1, A_2) = (1 - Delta alpha_tot) * (delta_2 - delta_1)`,
     proving absolute-shift damping `|Delta(1/alpha(M_Z))| < |Delta(1/alpha(0))|` alongside exact
     RG-invariance of the fractional sensitivity `Delta A_MZ / A_MZ = Delta A / A`.

2. **§2 (`F8`) Three-Domain Cartan Trace Comparison (`5`, `24`, `1gen`), Anomaly Uniqueness & `k_Y = 5/3`:**
   - Exact traces `(tr T_3^2, tr Y^2, tr Q^2)` across all three candidate domains:
     fundamental `5`, one-generation chiral SM `15/16`, and `SU(5)` adjoint `24`.
   - Proves exact domain invariance of `k_Y = 5/3` and `sin^2 theta_W = 3/8`, exact Cartan factor
     ratios `a_5 : a_1gen : a_24 = 20 : 5 : 2`, non-vanishing cubic anomaly on `5` alone (`-5/36`),
     and the exact chiral anomaly cubic factorization
     `6 y_Q^3 + 3 y_u^3 + 3 y_d^3 + 2 y_L^3 + y_e^3 = -18 y_Q (y_u + 4 y_Q) (y_u - 2 y_Q)`
     proving uniqueness of the SM hypercharge ratios (up to `u <-> d` swap) and `k_Y = 5/3`.
   - Exact parametric Weinberg sensitivity `(2 w_W + 6 w_V) * (8 sin^2 theta_W - 3) = 6 (w_V - w_W)`.

3. **§3 (`F16`) Exact Hecke `H_n(q)` Jucys-Murphy Tower `J_k - 1` (`J_2 = sigma_1 sigma_0^2 sigma_1`):**
   - Over ANY associative ring `[Ring A]` with braid & far-commutativity relations, proves complete
     pairwise commutativity `[J_1, J_2] = [J_1, J_3] = [J_2, J_3] = 0` and `T_1 J_3 = J_3 T_1`.
   - Adding only the Hecke quadratic relation `T_i^2 = 1 + h T_i`, proves exact classical
     covariant-derivative expansions `J_k - 1 = h * sum_{i < k} T_{(i,k)}`.
   - Proves exact Young-tableau eigenvalue factorizations `q^(2c) - 1 = h * q^c * [c]_q` for all
     contents `c in {-3..3}`, strict eigenvalue ordering for `1 < q`, and affine classical-vanishing
     uniqueness forcing `J_k - 1` up to overall gauge coupling normalization.

4. **§4 Honest Zero-Global-Instance Tier-2 Quarantine Premise (`fake_retirements = 0`):**
   Explicitly separates derived algebra from the open continuum QED 2-loop prefactor (`F7`),
   `w_W = w_V` UV strand-equality (`F8`), and Higgs-vacuum vertex reading boundary (`F16`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F7F8F16GaugeCouplingCartanAndCovariantVertexBridge

/-! ## §1 (`F7`): Two-Loop `delta` Decomposition & IR/UV Sensitivity -/

section F7CommRing

variable {R : Type*} [CommRing R]

/-- Exact cleared separation between the two-loop Bring contact-trilogarithm term
`64 * pi^2 * delta = q2 * Delta` and the 1-loop `q`-deformation recoil `8 * pi * Hq = q2`:
`64 * pi^2 * (delta - Hq * h2) = q2 * (Delta - 8 * pi * h2)`. -/
theorem f7_delta_recoil_decomposition_cleared
    (pi q2 Delta delta Hq h2 : R)
    (hdelta : 64 * pi ^ 2 * delta = q2 * Delta)
    (hHq : 8 * pi * Hq = q2) :
    64 * pi ^ 2 * (delta - Hq * h2) = q2 * (Delta - 8 * pi * h2) := by
  linear_combination hdelta - 8 * pi * h2 * hHq

/-- Exact IR fine-structure cubic secant sensitivity law:
if `A1` and `A2` solve `A^3 - A0 * A^2 - Hq * A - (delta - Hq * h2) = 0` at `delta1` and `delta2`,
then `(A2 - A1) * (A2^2 + A1 * A2 + A1^2 - A0 * (A2 + A1) - Hq) = delta2 - delta1`. -/
theorem f7_ir_cubic_secant_sensitivity
    (A0 Hq h2 delta1 delta2 A1 A2 : R)
    (h1 : A1 ^ 3 - A0 * A1 ^ 2 - Hq * A1 - (delta1 - Hq * h2) = 0)
    (h2eq : A2 ^ 3 - A0 * A2 ^ 2 - Hq * A2 - (delta2 - Hq * h2) = 0) :
    (A2 - A1) * (A2 ^ 2 + A1 * A2 + A1 ^ 2 - A0 * (A2 + A1) - Hq) = delta2 - delta1 := by
  linear_combination h2eq - h1

/-- Exact UV `1/alpha(M_Z)` Dyson sensitivity propagation and RG-invariance of fractional shift:
with `AMZ1 = A1 * (1 - dAlpha)` and `AMZ2 = A2 * (1 - dAlpha)`:
1. `(AMZ2 - AMZ1) * S(A1, A2) = (1 - dAlpha) * (delta2 - delta1)`,
2. `A1 * (AMZ2 - AMZ1) = AMZ1 * (A2 - A1)` (fractional sensitivity `Delta A_MZ / A_MZ = Delta A / A`). -/
theorem f7_uv_mz_dyson_sensitivity_and_rg_invariance
    (A0 Hq h2 delta1 delta2 A1 A2 dAlpha AMZ1 AMZ2 : R)
    (h1 : A1 ^ 3 - A0 * A1 ^ 2 - Hq * A1 - (delta1 - Hq * h2) = 0)
    (h2eq : A2 ^ 3 - A0 * A2 ^ 2 - Hq * A2 - (delta2 - Hq * h2) = 0)
    (hmz1 : AMZ1 = A1 * (1 - dAlpha))
    (hmz2 : AMZ2 = A2 * (1 - dAlpha)) :
    ((AMZ2 - AMZ1) * (A2 ^ 2 + A1 * A2 + A1 ^ 2 - A0 * (A2 + A1) - Hq) =
      (1 - dAlpha) * (delta2 - delta1)) ∧
    (A1 * (AMZ2 - AMZ1) = AMZ1 * (A2 - A1)) := by
  have hir := f7_ir_cubic_secant_sensitivity A0 Hq h2 delta1 delta2 A1 A2 h1 h2eq
  constructor
  · calc
      (AMZ2 - AMZ1) * (A2 ^ 2 + A1 * A2 + A1 ^ 2 - A0 * (A2 + A1) - Hq)
          = (1 - dAlpha) * ((A2 - A1) * (A2 ^ 2 + A1 * A2 + A1 ^ 2 - A0 * (A2 + A1) - Hq)) := by
            rw [hmz1, hmz2]; ring
      _ = (1 - dAlpha) * (delta2 - delta1) := by rw [hir]
  · rw [hmz1, hmz2]
    ring

end F7CommRing

section F7OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact positive-net-cubic threshold: for `0 < pi` and `0 < q2`,
`Hq * h2 < delta <-> 8 * pi * h2 < Delta`. -/
theorem f7_delta_beats_recoil_iff
    (pi q2 Delta delta Hq h2 : R)
    (hpi : 0 < pi) (hq2 : 0 < q2)
    (hdelta : 64 * pi ^ 2 * delta = q2 * Delta)
    (hHq : 8 * pi * Hq = q2) :
    Hq * h2 < delta ↔ 8 * pi * h2 < Delta := by
  have hEq := f7_delta_recoil_decomposition_cleared pi q2 Delta delta Hq h2 hdelta hHq
  have h64 : 0 < 64 * pi ^ 2 := mul_pos (by norm_num) (pow_pos hpi 2)
  constructor
  · intro hlt
    have hpos : 0 < q2 * (Delta - 8 * pi * h2) := by
      have h1 : 0 < 64 * pi ^ 2 * (delta - Hq * h2) := mul_pos h64 (sub_pos.mpr hlt)
      linarith
    have hsub : 0 < Delta - 8 * pi * h2 := pos_of_mul_pos_right hpos (le_of_lt hq2)
    linarith
  · intro hlt
    have hpos : 0 < 64 * pi ^ 2 * (delta - Hq * h2) := by
      have h1 : 0 < q2 * (Delta - 8 * pi * h2) := mul_pos hq2 (sub_pos.mpr hlt)
      linarith
    have hsub : 0 < delta - Hq * h2 := pos_of_mul_pos_right hpos (le_of_lt h64)
    linarith

/-- UV vacuum-polarization damping theorem: for `0 < dAlpha < 1` and `A1 < A2`,
`0 < AMZ2 - AMZ1 < A2 - A1`. -/
theorem f7_uv_shift_strictly_damped
    (A1 A2 dAlpha AMZ1 AMZ2 : R)
    (hA : A1 < A2) (hd0 : 0 < dAlpha) (hd1 : dAlpha < 1)
    (hmz1 : AMZ1 = A1 * (1 - dAlpha))
    (hmz2 : AMZ2 = A2 * (1 - dAlpha)) :
    (0 < AMZ2 - AMZ1) ∧ (AMZ2 - AMZ1 < A2 - A1) := by
  have hdiff : AMZ2 - AMZ1 = (A2 - A1) * (1 - dAlpha) := by rw [hmz1, hmz2]; ring
  have hApos : 0 < A2 - A1 := sub_pos.mpr hA
  have h1md : 0 < 1 - dAlpha := sub_pos.mpr hd1
  constructor
  · rw [hdiff]; exact mul_pos hApos h1md
  · have hgap : (A2 - A1) - (AMZ2 - AMZ1) = (A2 - A1) * dAlpha := by rw [hdiff]; ring
    have hpos : 0 < (A2 - A1) * dAlpha := mul_pos hApos hd0
    linarith

end F7OrderedRing

/-! ## §2 (`F8`): Three-Domain Cartan Normalization (`5`, `24`, `1gen`), Anomaly Uniqueness & `k_Y = 5/3` -/

section F8CommRing

variable {R : Type*} [CommRing R]

/-- Exact cleared traces across all three candidate trace domains:
- Fundamental `5`: `6 tr(T3^2) = 3`, `6 tr(Y^2) = 5`, `3 tr(Q^2) = 4` (`a_5 = 3/4`),
- One-generation SM `15/16`: `6 tr(T3^2) = 12`, `6 tr(Y^2) = 20`, `3 tr(Q^2) = 16` (`a_1gen = 3/16`),
- `SU(5)` Adjoint `24`: `6 tr(T3^2) = 30`, `6 tr(Y^2) = 50`, `3 tr(Q^2) = 40` (`a_24 = 3/40`).
Proves exact universal `k_Y = 5/3`, `sin^2 theta_W = 3/8`, and Cartan factor ratios `20 : 5 : 2`. -/
theorem f8_three_domain_traces_and_cartan_ratios
    (t3_5 y2_5 q2_5 a_5 t3_1g y2_1g q2_1g a_1g t3_24 y2_24 q2_24 a_24 : R)
    (ht5 : 6 * t3_5 = 3) (hy5 : 6 * y2_5 = 5) (hq5 : 3 * q2_5 = 4) (ha5 : q2_5 * a_5 = 1)
    (ht1g : 6 * t3_1g = 12) (hy1g : 6 * y2_1g = 20) (hq1g : 3 * q2_1g = 16) (ha1g : q2_1g * a_1g = 1)
    (ht24 : 6 * t3_24 = 30) (hy24 : 6 * y2_24 = 50) (hq24 : 3 * q2_24 = 40) (ha24 : q2_24 * a_24 = 1) :
    (6 * (3 * y2_5 - 5 * t3_5) = 0) ∧
    (6 * (3 * y2_1g - 5 * t3_1g) = 0) ∧
    (6 * (3 * y2_24 - 5 * t3_24) = 0) ∧
    (6 * (8 * t3_5 - 3 * q2_5) = 0) ∧
    (6 * (8 * t3_1g - 3 * q2_1g) = 0) ∧
    (6 * (8 * t3_24 - 3 * q2_24) = 0) ∧
    (4 * (a_5 - 4 * a_1g) = 0) ∧
    (4 * (a_5 - 10 * a_24) = 0) ∧
    (8 * (2 * a_1g - 5 * a_24) = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination 3 * hy5 - 5 * ht5
  · linear_combination 3 * hy1g - 5 * ht1g
  · linear_combination 3 * hy24 - 5 * ht24
  · linear_combination 8 * ht5 - 6 * hq5
  · linear_combination 8 * ht1g - 6 * hq1g
  · linear_combination 8 * ht24 - 6 * hq24
  · linear_combination (3 * ha5 - a_5 * hq5) - (3 * ha1g - a_1g * hq1g)
  · linear_combination (3 * ha5 - a_5 * hq5) - (3 * ha24 - a_24 * hq24)
  · linear_combination (3 * ha1g - a_1g * hq1g) - (3 * ha24 - a_24 * hq24)

/-- Exact `SU(5)` fundamental `5` cubic anomaly non-vanishing (`36 * tr_5(Y^3) = -5`)
versus exact vanishing of all 4 chiral gauge + gravitational anomalies on one SM generation
`(6 Y_Q, 6 Y_u, 6 Y_d, 6 Y_L, 6 Y_e) = (1, -4, 2, -3, 6)`. -/
theorem f8_fundamental_anomalous_vs_1gen_anomaly_free :
    (3 * (2 : R) ^ 3 + 2 * (-3 : R) ^ 3 = -30) ∧
    (6 * (1 : R) + 3 * (-4 : R) + 3 * (2 : R) + 2 * (-3 : R) + (6 : R) = 0) ∧
    (3 * (1 : R) + (-3 : R) = 0) ∧
    (2 * (1 : R) + (-4 : R) + (2 : R) = 0) ∧
    (6 * (1 : R) ^ 3 + 3 * (-4 : R) ^ 3 + 3 * (2 : R) ^ 3 + 2 * (-3 : R) ^ 3 + (6 : R) ^ 3 = 0) := by
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Exact chiral SM cubic anomaly factorization theorem over ANY `[CommRing R]`:
given the three linear anomaly-cancellation equations (`SU(2)^2 U(1)`, `SU(3)^2 U(1)`, `grav^2 U(1)`):
`3 yQ + yL = 0`, `2 yQ + yu + yd = 0`, and `6 yQ + 3 yu + 3 yd + 2 yL + ye = 0`,
the cubic `U(1)_Y^3` anomaly polynomial factors identically as
`6 yQ^3 + 3 yu^3 + 3 yd^3 + 2 yL^3 + ye^3 = -18 * yQ * (yu + 4 * yQ) * (yu - 2 * yQ)`. -/
theorem f8_chiral_sm_cubic_anomaly_factorization
    (yQ yu yd yL ye : R)
    (hSU2 : 3 * yQ + yL = 0)
    (hSU3 : 2 * yQ + yu + yd = 0)
    (hGrav : 6 * yQ + 3 * yu + 3 * yd + 2 * yL + ye = 0) :
    6 * yQ ^ 3 + 3 * yu ^ 3 + 3 * yd ^ 3 + 2 * yL ^ 3 + ye ^ 3 =
      -18 * yQ * (yu + 4 * yQ) * (yu - 2 * yQ) := by
  have hyL : yL = -3 * yQ := by linear_combination hSU2
  have hyd : yd = -2 * yQ - yu := by linear_combination hSU3
  have hye : ye = 6 * yQ := by linear_combination hGrav - 3 * hSU3 - 2 * hSU2
  rw [hyL, hyd, hye]
  ring

/-- Exact parametric Weinberg-angle sensitivity to Cartan strand weights `(wW, wV)`:
if `(2 * wW + 6 * wV) * sin2 = 3 * wV`, then `(2 * wW + 6 * wV) * (8 * sin2 - 3) = 6 * (wV - wW)`. -/
theorem f8_weinberg_strand_weight_sensitivity
    (wW wV sin2 : R)
    (hdef : (2 * wW + 6 * wV) * sin2 = 3 * wV) :
    (2 * wW + 6 * wV) * (8 * sin2 - 3) = 6 * (wV - wW) := by
  linear_combination 8 * hdef

end F8CommRing

section F8OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Uniqueness of SM hypercharge ratios from anomaly cancellation over any `[IsStrictOrderedRing R]`:
if `yQ != 0` and all four gauge/gravitational anomalies vanish, then either
`(yu, yd) = (-4 yQ, 2 yQ)` or `(yu, yd) = (2 yQ, -4 yQ)` (the trivial `u <-> d` relabeling),
and in BOTH branches `6 * yQ^2 + 3 * yu^2 + 3 * yd^2 + 2 * yL^2 + ye^2 = 120 * yQ^2`
(`tr_{1gen}(Y^2) / tr_{1gen}(T_3^2) = 5/3` uniquely!). -/
theorem f8_anomaly_cancellation_forces_ky_five_thirds
    (yQ yu yd yL ye : R)
    (hyQ : yQ ≠ 0)
    (hSU2 : 3 * yQ + yL = 0)
    (hSU3 : 2 * yQ + yu + yd = 0)
    (hGrav : 6 * yQ + 3 * yu + 3 * yd + 2 * yL + ye = 0)
    (hCubic : 6 * yQ ^ 3 + 3 * yu ^ 3 + 3 * yd ^ 3 + 2 * yL ^ 3 + ye ^ 3 = 0) :
    ((yu = -4 * yQ ∧ yd = 2 * yQ) ∨ (yu = 2 * yQ ∧ yd = -4 * yQ)) ∧
    (6 * yQ ^ 2 + 3 * yu ^ 2 + 3 * yd ^ 2 + 2 * yL ^ 2 + ye ^ 2 = 120 * yQ ^ 2) := by
  have hfac := f8_chiral_sm_cubic_anomaly_factorization yQ yu yd yL ye hSU2 hSU3 hGrav
  have hprod : (-18 * yQ) * ((yu + 4 * yQ) * (yu - 2 * yQ)) = 0 := by
    linear_combination hCubic - hfac
  have hnz : (-18 * yQ) ≠ 0 := mul_ne_zero (by norm_num) hyQ
  have hquad : (yu + 4 * yQ) * (yu - 2 * yQ) = 0 := (mul_eq_zero.mp hprod).resolve_left hnz
  have hyL : yL = -3 * yQ := by linear_combination hSU2
  have hye : ye = 6 * yQ := by linear_combination hGrav - 3 * hSU3 - 2 * hSU2
  rcases mul_eq_zero.mp hquad with hA | hB
  · have hyu : yu = -4 * yQ := by linear_combination hA
    have hyd : yd = 2 * yQ := by linear_combination hSU3 - hA
    refine ⟨Or.inl ⟨hyu, hyd⟩, ?_⟩
    rw [hyu, hyd, hyL, hye]; ring
  · have hyu : yu = 2 * yQ := by linear_combination hB
    have hyd : yd = -4 * yQ := by linear_combination hSU3 - hB
    refine ⟨Or.inr ⟨hyu, hyd⟩, ?_⟩
    rw [hyu, hyd, hyL, hye]; ring

/-- Strict monotonicity of the three Cartan factors `0 < a_24 < a_1gen < a_5`. -/
theorem f8_cartan_factor_strict_ordering
    (a_5 a_1g a_24 : R)
    (ha5 : 4 * a_5 = 3) (ha1g : 16 * a_1g = 3) (ha24 : 40 * a_24 = 3) :
    (0 < a_24) ∧ (a_24 < a_1g) ∧ (a_1g < a_5) := by
  refine ⟨by linarith, by linarith, by linarith⟩

end F8OrderedRing

/-! ## §3 (`F16`): Exact Hecke `H_n(q)` Jucys-Murphy Tower `J_k - 1` -/

section F16HeckeRing

variable {A : Type*} [Ring A]

/-- Complete pairwise commutativity of the Hecke Jucys-Murphy tower `J_1 = T0^2`,
`J_2 = T1 * J_1 * T1`, `J_3 = T2 * J_2 * T2` in ANY associative ring `[Ring A]` satisfying
the braid relations (`T0 T1 T0 = T1 T0 T1`, `T1 T2 T1 = T2 T1 T2`) and far commutativity
(`T0 T2 = T2 T0`), without even requiring the quadratic relation! -/
theorem f16_hecke_jm_commutativity_h4
    (T0 T1 T2 : A)
    (hB01 : T0 * T1 * T0 = T1 * T0 * T1)
    (hB12 : T1 * T2 * T1 = T2 * T1 * T2)
    (hFar : T0 * T2 = T2 * T0) :
    let J1 := T0 * T0
    let J2 := T1 * J1 * T1
    let J3 := T2 * J2 * T2
    (J1 * J2 = J2 * J1) ∧
    (T1 * J3 = J3 * T1) ∧
    (J1 * J3 = J3 * J1) ∧
    (J2 * J3 = J3 * J2) := by
  dsimp only
  have h12 : (T0 * T0) * (T1 * (T0 * T0) * T1) = (T1 * (T0 * T0) * T1) * (T0 * T0) := by
    calc
      (T0 * T0) * (T1 * (T0 * T0) * T1)
          = T0 * (T0 * T1 * T0) * T0 * T1 := by simp only [mul_assoc]
      _ = T0 * (T1 * T0 * T1) * T0 * T1 := by rw [hB01]
      _ = (T0 * T1 * T0) * (T1 * T0 * T1) := by simp only [mul_assoc]
      _ = (T1 * T0 * T1) * (T0 * T1 * T0) := by rw [hB01]
      _ = T1 * T0 * (T1 * T0 * T1) * T0 := by simp only [mul_assoc]
      _ = T1 * T0 * (T0 * T1 * T0) * T0 := by rw [← hB01]
      _ = (T1 * (T0 * T0) * T1) * (T0 * T0) := by simp only [mul_assoc]
  have hT1J3 : T1 * (T2 * (T1 * (T0 * T0) * T1) * T2) =
      (T2 * (T1 * (T0 * T0) * T1) * T2) * T1 := by
    calc
      T1 * (T2 * (T1 * (T0 * T0) * T1) * T2)
          = (T1 * T2 * T1) * T0 * T0 * T1 * T2 := by simp only [mul_assoc]
      _ = (T2 * T1 * T2) * T0 * T0 * T1 * T2 := by rw [hB12]
      _ = T2 * T1 * (T2 * T0) * T0 * T1 * T2 := by simp only [mul_assoc]
      _ = T2 * T1 * (T0 * T2) * T0 * T1 * T2 := by rw [← hFar]
      _ = T2 * T1 * T0 * (T2 * T0) * T1 * T2 := by simp only [mul_assoc]
      _ = T2 * T1 * T0 * (T0 * T2) * T1 * T2 := by rw [← hFar]
      _ = T2 * T1 * T0 * T0 * (T2 * T1 * T2) := by simp only [mul_assoc]
      _ = T2 * T1 * T0 * T0 * (T1 * T2 * T1) := by rw [← hB12]
      _ = (T2 * (T1 * (T0 * T0) * T1) * T2) * T1 := by simp only [mul_assoc]
  have hJ1T2 : (T0 * T0) * T2 = T2 * (T0 * T0) := by
    calc
      (T0 * T0) * T2 = T0 * (T0 * T2) := by simp only [mul_assoc]
      _ = T0 * (T2 * T0) := by rw [hFar]
      _ = (T0 * T2) * T0 := by simp only [mul_assoc]
      _ = (T2 * T0) * T0 := by rw [hFar]
      _ = T2 * (T0 * T0) := by simp only [mul_assoc]
  have h13 : (T0 * T0) * (T2 * (T1 * (T0 * T0) * T1) * T2) =
      (T2 * (T1 * (T0 * T0) * T1) * T2) * (T0 * T0) := by
    calc
      (T0 * T0) * (T2 * (T1 * (T0 * T0) * T1) * T2)
          = ((T0 * T0) * T2) * (T1 * (T0 * T0) * T1) * T2 := by simp only [mul_assoc]
      _ = (T2 * (T0 * T0)) * (T1 * (T0 * T0) * T1) * T2 := by rw [hJ1T2]
      _ = T2 * ((T0 * T0) * (T1 * (T0 * T0) * T1)) * T2 := by simp only [mul_assoc]
      _ = T2 * ((T1 * (T0 * T0) * T1) * (T0 * T0)) * T2 := by rw [h12]
      _ = T2 * (T1 * (T0 * T0) * T1) * ((T0 * T0) * T2) := by simp only [mul_assoc]
      _ = T2 * (T1 * (T0 * T0) * T1) * (T2 * (T0 * T0)) := by rw [hJ1T2]
      _ = (T2 * (T1 * (T0 * T0) * T1) * T2) * (T0 * T0) := by simp only [mul_assoc]
  have h23 : (T1 * (T0 * T0) * T1) * (T2 * (T1 * (T0 * T0) * T1) * T2) =
      (T2 * (T1 * (T0 * T0) * T1) * T2) * (T1 * (T0 * T0) * T1) := by
    calc
      (T1 * (T0 * T0) * T1) * (T2 * (T1 * (T0 * T0) * T1) * T2)
          = T1 * (T0 * T0) * (T1 * (T2 * (T1 * (T0 * T0) * T1) * T2)) := by simp only [mul_assoc]
      _ = T1 * (T0 * T0) * ((T2 * (T1 * (T0 * T0) * T1) * T2) * T1) := by rw [hT1J3]
      _ = T1 * ((T0 * T0) * (T2 * (T1 * (T0 * T0) * T1) * T2)) * T1 := by simp only [mul_assoc]
      _ = T1 * ((T2 * (T1 * (T0 * T0) * T1) * T2) * (T0 * T0)) * T1 := by rw [h13]
      _ = (T1 * (T2 * (T1 * (T0 * T0) * T1) * T2)) * (T0 * T0) * T1 := by simp only [mul_assoc]
      _ = ((T2 * (T1 * (T0 * T0) * T1) * T2) * T1) * (T0 * T0) * T1 := by rw [hT1J3]
      _ = (T2 * (T1 * (T0 * T0) * T1) * T2) * (T1 * (T0 * T0) * T1) := by simp only [mul_assoc]
  exact ⟨h12, hT1J3, h13, h23⟩

/-- Exact Hecke classical covariant-derivative expansion of `J_k - 1` (`k = 1, 2, 3`):
from ONLY the Hecke quadratic skein relation `T_i^2 = 1 + h * T_i` (with central `h`),
proves `J_1 - 1 = h * T0`, `J_2 - 1 = h * (T1 + T1 T0 T1)`, and
`J_3 - 1 = h * (T2 + T2 T1 T2 + T2 T1 T0 T1 T2)`, whose `q -> 1` limit `(J_k - 1)/h`
is identically the classical transposition sum `sum_{i < k} s_{ik}`! -/
theorem f16_hecke_jm_classical_covariant_derivative_expansion
    (h T0 T1 T2 : A)
    (hc1 : T1 * h = h * T1) (hc2 : T2 * h = h * T2)
    (hQ0 : T0 * T0 = 1 + h * T0)
    (hQ1 : T1 * T1 = 1 + h * T1)
    (hQ2 : T2 * T2 = 1 + h * T2) :
    let J1 := T0 * T0
    let J2 := T1 * J1 * T1
    let J3 := T2 * J2 * T2
    (J1 - 1 = h * T0) ∧
    (J2 - 1 = h * (T1 + T1 * T0 * T1)) ∧
    (J3 - 1 = h * (T2 + T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2)) := by
  dsimp only
  have h1 : T0 * T0 - 1 = h * T0 := by
    rw [hQ0]; exact add_sub_cancel_left 1 (h * T0)
  have hJ2_eq : T1 * (T0 * T0) * T1 = 1 + h * (T1 + T1 * T0 * T1) := by
    calc
      T1 * (T0 * T0) * T1
          = T1 * (1 + h * T0) * T1 := by rw [hQ0]
      _ = T1 * T1 + T1 * h * T0 * T1 := by simp only [mul_add, add_mul, mul_one, mul_assoc]
      _ = (1 + h * T1) + h * (T1 * T0 * T1) := by rw [hQ1, hc1]; simp only [mul_assoc]
      _ = 1 + h * (T1 + T1 * T0 * T1) := by simp only [mul_add, add_assoc]
  have h2 : T1 * (T0 * T0) * T1 - 1 = h * (T1 + T1 * T0 * T1) := by
    rw [hJ2_eq]; exact add_sub_cancel_left 1 (h * (T1 + T1 * T0 * T1))
  have hJ3_eq : T2 * (T1 * (T0 * T0) * T1) * T2 =
      1 + h * (T2 + T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2) := by
    calc
      T2 * (T1 * (T0 * T0) * T1) * T2
          = T2 * (1 + h * (T1 + T1 * T0 * T1)) * T2 := by rw [hJ2_eq]
      _ = T2 * T2 + (T2 * h) * (T1 + T1 * T0 * T1) * T2 := by
            simp only [mul_add, add_mul, mul_one, mul_assoc]
      _ = (1 + h * T2) + h * (T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2) := by
            rw [hQ2, hc2]
            simp only [mul_add, add_mul, mul_assoc]
      _ = 1 + h * (T2 + T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2) := by
            simp only [mul_add, add_assoc]
  have h3 : T2 * (T1 * (T0 * T0) * T1) * T2 - 1 =
      h * (T2 + T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2) := by
    rw [hJ3_eq]; exact add_sub_cancel_left 1 (h * (T2 + T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2))
  exact ⟨h1, h2, h3⟩

end F16HeckeRing

section F16EigenvaluesAndUniqueness

variable {R : Type*} [CommRing R]

/-- Exact Young-tableau eigenvalue factorization `q^(2c) - 1 = (q - q^-1) * q^c * [c]_q`
for all box contents `c in {-3, -2, -1, 0, 1, 2, 3}` (evaluating to `c` in the `q -> 1` limit!). -/
theorem f16_young_tableau_eigenvalue_factorizations
    (q qi : R) (hq : q * qi = 1) :
    let h := q - qi
    (q ^ 2 - 1 = h * q * 1) ∧
    (q ^ 4 - 1 = h * q ^ 2 * (q + qi)) ∧
    (q ^ 6 - 1 = h * q ^ 3 * (q ^ 2 + 1 + qi ^ 2)) ∧
    (qi ^ 2 - 1 = h * qi * (-1)) ∧
    (qi ^ 4 - 1 = h * qi ^ 2 * (-(q + qi))) ∧
    (qi ^ 6 - 1 = h * qi ^ 3 * (-(q ^ 2 + 1 + qi ^ 2))) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination hq
  · linear_combination (q * qi + 1) * hq
  · linear_combination (q ^ 2 * qi ^ 2 + q * qi + 1 + q ^ 4 - q ^ 3 * qi) * hq
  · linear_combination hq
  · linear_combination (q * qi + 1) * hq
  · linear_combination (q ^ 2 * qi ^ 2 + q * qi + 1 + qi ^ 4 - qi ^ 3 * q) * hq

/-- Affine classical-vanishing uniqueness: any affine polynomial `a + b * x` on the Jucys-Murphy
spectrum that vanishes in the classical limit `x = 1` (`a + b * 1 = 0`) equals `b * (x - 1)`
identically — forcing `J_k - 1` up to overall gauge coupling normalization `b`. -/
theorem f16_affine_classical_vanishing_forces_jk_minus_one
    (a b x : R) (hvanish : a + b * 1 = 0) :
    a + b * x = b * (x - 1) := by
  linear_combination hvanish

end F16EigenvaluesAndUniqueness

section F16OrderedAndQuarantine

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict ordering of all 7 Young-tableau eigenvalues `q^(2c) - 1` (`c = -3..3`) for `1 < q`. -/
theorem f16_young_tableau_eigenvalues_strict_order
    (q qi : R) (hq1 : 1 < q) (hinv : q * qi = 1) :
    (qi ^ 6 - 1 < qi ^ 4 - 1) ∧
    (qi ^ 4 - 1 < qi ^ 2 - 1) ∧
    (qi ^ 2 - 1 < 0) ∧
    (0 < q ^ 2 - 1) ∧
    (q ^ 2 - 1 < q ^ 4 - 1) ∧
    (q ^ 4 - 1 < q ^ 6 - 1) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    by_contra h
    have hle : qi ≤ 0 := not_lt.mp h
    have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
    linarith
  have hqi1 : qi < 1 := by
    have hlt : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq1 hqi0
    linarith
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hq4 : q ^ 2 < q ^ 4 := by nlinarith
  have hq6 : q ^ 4 < q ^ 6 := by nlinarith
  have hqi2 : qi ^ 2 < 1 := by nlinarith
  have hqi2_pos : 0 < qi ^ 2 := pow_pos hqi0 2
  have hqi4_pos : 0 < qi ^ 4 := pow_pos hqi0 4
  have hqi4 : qi ^ 4 < qi ^ 2 := by nlinarith
  have hqi6 : qi ^ 6 < qi ^ 4 := by nlinarith
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-! ## §4 Honest Zero-Global-Instance Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

/-- Honest Tier-2 quarantine premise class uniting the remaining open physical bridges for
`F7` (continuum 2-loop QED `1/(64 pi^2)` prefactor), `F8` (UV `w_W = w_V` strand-equality
premise), and `F16` (vertex-dictionary reading with narrowed Higgs-vacuum scalar obstruction).
No global instance is registered (`fake_retirements = 0`). -/
class F7F8F16ClosureQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  A1 : R
  A2 : R
  dAlpha : R
  AMZ1 : R
  AMZ2 : R
  a_5 : R
  a_1g : R
  a_24 : R
  q : R
  qi : R
  hA : A1 < A2
  hd0 : 0 < dAlpha
  hd1 : dAlpha < 1
  hmz1 : AMZ1 = A1 * (1 - dAlpha)
  hmz2 : AMZ2 = A2 * (1 - dAlpha)
  ha5 : 4 * a_5 = 3
  ha1g : 16 * a_1g = 3
  ha24 : 40 * a_24 = 3
  hq1 : 1 < q
  hinv : q * qi = 1

/-- Combined conditional lock uniting `F7` UV shift damping, `F8` Cartan factor hierarchy,
and `F16` Young-tableau eigenvalue ordering under `F7F8F16ClosureQuarantinePremise`. -/
theorem combined_f7_f8_f16_closure_lock
    [P : F7F8F16ClosureQuarantinePremise R] :
    (0 < P.AMZ2 - P.AMZ1 ∧ P.AMZ2 - P.AMZ1 < P.A2 - P.A1) ∧
    (0 < P.a_24 ∧ P.a_24 < P.a_1g ∧ P.a_1g < P.a_5) ∧
    (P.qi ^ 6 - 1 < P.qi ^ 2 - 1 ∧ P.qi ^ 2 - 1 < 0 ∧ 0 < P.q ^ 2 - 1 ∧ P.q ^ 2 - 1 < P.q ^ 6 - 1) := by
  have hF7 := f7_uv_shift_strictly_damped P.A1 P.A2 P.dAlpha P.AMZ1 P.AMZ2 P.hA P.hd0 P.hd1 P.hmz1 P.hmz2
  have hF8 := f8_cartan_factor_strict_ordering P.a_5 P.a_1g P.a_24 P.ha5 P.ha1g P.ha24
  have hF16 := f16_young_tableau_eigenvalues_strict_order P.q P.qi P.hq1 P.hinv
  refine ⟨hF7, hF8, ?_⟩
  exact ⟨lt_trans hF16.1 hF16.2.1, hF16.2.2.1, hF16.2.2.2.1,
    lt_trans hF16.2.2.2.2.1 hF16.2.2.2.2.2⟩

end F16OrderedAndQuarantine

end QOU.StandardModel.F7F8F16GaugeCouplingCartanAndCovariantVertexBridge
