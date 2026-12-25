/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-17: Buchdahl `C < 4/9` Compactness Ceiling, Keplerian Millisecond-Pulsar Spin Limit & Hartle–Thorne / `I-Love-Q` Bridge

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`buchdahl_kepler_spin_and_i_love_q_probe.py`:

1. **§1 — Exact Schwarzschild & Buchdahl Compactness Ceiling (`0 < C < 4/9 < 1/2`):**
   - Pure polynomial clearing of the Buchdahl central-pressure divergence denominator
     `3 √(1 - 2 C) - 1 > 0 <-> 9 C < 4` (with `s² = 1 - 2 C`, `0 ≤ s`).
   - Proves `9 C < 4 -> 2 C < 1`, strict hierarchy `0 < 18 C < 8 < 9`, and surface lapse
     bound `1 < 9 (1 - 2 C)`.

2. **§2 — Exact Gravitational Surface Redshift Bound (`z_s < 2`):**
   - From `(1 + z_s)² (1 - 2 C) = 1` with `0 ≤ z_s`, proves `z_s < 2 <-> 9 C < 4`,
     exact boundary value `z_s = 2` at `9 C = 4`, strict positivity for `C > 0`, and
     strict monotonicity in compactness `C`.

3. **§3 — Exact Keplerian Mass-Shedding Spin-Radius Inversion (`(2π f_K)² R³ = C_K² G M`):**
   - Proves that any observed pulsar spin `f_obs ≤ f_K` imposes the exact upper radius bound
     `(2π f_obs)² R³ ≤ C_K² G M` (strict for `f_obs < f_K`), strict antitonicity of `f_K` in `R`,
     and strict monotonicity of `f_K` in `M`.

4. **§4 — Exact Hartle–Thorne Surface Inertia, Newtonian `Ī_N = (2/5) C⁻²` & GR Boost:**
   - Proves exact Hartle–Thorne surface relation `(6 + 2 w_R) (I / R³) = w_R` implies
     `0 < I / R³ < 1/2` (strictly below the Kerr bound) and `0 < Ī`.
   - Proves exact Newtonian scaling `5 Ī_N C² = 2`, strict antitonicity of `Ī_N` in `C`,
     and strict GR frame-dragging enhancement `I_N < I_GR` for positive compactness boost.

-- Ref: [buchdahl1959] H. A. Buchdahl, Phys. Rev. 116 (1959) 1027–1034
-- Ref: [hartle1967] J. B. Hartle, Astrophys. J. 150 (1967) 1005–1029
-- Ref: [lattimer2004] J. M. Lattimer, M. Prakash, Science 304 (2004) 536–542
-- Ref: [lattimer2005] J. M. Lattimer, B. F. Schutz, Astrophys. J. 629 (2005) 979–984
-- Ref: [hessels2006] J. W. T. Hessels et al. (PSR J1748-2446ad), Science 311 (2006) 1901–1904
-- Ref: [haensel2009] P. Haensel, J. L. Zdunik, M. Bejger, J. M. Lattimer, Astron. Astrophys. 502 (2009) 605
-- Ref: [yagi2013] K. Yagi, N. Yunes, Science 341 (2013) 365–368; Phys. Rep. 681 (2017) 1–72
-- Ref: [kramer2021] M. Kramer et al. (Double Pulsar PSR J0737-3039A), Phys. Rev. X 11 (2021) 041050
-/

set_option autoImplicit false

namespace QOU.Nuclear.BuchdahlKeplerSpinAndILoveQBridge

/-! ## §1. Exact Schwarzschild & Buchdahl Compactness Ceiling (`0 < C < 4/9 < 1/2`) -/

section BuchdahlOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem sq_lt_sq_iff_of_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a ^ 2 < b ^ 2 ↔ a < b := by
  constructor
  · intro hsq
    by_contra hnot
    have hle : b ≤ a := not_lt.mp hnot
    have hdiff : a ^ 2 - b ^ 2 = (a - b) * (a + b) := by ring
    have hnn : (0 : R) ≤ (a - b) * (a + b) := mul_nonneg (sub_nonneg.mpr hle) (by linarith)
    linarith
  · intro hlt
    have hdiff : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
    have hp : (0 : R) < (b - a) * (b + a) := mul_pos (sub_pos.mpr hlt) (by linarith)
    linarith

private theorem cube_lt_cube_of_pos {a b : R} (ha : 0 < a) (hlt : a < b) :
    a ^ 3 < b ^ 3 := by
  have hb : (0 : R) < b := lt_trans ha hlt
  have hdiff : b ^ 3 - a ^ 3 = (b - a) * (b ^ 2 + b * a + a ^ 2) := by ring
  have h1 : (0 : R) < b ^ 2 := pow_pos hb 2
  have h2 : (0 : R) < b * a := mul_pos hb ha
  have h3 : (0 : R) < a ^ 2 := pow_pos ha 2
  have hp : (0 : R) < (b - a) * (b ^ 2 + b * a + a ^ 2) := mul_pos (sub_pos.mpr hlt) (by linarith)
  linarith

/-- **Flagship Buchdahl Polynomial Compactness Theorem (`3 √(1 - 2 C) - 1 > 0 <-> 9 C < 4`):**
Clearing the Buchdahl central-pressure divergence denominator purely algebraically with
`s² = 1 - 2 C` (`0 ≤ s`), positivity `1 < 3 s` is equivalent to `9 C < 4` (`C < 4/9`). -/
theorem buchdahl_denominator_pos_iff_nine_c_lt_four (c s : R)
    (hs : 0 ≤ s) (hSq : s ^ 2 = 1 - 2 * c) :
    1 < 3 * s ↔ 9 * c < 4 := by
  have h3s : (0 : R) ≤ 3 * s := by linarith
  have h1 : (1 : R) < 3 * s ↔ (1 : R) ^ 2 < (3 * s) ^ 2 :=
    (sq_lt_sq_iff_of_nonneg (by norm_num) h3s).symm
  rw [h1]
  have hid : (3 * s) ^ 2 = 9 * s ^ 2 := by ring
  rw [hid, hSq]
  constructor <;> intro h <;> linarith

/-- Every Buchdahl-admissible star (`9 C < 4`) strictly lies outside its Schwarzschild horizon (`2 C < 1`). -/
theorem buchdahl_implies_sub_schwarzschild (c : R) (hB : 9 * c < 4) :
    2 * c < 1 := by
  linarith

/-- Strict cleared compactness hierarchy `0 < C < 4/9 < 1/2` (`0 < 18 C < 8 < 9`). -/
theorem buchdahl_strict_compactness_hierarchy (c : R) (hc : 0 < c) (hB : 9 * c < 4) :
    0 < 18 * c ∧ 18 * c < 8 ∧ (8 : R) < 9 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Exact surface metric lapse lower bound at the Buchdahl limit (`9 C < 4 -> 1 < 9 (1 - 2 C)`). -/
theorem buchdahl_lapse_lower_bound (c : R) (hB : 9 * c < 4) :
    1 < 9 * (1 - 2 * c) := by
  linarith

/-! ## §2. Exact Gravitational Surface Redshift Bound (`z_s < 2 <-> 9 C < 4`) -/

