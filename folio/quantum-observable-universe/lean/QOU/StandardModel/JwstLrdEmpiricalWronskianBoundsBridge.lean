/-
  QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge

  Pure Stage-T2 algebraic & order-theoretic foundations for empirical JWST
  Little Red Dot (LRD) multi-line 3 x 3 Wronskian Cramer inversion,
  inverse-variance weighted cohort stacking, matched normal-galaxy control
  subtraction, Paschen-series lambda^2 leverage, and all-sky monopole/dipole
  parity separation.

  Zero Field, zero Module, zero linear maps, zero sorry, zero axiom,
  zero global instances.
-/

import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge

open Finset

/-! ## Section 1: Exact Single-Grating Zero-Point Cancellation in 3 x 3 Wronskian Inversion -/

/-- Cleared `3 x 3` Vandermonde-Wronskian determinant for three emission lines with
squared-wavelength weights `(s1, s2, s3)` and `q`-elasticities `(k1, k2, k3)`. -/
def det3Wronskian {R : Type*} [CommRing R] (s1 s2 s3 k1 k2 k3 : R) : R :=
  s1 * (k2 - k3) + s2 * (k3 - k1) + s3 * (k1 - k2)

/-- Cleared Cramer numerator for `z_GR` in `z_i = z_GR + s_i A_QP - k_i u_q`. -/
def num3GR {R : Type*} [CommRing R] (s1 s2 s3 k1 k2 k3 z1 z2 z3 : R) : R :=
  z1 * (s2 * k3 - s3 * k2) + z2 * (s3 * k1 - s1 * k3) + z3 * (s1 * k2 - s2 * k1)

/-- Cleared Cramer numerator for `A_QP` in `z_i = z_GR + s_i A_QP - k_i u_q`. -/
def num3QP {R : Type*} [CommRing R] (k1 k2 k3 z1 z2 z3 : R) : R :=
  z1 * (k2 - k3) + z2 * (k3 - k1) + z3 * (k1 - k2)

/-- Cleared Cramer numerator for `u_q` in `z_i = z_GR + s_i A_QP - k_i u_q`. -/
def num3Q {R : Type*} [CommRing R] (s1 s2 s3 z1 z2 z3 : R) : R :=
  z1 * (s2 - s3) + z2 * (s3 - s1) + z3 * (s1 - s2)

/-- Theorem 1 (Single-Grating Zero-Point Cancellation Theorem):
When all three emission lines `(z1, z2, z3)` fall within a single JWST/NIRSpec grating
(such as `G395M/H + F290LP` or `G235M/H + F170LP`) and experience an arbitrary common
grating wavelength-calibration zero-point shift `dzG`:
1. Both `num3QP` (`A_QP` channel) and `num3Q` (`u_q` channel) are identically invariant.
2. `num3GR` shifts by exactly `det3Wronskian * dzG`, so `100%` of the common grating
   zero-point offset is absorbed cleanly into `z_GR` with zero leakage into `(A_QP, u_q)`.
3. For the exact 3-channel model `z_i = z_GR + s_i A_QP - k_i u_q`, shifted observations
   recover `(z_GR + dzG, A_QP, u_q)` identically. -/
theorem single_grating_zero_point_cancellation {R : Type*} [CommRing R]
    (s1 s2 s3 k1 k2 k3 z1 z2 z3 dzG : R) :
    num3QP k1 k2 k3 (z1 + dzG) (z2 + dzG) (z3 + dzG) = num3QP k1 k2 k3 z1 z2 z3 ∧
    num3Q s1 s2 s3 (z1 + dzG) (z2 + dzG) (z3 + dzG) = num3Q s1 s2 s3 z1 z2 z3 ∧
    num3GR s1 s2 s3 k1 k2 k3 (z1 + dzG) (z2 + dzG) (z3 + dzG) =
      num3GR s1 s2 s3 k1 k2 k3 z1 z2 z3 + det3Wronskian s1 s2 s3 k1 k2 k3 * dzG := by
  unfold num3QP num3Q num3GR det3Wronskian
  refine ⟨by ring, by ring, by ring⟩

/-- Theorem 2 (Shifted Exact Cramer Recovery on a Single Grating):
Under a common grating zero-point offset `dzG`, the cleared Cramer equations recover
`det3 * (z_GR + dzG)`, `det3 * A_QP`, and `det3 * u_q` identically. -/
theorem single_grating_shifted_cramer_recovery {R : Type*} [CommRing R]
    (s1 s2 s3 k1 k2 k3 zGR Aqp uq dzG : R) :
    let z1 := zGR + s1 * Aqp - k1 * uq + dzG
    let z2 := zGR + s2 * Aqp - k2 * uq + dzG
    let z3 := zGR + s3 * Aqp - k3 * uq + dzG
    let d3 := det3Wronskian s1 s2 s3 k1 k2 k3
    num3GR s1 s2 s3 k1 k2 k3 z1 z2 z3 = d3 * (zGR + dzG) ∧
    num3QP k1 k2 k3 z1 z2 z3 = d3 * Aqp ∧
    num3Q s1 s2 s3 z1 z2 z3 = d3 * uq := by
  dsimp only
  unfold num3GR num3QP num3Q det3Wronskian
  refine ⟨by ring, by ring, by ring⟩

/-! ## Section 2: Paschen-Series `λ²` Leverage & `[O III]` Doublet Self-Calibration -/

/-- Theorem 3 (Paschen-`α` and Paschen-`β` vs Balmer-`α` Exact `λ²` Leverage Theorem):
Using exact integer-milli-Angstrom NIST ASD vacuum rest wavelengths
(`λ_Hβ = 4862683`, `λ_Hα = 6564614`, `λ_Paβ = 12821590`, `λ_Paα = 18756130`, all in `10⁻¹³ m`)
and exact Bohr-Rydberg ratios (`λ_Paα / λ_Hα = 20 / 7`), over any strictly ordered
commutative ring `R`:
1. `s_Paα > 8 * s_Hα` (`8.163x` single-line `λ²` leverage; exact Bohr: `400 > 8 * 49 = 392`).
2. `s_Paα - s_Paβ > 9 * (s_Hα - s_Hβ)` (`9.635x` single-grating `G395M` differential leverage).
3. `s_Paα - s_Hβ > 16 * (s_Hα - s_Hβ)` (`16.87x` full-span differential leverage).
4. `s_Paβ - s_Hα > 6 * (s_Hα - s_Hβ)` (`6.236x` `G235M` differential leverage). -/
theorem paschen_alpha_and_beta_lambda_sq_leverage_bounds {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] :
    let sHb : R := (4862683 : R) ^ 2
    let sHa : R := (6564614 : R) ^ 2
    let sPab : R := (12821590 : R) ^ 2
    let sPaa : R := (18756130 : R) ^ 2
    8 * sHa < sPaa ∧
    9 * (sHa - sHb) < sPaa - sPab ∧
    16 * (sHa - sHb) < sPaa - sHb ∧
    6 * (sHa - sHb) < sPab - sHa ∧
    (8 : R) * (7 : R) ^ 2 < (20 : R) ^ 2 := by
  dsimp only
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Theorem 4 (`[O III] 4959/5007` Internal Doublet-Spacing Systematic Control):
Because `[O III] λ4960.295` and `[O III] λ5008.240` share the same upper term (`¹D₂`)
and fine-structure elasticity `k4959 = k5007 = kO3`:
1. Both `z_GR` and `u_q` cancel identically from `z_5007 - z_4959 = (s_5007 - s_4959) * A_QP`.
2. Using exact integer-milli-Angstrom NIST ASD vacuum wavelengths,
   `40 * (s_5007 - s_4959) < s_Hα - s_Hβ`, so the doublet spacing is more than `40x`
   insensitive to `A_QP` compared to `Hα - Hβ`, isolating pure instrumental dispersion drift. -/