/-- **Flagship Buchdahl Maximum Redshift Theorem (`z_s < 2 <-> 9 C < 4`):**
From `(1 + z_s)² (1 - 2 C) = 1` with `0 ≤ z_s` and `0 < 1 - 2 C`, the surface gravitational
redshift obeys `z_s < 2` iff the star respects the Buchdahl compactness limit `C < 4/9`. -/
theorem surface_redshift_lt_two_iff_buchdahl (c z : R)
    (hz : 0 ≤ z) (hLapse : 0 < 1 - 2 * c)
    (hRed : (1 + z) ^ 2 * (1 - 2 * c) = 1) :
    z < 2 ↔ 9 * c < 4 := by
  have h1z : (0 : R) ≤ 1 + z := by linarith
  have hsq : z < 2 ↔ (1 + z) ^ 2 < (3 : R) ^ 2 := by
    have hlin : z < 2 ↔ 1 + z < 3 := by constructor <;> intro h <;> linarith
    rw [hlin]
    exact (sq_lt_sq_iff_of_nonneg h1z (by norm_num)).symm
  rw [hsq]
  have hmul : (1 + z) ^ 2 < 9 ↔ (1 + z) ^ 2 * (1 - 2 * c) < 9 * (1 - 2 * c) := by
    constructor
    · intro hlt
      exact mul_lt_mul_of_pos_right hlt hLapse
    · intro hlt
      by_contra hnot
      have hle : 9 ≤ (1 + z) ^ 2 := not_lt.mp hnot
      have hge : 9 * (1 - 2 * c) ≤ (1 + z) ^ 2 * (1 - 2 * c) :=
        mul_le_mul_of_nonneg_right hle (le_of_lt hLapse)
      linarith
  have h9eq : (3 : R) ^ 2 = 9 := by norm_num
  rw [h9eq, hmul, hRed]
  constructor <;> intro h <;> linarith

/-- Exact Buchdahl boundary redshift: when `9 C = 4`, `(1 + z_s)² (1 - 2 C) = 1` with `0 ≤ z_s`
forces `z_s = 2` identically. -/
theorem surface_redshift_eq_two_at_buchdahl (c z : R)
    (hz : 0 ≤ z) (hB : 9 * c = 4) (hRed : (1 + z) ^ 2 * (1 - 2 * c) = 1) :
    z = 2 := by
  have hsq : (1 + z) ^ 2 = 9 := by
    have h1 : 9 * ((1 + z) ^ 2 * (1 - 2 * c)) = 9 := by rw [hRed]; ring
    have h2 : 9 * (1 - 2 * c) = 1 := by linarith
    have h3 : 9 * ((1 + z) ^ 2 * (1 - 2 * c)) = (1 + z) ^ 2 * (9 * (1 - 2 * c)) := by ring
    rw [h3, h2] at h1
    linarith
  have hfac : (z - 2) * (z + 4) = 0 := by
    have : (1 + z) ^ 2 - 9 = (z - 2) * (z + 4) := by ring
    linarith
  rcases mul_eq_zero.mp hfac with h0 | h0
  · exact sub_eq_zero.mp h0
  · linarith

/-- Strict positivity of gravitational redshift for any compact star (`0 < C < 1/2`). -/
theorem surface_redshift_pos_of_pos_compactness (c z : R)
    (hc : 0 < c) (hLapse : 0 < 1 - 2 * c) (hz : 0 ≤ z)
    (hRed : (1 + z) ^ 2 * (1 - 2 * c) = 1) :
    0 < z := by
  have hgt : (1 : R) < (1 + z) ^ 2 := by
    by_contra hnot
    have hle : (1 + z) ^ 2 ≤ 1 := not_lt.mp hnot
    have hmul : (1 + z) ^ 2 * (1 - 2 * c) ≤ 1 * (1 - 2 * c) :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hLapse)
    linarith
  have h1sq : (1 : R) ^ 2 < (1 + z) ^ 2 := by norm_num; exact hgt
  have h1lt : (1 : R) < 1 + z := (sq_lt_sq_iff_of_nonneg (by norm_num) (by linarith)).mp h1sq
  linarith

/-- Strict monotonicity of gravitational redshift in compactness (`0 < C_1 < C_2 < 1/2 -> z_1 < z_2`). -/
theorem surface_redshift_strict_monotone_in_compactness (c1 c2 z1 z2 : R)
    (hLt : c1 < c2) (hL2 : 0 < 1 - 2 * c2) (hz1 : 0 ≤ z1) (hz2 : 0 ≤ z2)
    (hR1 : (1 + z1) ^ 2 * (1 - 2 * c1) = 1)
    (hR2 : (1 + z2) ^ 2 * (1 - 2 * c2) = 1) :
    z1 < z2 := by
  have hL1 : 1 - 2 * c2 < 1 - 2 * c1 := by linarith
  have h1z1pos : (0 : R) < (1 + z1) ^ 2 := pow_pos (by linarith) 2
  have hcmp : (1 + z1) ^ 2 * (1 - 2 * c2) < (1 + z2) ^ 2 * (1 - 2 * c2) := by
    have hmul : (1 + z1) ^ 2 * (1 - 2 * c2) < (1 + z1) ^ 2 * (1 - 2 * c1) :=
      mul_lt_mul_of_pos_left hL1 h1z1pos
    linarith
  have hsq : (1 + z1) ^ 2 < (1 + z2) ^ 2 := by
    by_contra hnot
    have hle : (1 + z2) ^ 2 ≤ (1 + z1) ^ 2 := not_lt.mp hnot
    have hge : (1 + z2) ^ 2 * (1 - 2 * c2) ≤ (1 + z1) ^ 2 * (1 - 2 * c2) :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hL2)
    linarith
  have hlin : 1 + z1 < 1 + z2 := (sq_lt_sq_iff_of_nonneg (by linarith) (by linarith)).mp hsq
  linarith

/-! ## §3. Exact Keplerian Mass-Shedding Spin-Radius Inversion (`(2π f_K)² R³ = C_K² G M`) -/

/-- **Keplerian Millisecond-Pulsar Radius Ceiling:**
Any observed pulsar spin `0 < f_obs ≤ f_K` imposes the exact upper bound
`(2π f_obs)² R³ ≤ C_K² G M` (strict when `f_obs < f_K`). -/
theorem kepler_radius_upper_bound_from_spin (twopi fObs fK r cK gm : R)
    (hPi : 0 < twopi) (hObs : 0 < fObs) (hLe : fObs ≤ fK) (hR : 0 < r)
    (hKep : (twopi * fK) ^ 2 * r ^ 3 = cK ^ 2 * gm) :
    (twopi * fObs) ^ 2 * r ^ 3 ≤ cK ^ 2 * gm := by
  have h1 : twopi * fObs ≤ twopi * fK := mul_le_mul_of_nonneg_left hLe (le_of_lt hPi)
  have h1nn : (0 : R) ≤ twopi * fObs := le_of_lt (mul_pos hPi hObs)
  have hsq : (twopi * fObs) ^ 2 ≤ (twopi * fK) ^ 2 := by
    rcases lt_or_eq_of_le h1 with hlt | heq
    · exact le_of_lt ((sq_lt_sq_iff_of_nonneg h1nn (le_of_lt (lt_of_le_of_lt h1nn hlt))).mpr hlt)
    · rw [heq]
  have hr3 : (0 : R) < r ^ 3 := pow_pos hR 3
  have hmul : (twopi * fObs) ^ 2 * r ^ 3 ≤ (twopi * fK) ^ 2 * r ^ 3 :=
    mul_le_mul_of_nonneg_right hsq (le_of_lt hr3)
  linarith

/-- Strict radius ceiling when the pulsar spins strictly below mass-shedding (`f_obs < f_K`). -/
theorem kepler_radius_strict_bound_of_sub_kepler (twopi fObs fK r cK gm : R)
    (hPi : 0 < twopi) (hObs : 0 < fObs) (hLt : fObs < fK) (hR : 0 < r)
    (hKep : (twopi * fK) ^ 2 * r ^ 3 = cK ^ 2 * gm) :
    (twopi * fObs) ^ 2 * r ^ 3 < cK ^ 2 * gm := by
  have h1 : twopi * fObs < twopi * fK := mul_lt_mul_of_pos_left hLt hPi
  have h1p : (0 : R) < twopi * fObs := mul_pos hPi hObs
  have hsq : (twopi * fObs) ^ 2 < (twopi * fK) ^ 2 :=
    (sq_lt_sq_iff_of_nonneg (le_of_lt h1p) (le_of_lt (lt_trans h1p h1))).mpr h1
  have hr3 : (0 : R) < r ^ 3 := pow_pos hR 3
  have hmul : (twopi * fObs) ^ 2 * r ^ 3 < (twopi * fK) ^ 2 * r ^ 3 :=
    mul_lt_mul_of_pos_right hsq hr3
  linarith

/-- Strict antitonicity of Keplerian frequency in stellar radius (`R_1 < R_2 -> f_2 < f_1`):
more compact neutron stars support strictly higher millisecond-pulsar spin rates! -/
theorem kepler_spin_strict_antitone_in_radius (twopi f1 f2 r1 r2 cK gm : R)
    (hPi : 0 < twopi) (hf1 : 0 < f1) (hf2 : 0 < f2) (hr1 : 0 < r1) (hRLt : r1 < r2)
    (h1 : (twopi * f1) ^ 2 * r1 ^ 3 = cK ^ 2 * gm)
    (h2 : (twopi * f2) ^ 2 * r2 ^ 3 = cK ^ 2 * gm) :
    f2 < f1 := by
  have hr3lt : r1 ^ 3 < r2 ^ 3 := cube_lt_cube_of_pos hr1 hRLt
  have hf2sq : (0 : R) < (twopi * f2) ^ 2 := pow_pos (mul_pos hPi hf2) 2
  have hcmp : (twopi * f2) ^ 2 * r1 ^ 3 < (twopi * f1) ^ 2 * r1 ^ 3 := by
    have hmul : (twopi * f2) ^ 2 * r1 ^ 3 < (twopi * f2) ^ 2 * r2 ^ 3 :=
      mul_lt_mul_of_pos_left hr3lt hf2sq
    linarith
  have hr1_3 : (0 : R) < r1 ^ 3 := pow_pos hr1 3
  have hsq : (twopi * f2) ^ 2 < (twopi * f1) ^ 2 := by
    by_contra hnot
    have hle : (twopi * f1) ^ 2 ≤ (twopi * f2) ^ 2 := not_lt.mp hnot
    have hge : (twopi * f1) ^ 2 * r1 ^ 3 ≤ (twopi * f2) ^ 2 * r1 ^ 3 :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hr1_3)
    linarith
  have hlin : twopi * f2 < twopi * f1 :=
    (sq_lt_sq_iff_of_nonneg (le_of_lt (mul_pos hPi hf2)) (le_of_lt (mul_pos hPi hf1))).mp hsq
  by_contra hnot
  have hle : f1 ≤ f2 := not_lt.mp hnot
  have hge : twopi * f1 ≤ twopi * f2 := mul_le_mul_of_nonneg_left hle (le_of_lt hPi)
  linarith

/-- Strict monotonicity of Keplerian frequency in stellar mass (`M_1 < M_2 -> f_1 < f_2`). -/
theorem kepler_spin_strict_monotone_in_mass (twopi f1 f2 r cK gm1 gm2 : R)
    (hPi : 0 < twopi) (hf1 : 0 < f1) (hf2 : 0 < f2) (hR : 0 < r) (hCk : 0 < cK) (hMLt : gm1 < gm2)
    (h1 : (twopi * f1) ^ 2 * r ^ 3 = cK ^ 2 * gm1)
    (h2 : (twopi * f2) ^ 2 * r ^ 3 = cK ^ 2 * gm2) :
    f1 < f2 := by
  have hck2 : (0 : R) < cK ^ 2 := pow_pos hCk 2
  have hr3 : (0 : R) < r ^ 3 := pow_pos hR 3
  have hcmp : (twopi * f1) ^ 2 * r ^ 3 < (twopi * f2) ^ 2 * r ^ 3 := by
    have hmul : cK ^ 2 * gm1 < cK ^ 2 * gm2 := mul_lt_mul_of_pos_left hMLt hck2
    linarith
  have hsq : (twopi * f1) ^ 2 < (twopi * f2) ^ 2 := by
    by_contra hnot
    have hle : (twopi * f2) ^ 2 ≤ (twopi * f1) ^ 2 := not_lt.mp hnot
    have hge : (twopi * f2) ^ 2 * r ^ 3 ≤ (twopi * f1) ^ 2 * r ^ 3 :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hr3)
    linarith
  have hlin : twopi * f1 < twopi * f2 :=
    (sq_lt_sq_iff_of_nonneg (le_of_lt (mul_pos hPi hf1)) (le_of_lt (mul_pos hPi hf2))).mp hsq
  by_contra hnot
  have hle : f2 ≤ f1 := not_lt.mp hnot
  have hge : twopi * f2 ≤ twopi * f1 := mul_le_mul_of_nonneg_left hle (le_of_lt hPi)
  linarith

end BuchdahlOrder

/-! ## §4. Exact Hartle–Thorne Surface Inertia, Newtonian `Ī_N = (2/5) C⁻²` & GR Boost -/

section InertiaAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Newtonian Uniform-Sphere `Ī_N = (2/5) C⁻²` Identity:**
In geometric units (`C * R = M`, `5 I_N = 2 M R²`, `Ī_N M³ = I_N`), eliminating `R` gives
`M³ * (5 Ī_N C²) = M³ * 2`. -/
theorem newtonian_i_bar_compactness_cleared (m r c iNewt iBar : R)
    (hC : c * r = m)
    (hNewt : 5 * iNewt = 2 * m * r ^ 2)
    (hBar : iBar * m ^ 3 = iNewt) :
    m ^ 3 * (5 * iBar * c ^ 2) = m ^ 3 * 2 := by
  have hcr2 : c ^ 2 * r ^ 2 = m ^ 2 := by
    linear_combination (c * r + m) * hC
  linear_combination 5 * c ^ 2 * hBar + c ^ 2 * hNewt + 2 * m * hcr2

end InertiaAlgebra

section InertiaOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact cancelled Newtonian scaling `5 Ī_N C² = 2` for `M > 0`. -/
theorem newtonian_i_bar_compactness_law (m r c iNewt iBar : R)
    (hm : 0 < m) (hC : c * r = m)
    (hNewt : 5 * iNewt = 2 * m * r ^ 2)
    (hBar : iBar * m ^ 3 = iNewt) :
    5 * iBar * c ^ 2 = 2 := by
  have hcl := newtonian_i_bar_compactness_cleared m r c iNewt iBar hC hNewt hBar
  have hm3 : (0 : R) < m ^ 3 := pow_pos hm 3
  exact mul_left_cancel₀ (ne_of_gt hm3) hcl

/-- Strict antitonicity of Newtonian dimensionless inertia `Ī_N` in compactness (`C_1 < C_2 -> Ī_2 < Ī_1`). -/
theorem newtonian_i_bar_strict_antitone_in_compactness (c1 c2 ib1 ib2 : R)
    (hc1 : 0 < c1) (hLt : c1 < c2)
    (h1 : 5 * ib1 * c1 ^ 2 = 2) (h2 : 5 * ib2 * c2 ^ 2 = 2) :
    ib2 < ib1 := by
  have hc2 : (0 : R) < c2 := lt_trans hc1 hLt
  have hc1_2 : (0 : R) < c1 ^ 2 := pow_pos hc1 2
  have hc2_2 : (0 : R) < c2 ^ 2 := pow_pos hc2 2
  have hib2 : (0 : R) < ib2 := by
    by_contra hnot
    have hle : ib2 ≤ 0 := not_lt.mp hnot
    have hnp : (5 * ib2) * c2 ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hc2_2)
    linarith
  have hc2lt : c1 ^ 2 < c2 ^ 2 := (sq_lt_sq_iff_of_nonneg (le_of_lt hc1) (le_of_lt hc2)).mpr hLt
  have hdiff : 5 * (ib1 - ib2) * c1 ^ 2 = 5 * ib2 * (c2 ^ 2 - c1 ^ 2) := by linear_combination h1 - h2
  have hrhs : (0 : R) < 5 * ib2 * (c2 ^ 2 - c1 ^ 2) := mul_pos (by linarith) (sub_pos.mpr hc2lt)
  by_contra hnot
  have hle : ib1 - ib2 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 5 * (ib1 - ib2) * c1 ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hc1_2)
  linarith

/-- **Hartle–Thorne Surface Inertia Bounds (`0 < I / R³ < 1/2`):**
From the exact frame-dragging surface matching `(6 + 2 w_R) (I / R³) = w_R` with `w_R > 0`,
proves strict positivity `0 < I / R³` and strict sub-Kerr ceiling `2 (I / R³) < 1`. -/
theorem hartle_thorne_surface_inertia_bounds (wR iOverR3 : R)
    (hw : 0 < wR) (hSurf : (6 + 2 * wR) * iOverR3 = wR) :
    0 < iOverR3 ∧ 2 * iOverR3 < 1 := by
  have hden : (0 : R) < 6 + 2 * wR := by linarith
  constructor
  · by_contra hnot
    have hle : iOverR3 ≤ 0 := not_lt.mp hnot
    have hnp : (6 + 2 * wR) * iOverR3 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  · have hdiff : (6 + 2 * wR) * (1 - 2 * iOverR3) = 6 := by linear_combination -2 * hSurf
    by_contra hnot
    have hle : 1 - 2 * iOverR3 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (6 + 2 * wR) * (1 - 2 * iOverR3) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith

/-- Strict positivity of Hartle–Thorne dimensionless moment of inertia `Ī` (`Ī C³ (6 + 2 w_R) = w_R`). -/
theorem hartle_thorne_i_bar_pos (wR c iBar : R)
    (hw : 0 < wR) (hc : 0 < c) (hDef : iBar * c ^ 3 * (6 + 2 * wR) = wR) :
    0 < iBar := by
  have hcoeff : (0 : R) < c ^ 3 * (6 + 2 * wR) := mul_pos (pow_pos hc 3) (by linarith)
  by_contra hnot
  have hle : iBar ≤ 0 := not_lt.mp hnot
  have hnp : iBar * (c ^ 3 * (6 + 2 * wR)) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hcoeff)
  have hassoc : iBar * c ^ 3 * (6 + 2 * wR) = iBar * (c ^ 3 * (6 + 2 * wR)) := by ring
  linarith

/-- **GR Frame-Dragging Enhancement Theorem (`I_N < I_GR`):**
For any positive compactness `C > 0` and positive GR boost coefficients (`a_1 > 0, a_2 ≥ 0`),
the relativistic moment of inertia `I_GR = I_N (1 + a_1 C + a_2 C⁴)` strictly exceeds the
Newtonian sphere value `I_N`. -/
theorem gr_moment_of_inertia_strictly_exceeds_newtonian (iNewt a1 a2 c : R)
    (hI : 0 < iNewt) (ha1 : 0 < a1) (ha2 : 0 ≤ a2) (hc : 0 < c) :
    iNewt < iNewt * (1 + a1 * c + a2 * c ^ 4) := by
  have hc4 : (0 : R) < c ^ 4 := pow_pos hc 4
  have hboost : (0 : R) < a1 * c + a2 * c ^ 4 := by
    have h1 : (0 : R) < a1 * c := mul_pos ha1 hc
    have h2 : (0 : R) ≤ a2 * c ^ 4 := mul_nonneg ha2 (le_of_lt hc4)
    linarith
  have hp : (0 : R) < iNewt * (a1 * c + a2 * c ^ 4) := mul_pos hI hboost
  linarith

end InertiaOrder

end QOU.Nuclear.BuchdahlKeplerSpinAndILoveQBridge