theorem oiii_doublet_internal_calibration_control {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (s4959 s5007 kO3 zGR Aqp uq : R) :
    let z4959 := zGR + s4959 * Aqp - kO3 * uq
    let z5007 := zGR + s5007 * Aqp - kO3 * uq
    z5007 - z4959 = (s5007 - s4959) * Aqp ∧
    (40 : R) * ((5008240 : R) ^ 2 - (4960295 : R) ^ 2) <
      (6564614 : R) ^ 2 - (4862683 : R) ^ 2 := by
  dsimp only
  refine ⟨by ring, by norm_num⟩

/-! ## Section 3: Cleared Inverse-Variance Weighted (IVW) Stacking & Variance Reduction -/

/-- Theorem 5 (Two-Object Cleared IVW Estimator, Unbiasedness, Variance Reduction & `χ²` Identity):
For two independent measurements `(t1, w1)` and `(t2, w2)` with positive inverse variances
`w1 > 0, w2 > 0` and cleared stacked estimator `(w1 + w2) * tHat = w1 * t1 + w2 * t2`:
1. Exact unbiasedness: `t1 = t0 ∧ t2 = t0 → tHat = t0`.
2. Strict Fisher-information gain & cleared variance reduction: if `w1 * v1 = 1`, `w2 * v2 = 1`,
   and `(w1 + w2) * vStack = 1`, then `0 < vStack`, `vStack < v1`, and `vStack < v2`.
3. Exact cleared `χ²` decomposition for any hypothesis `c`:
   `(w1 + w2) * (w1 * (t1 - c)² + w2 * (t2 - c)²) = w1 * w2 * (t1 - t2)² + ((w1 + w2) * c - (w1 * t1 + w2 * t2))²`. -/
theorem ivw_two_point_cleared_estimator_and_variance_reduction {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (t1 t2 tHat w1 w2 v1 v2 vStack c : R)
    (hw1 : 0 < w1) (hw2 : 0 < w2)
    (hHat : (w1 + w2) * tHat = w1 * t1 + w2 * t2)
    (hv1 : w1 * v1 = 1) (hv2 : w2 * v2 = 1) (hvS : (w1 + w2) * vStack = 1) :
    (∀ t0 : R, t1 = t0 → t2 = t0 → tHat = t0) ∧
    0 < vStack ∧
    vStack < v1 ∧
    vStack < v2 ∧
    (w1 + w2) * (w1 * (t1 - c) ^ 2 + w2 * (t2 - c) ^ 2) =
      w1 * w2 * (t1 - t2) ^ 2 + ((w1 + w2) * c - (w1 * t1 + w2 * t2)) ^ 2 := by
  have hWpos : 0 < w1 + w2 := by linarith
  have hvSpos : 0 < vStack := pos_of_mul_pos_right (by linarith : 0 < (w1 + w2) * vStack) (le_of_lt hWpos)
  have hUnbiased : ∀ t0 : R, t1 = t0 → t2 = t0 → tHat = t0 := by
    intro t0 h1 h2
    have hdiff : (w1 + w2) * (tHat - t0) = 0 := by
      rw [h1, h2] at hHat
      linear_combination hHat
    have h0 := (mul_eq_zero.mp hdiff).resolve_left (ne_of_gt hWpos)
    linarith
  have hLt1 : vStack < v1 := by
    have hprod : 0 < w1 * (v1 - vStack) := by
      have hid : w1 * (v1 - vStack) = w2 * vStack := by
        linear_combination hv1 - hvS
      rw [hid]
      exact mul_pos hw2 hvSpos
    have hsub : 0 < v1 - vStack := pos_of_mul_pos_right hprod (le_of_lt hw1)
    linarith
  have hLt2 : vStack < v2 := by
    have hprod : 0 < w2 * (v2 - vStack) := by
      have hid : w2 * (v2 - vStack) = w1 * vStack := by
        linear_combination hv2 - hvS
      rw [hid]
      exact mul_pos hw1 hvSpos
    have hsub : 0 < v2 - vStack := pos_of_mul_pos_right hprod (le_of_lt hw2)
    linarith
  exact ⟨hUnbiased, hvSpos, hLt1, hLt2, by ring⟩

/-- Theorem 6 (General `N`-Object `Finset` Cleared IVW Orthogonal `χ²` Decomposition):
For any finite cohort `S` of objects with weights `w : ι → R` and measurements `t : ι → R`,
letting `W = ∑ i ∈ S, w i`, whenever `W * tHat = ∑ i ∈ S, w i * t i`:
1. The weighted residual sum vanishes identically: `∑ i ∈ S, w i * (t i - tHat) = 0`.
2. For any test parameter `c ∈ R`, the total weighted squared residual satisfies the exact
   orthogonal Pythagorean `χ²` identity:
   `∑ i ∈ S, w i * (t i - c)² = ∑ i ∈ S, w i * (t i - tHat)² + W * (tHat - c)²`. -/
theorem ivw_finset_chi2_orthogonal_decomposition {ι R : Type*} [CommRing R]
    (S : Finset ι) (w t : ι → R) (tHat c : R)
    (hHat : (∑ i ∈ S, w i) * tHat = ∑ i ∈ S, w i * t i) :
    (∑ i ∈ S, w i * (t i - tHat) = 0) ∧
    (∑ i ∈ S, w i * (t i - c) ^ 2 =
      (∑ i ∈ S, w i * (t i - tHat) ^ 2) + (∑ i ∈ S, w i) * (tHat - c) ^ 2) := by
  have hResZero : ∑ i ∈ S, w i * (t i - tHat) = 0 := by
    have hsplit : ∑ i ∈ S, w i * (t i - tHat) =
        (∑ i ∈ S, w i * t i) - (∑ i ∈ S, w i) * tHat := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    rw [hsplit, hHat]
    ring
  have hChi2 : ∑ i ∈ S, w i * (t i - c) ^ 2 =
      (∑ i ∈ S, w i * (t i - tHat) ^ 2) + (∑ i ∈ S, w i) * (tHat - c) ^ 2 := by
    have hexp : ∑ i ∈ S, w i * (t i - c) ^ 2 =
        (∑ i ∈ S, w i * (t i - tHat) ^ 2) +
        2 * (tHat - c) * (∑ i ∈ S, w i * (t i - tHat)) +
        (∑ i ∈ S, w i) * (tHat - c) ^ 2 := by
      rw [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    rw [hexp, hResZero]
    ring
  exact ⟨hResZero, hChi2⟩

/-- Theorem 7 (Monotonic Population Scaling Variance Reduction):
Adding any new positive-weight object (`wNew > 0`) to a positive-weight cohort (`W > 0`)
strictly reduces the stacked variance: if `W * vOld = 1` and `(W + wNew) * vNew = 1`, then
`0 < vNew < vOld`. -/
theorem population_scaling_strict_variance_reduction {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (W wNew vOld vNew : R)
    (hW : 0 < W) (hwNew : 0 < wNew)
    (hvOld : W * vOld = 1) (hvNew : (W + wNew) * vNew = 1) :
    0 < vNew ∧ vNew < vOld := by
  have hSum : 0 < W + wNew := by linarith
  have hvNewPos : 0 < vNew := pos_of_mul_pos_right (by linarith : 0 < (W + wNew) * vNew) (le_of_lt hSum)
  have hprod : 0 < W * (vOld - vNew) := by
    have hid : W * (vOld - vNew) = wNew * vNew := by
      linear_combination hvOld - hvNew
    rw [hid]
    exact mul_pos hwNew hvNewPos
  have hdiff : 0 < vOld - vNew := pos_of_mul_pos_right hprod (le_of_lt hW)
  exact ⟨hvNewPos, by linarith⟩

/-! ## Section 4: Matched Control-Group Cancellation & All-Sky Monopole/Dipole Parity Separation -/

/-- Theorem 8 (Matched Normal-Galaxy Control-Group Differential Systematic Cancellation):
When both the LRD cohort and a grating/redshift-matched normal-galaxy control cohort share
a common residual instrumental wavelength-calibration drift `(dA_inst, du_inst)`, the
control-subtracted differential `(A_LRD - A_ctrl, u_LRD - u_ctrl)` cancels the instrumental
drift identically and recovers pure physical `(A_phys, u_phys)`. -/
theorem matched_control_differential_systematic_cancellation {R : Type*} [CommRing R]
    (Aphys uphys dAinst duinst : R) :
    let Alrd := Aphys + dAinst
    let Actrl := dAinst
    let ulrd := uphys + duinst
    let uctrl := duinst
    (Alrd - Actrl = Aphys) ∧ (ulrd - uctrl = uphys) := by
  dsimp only
  exact ⟨by ring, by ring⟩

/-- Linear monopole + dipole sky model `m + dx * nx + dy * ny + dz * nz`. -/
def skyMonopoleDipole {R : Type*} [CommRing R] (m dx dy dz nx ny nz : R) : R :=
  m + dx * nx + dy * ny + dz * nz

/-- Theorem 9 (Antipodal Monopole–Dipole Parity Separation Theorem):
For any sky direction `n = (nx, ny, nz)` and its antipode `-n = (-nx, -ny, -nz)`:
1. The even-parity sum `f(+n) + f(-n) = 2 * m` isolates the isotropic monopole `m` with
   exact cancellation of any 3D cosmic dipole `(dx, dy, dz)`.
2. The odd-parity difference `f(+n) - f(-n) = 2 * (dx * nx + dy * ny + dz * nz)` isolates
   the dipole projection along `n` with exact cancellation of any isotropic monopole `m`. -/
theorem antipodal_monopole_dipole_parity_separation {R : Type*} [CommRing R]
    (m dx dy dz nx ny nz : R) :
    skyMonopoleDipole m dx dy dz nx ny nz + skyMonopoleDipole m dx dy dz (-nx) (-ny) (-nz) =
      2 * m ∧
    skyMonopoleDipole m dx dy dz nx ny nz - skyMonopoleDipole m dx dy dz (-nx) (-ny) (-nz) =
      2 * (dx * nx + dy * ny + dz * nz) := by
  unfold skyMonopoleDipole
  exact ⟨by ring, by ring⟩

/-! ## Section 5: Conditional Premise Class, Constructive Non-Vacuity & Master Capstone -/

/-- Conditional `§3b-cond` Stage-T2 premise bundle for the empirical JWST LRD bounds harness
(zero global instances; passed explicitly where needed). -/
class JwstLrdEmpiricalBoundsPremise (R : Type*) [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] where
  s1 : R
  s2 : R
  s3 : R
  k1 : R
  k2 : R
  k3 : R
  zGR : R
  Aqp : R
  uq : R
  dzG : R
  W : R
  wNew : R
  vOld : R
  vNew : R
  hW : 0 < W
  hwNew : 0 < wNew
  hvOld : W * vOld = 1
  hvNew : (W + wNew) * vNew = 1

/-- Theorem 10 (Constructive Non-Vacuity of `JwstLrdEmpiricalBoundsPremise`):
In any commutative strictly ordered ring `R` containing `1/2` (e.g. `ℤ[1/2]`, `ℚ`, `ℝ`),
every hypothesis of `JwstLrdEmpiricalBoundsPremise R` is simultaneously satisfiable. -/
theorem jwst_lrd_empirical_bounds_premise_nonvacuous {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (inv2 : R) (h2 : 2 * inv2 = 1) :
    Nonempty (JwstLrdEmpiricalBoundsPremise R) := by
  exact ⟨{
    s1 := 10
    s2 := 6
    s3 := 5
    k1 := -14
    k2 := 10
    k3 := -14
    zGR := 5
    Aqp := 0
    uq := 0
    dzG := 1
    W := 1
    wNew := 1
    vOld := 1
    vNew := inv2
    hW := by norm_num
    hwNew := by norm_num
    hvOld := by norm_num
    hvNew := by linear_combination h2
  }⟩

/-- Theorem 11 (Master Capstone — Empirical JWST LRD 3 x 3 Wronskian Bounds Architecture):
Unifies in one theorem:
1. Exact single-grating zero-point cancellation (`dzG` drops out of `A_QP` & `u_q`),
2. Exact Paschen-`α` (`> 8x` `λ²`) & `Paα - Paβ` (`> 9x` baseline) leverage bounds,
3. Exact `[O III] 4959/5007` internal doublet `> 40x` insensitivity control,
4. Strict monotonic variance reduction when scaling the cohort (`N -> N + 1`),
5. Exact matched control-group instrumental drift cancellation, and
6. Exact antipodal monopole–dipole parity separation. -/
theorem jwst_lrd_empirical_wronskian_master_capstone {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    [P : JwstLrdEmpiricalBoundsPremise R]
    (dAinst duinst m dx dy dz nx ny nz : R) :
    let z1 := P.zGR + P.s1 * P.Aqp - P.k1 * P.uq + P.dzG
    let z2 := P.zGR + P.s2 * P.Aqp - P.k2 * P.uq + P.dzG
    let z3 := P.zGR + P.s3 * P.Aqp - P.k3 * P.uq + P.dzG
    let d3 := det3Wronskian P.s1 P.s2 P.s3 P.k1 P.k2 P.k3
    num3QP P.k1 P.k2 P.k3 z1 z2 z3 = d3 * P.Aqp ∧
    num3Q P.s1 P.s2 P.s3 z1 z2 z3 = d3 * P.uq ∧
    (8 : R) * (6564614 : R) ^ 2 < (18756130 : R) ^ 2 ∧
    (40 : R) * ((5008240 : R) ^ 2 - (4960295 : R) ^ 2) <
      (6564614 : R) ^ 2 - (4862683 : R) ^ 2 ∧
    0 < P.vNew ∧ P.vNew < P.vOld ∧
    ((P.Aqp + dAinst) - dAinst = P.Aqp) ∧
    ((P.uq + duinst) - duinst = P.uq) ∧
    skyMonopoleDipole m dx dy dz nx ny nz + skyMonopoleDipole m dx dy dz (-nx) (-ny) (-nz) =
      2 * m := by
  dsimp only
  have hCram := single_grating_shifted_cramer_recovery P.s1 P.s2 P.s3 P.k1 P.k2 P.k3 P.zGR P.Aqp P.uq P.dzG
  have hPasch := paschen_alpha_and_beta_lambda_sq_leverage_bounds (R := R)
  have hO3 := oiii_doublet_internal_calibration_control (R := R) P.s1 P.s2 P.k2 P.zGR P.Aqp P.uq
  have hVar := population_scaling_strict_variance_reduction P.W P.wNew P.vOld P.vNew
    P.hW P.hwNew P.hvOld P.hvNew
  have hCtrl := matched_control_differential_systematic_cancellation P.Aqp P.uq dAinst duinst
  have hSky := antipodal_monopole_dipole_parity_separation m dx dy dz nx ny nz
  exact ⟨hCram.2.1, hCram.2.2, hPasch.1, hO3.2, hVar.1, hVar.2, hCtrl.1, hCtrl.2, hSky.1⟩

end QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge
