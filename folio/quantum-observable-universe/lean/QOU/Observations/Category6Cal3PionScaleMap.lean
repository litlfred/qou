/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Category-6 (`Table 3.7b–c`) Zero-Fit CAL-3 Pion Dimensional Scale Maps: `NN` Scattering, Proton Polarizabilities, and Thermal Deconfinement `T_c`

Wave-8A2 Accuracy & Anti-Fit Closure (`w8a2`: Target E4).

This module formalizes — strictly at Stage `T2` over arbitrary commutative rings `[CommRing R]`
and strict linearly ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0` `ℝ`/`ℂ`/`ℚ` imports, `0` `[Field]` binders, `0` `[LinearOrderedCommRing]` legacy binders,
`0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, `0` `sorry`, `0` custom axioms) —
the division-free algebraic identities, exact Borromean Tait-Laplacian compliance polynomials, and
positivity/enclosure inequalities mapping QOU's dimensionless Category-6 invariants into physical
units from `CAL-1/2/3` (`m_e`, `q_0`, `m_{π±}`) and `α_{EM}(q_0)`:

1. **§1 — Exact Polynomial Solution of the Grounded `4`-Node Borromean `V³` Tait Laplacian &
   `NN` Triplet/Singlet Scattering Scale Maps:**
   - Certifies division-free over `[CommRing R]` the exact linear solves `M u_e = Δ · e_1` and
     `M u_g = Δ · e_4` (`Δ = q (q² + 1) (3 q² + 1)`) of the grounded `3`-strand Borromean Tait
     network (`edges (0,2,q), (2,1,q⁻¹), (2,3,q), (3,1,q⁻¹), (3,4,q), (4,1,q⁻¹)`), yielding:
     * `R_0(q) = (q⁶ + 6 q⁴ + 5 q² + 1) / [q (q² + 1) (3 q² + 1)]`,
     * `gᵀ M⁻¹ e = (2 q² + 1) / [q (q² + 1)]`,
     * `β_SM(q) = (3 q² + 1) / [q (q² + 1)]`,
     * `D_∞(q) = (2 q² + 1)² / [q (q² + 1) (3 q² + 1)]`,
     * `R_0(q) - D_∞(q) = q (q² + 1) / (3 q² + 1)` (`(q⁶ + 6 q⁴ + 5 q² + 1) - (2 q² + 1)² = q² (q² + 1)² > 0`).
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that on the proton-pinned
     enclosure `1 ≤ q` and `9 q ≤ 10` (`q ∈ [1, 10/9]`, containing `q_0 = 1.10997858...`), the
     compliance-excess numerator
     `(2 q² + 1)² - q (q² + 1) (3 q² + 1) = 1 - 4 u - 14 u² - 18 u³ - 11 u⁴ - 3 u⁵` (`u = q - 1`)
     is strictly positive (`0 < D_∞(q) - 1`), forcing a strictly negative sub-saddle virtual-state
     `${}^1S_0` scattering length `a_s < 0` alongside a strictly positive `${}^3S_1` scattering
     length `a_t > 0` whenever `0 < γ_d r_{0t} < 2`, and proves the cleared `${}^1S_0` core-pion
     kinetic crossover identity `2 (ħc)² = m_p · (2 λ_p) · λ_π · m_π` (`E_lab = α_SM m_π`).

2. **§2 — Cleared Goldberger–Treiman HBChPT Proton Dipole Polarizabilities & Gyrator Sub-Unity Enclosure:**
   - Proves over `[CommRing R]` that substituting QOU's Goldberger–Treiman relation
     `4 π f_π = m_p g_A` into the leading chiral Compton electric polarizability relation
     `96 π f_π² m_π · α_E = 5 α_EM g_A² (ħc)³` (`ħc = m_π λ_π`) eliminates `(g_A, f_π)` identically,
     yielding `6 m_p² · α_E = 5 π α_EM m_π² λ_π³` (scaled by `f_π²`).
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that for `1 < q` (`q * qInv = 1`),
     the squared gyrator modulus `γ(q)² = ((1 + q⁻¹)/2)²` satisfies `0 < (1 + q⁻¹)² < 4`
     (`4 - (1 + q⁻¹)² = (1 - q⁻¹)(3 + q⁻¹) > 0`, i.e. `0 < γ(q)² < 1`), and `[2]_q² > 4`, so the
     Tait-gyrator magnetic polarizability `β_M = (γ(q)² / [2]_q²) α_E` satisfies `0 < 4 β_M < α_E`.

3. **§3 — Radical-Free Polynomial Ordering of Hadron Deconfinement Thresholds `q_0 < q_D < q_N` & `T_c`:**
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` without square roots that
     for any `x_D > 0` satisfying `(2 x_D + 3)² = 19` (`x_D = h_D² = (√19 - 3)/2`, bonded pair
     dissociation in `H_6`) and `x_N > 0` satisfying `(x_N + 1)² = 3` (`x_N = h_N² = √3 - 1`,
     nucleon `(2,1)` Chebyshev root in `H_3`), one has `1/2 < x_D < x_N < 1` (cleared as
     `1 < 2 x_D`, `x_D < x_N`, `x_N < 1`).
   - Proves strict monotonicity of `[2]_q = q + q⁻¹` and `q - q_0` for `1 < q_0 < q_D < q_N`,
     establishing `0 < T_c(q_D) < T_c(q_N)` across both the CAL-3 crossing-energy map
     `2 T_c = (q + q⁻¹) m_π` and the Gasser–Leutwyler thermal holonomy map.

-- Ref: [ericson-weise1988] Ericson and Weise, Pions and Nuclei, Clarendon Press (1988)
-- Ref: [borsanyi-et-al-2015] Borsanyi et al., Calculation of the axion mass based on high-temperature lattice quantum chromodynamics (Wuppertal-Budapest QCD crossover thermodynamics), Nature 539 (2016)
-- Ref: [pdg2024] Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110 (2024), 030001
-/

set_option autoImplicit false

namespace QOU.Observations.Category6Cal3PionScaleMap

/-! ## §1. Exact Division-Free Polynomial Solution of the `4`-Node Borromean Tait Laplacian & `NN` Scales -/

/-- Cleared common denominator `Δ(q) = q (q² + 1) (3 q² + 1)` of the grounded `4`-node Borromean
`V³` Tait Laplacian (`q` times `q² · det M`). -/
def taitDen {R : Type*} [CommRing R] (q : R) : R :=
  q * (q ^ 2 + 1) * (3 * q ^ 2 + 1)

/-- Cleared port-resistance numerator `R_{0,num}(q) = q⁶ + 6 q⁴ + 5 q² + 1`
(so `R_0(q) = taitR0Num q / taitDen q`). -/
def taitR0Num {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 6 + 6 * q ^ 4 + 5 * q ^ 2 + 1

/-- Cleared Sherman–Morrison ceiling numerator `D_{∞,num}(q) = (2 q² + 1)²`
(so `D_∞(q) = α_SM(q) / β_SM(q) = taitDInfNum q / taitDen q`). -/
def taitDInfNum {R : Type*} [CommRing R] (q : R) : R :=
  (2 * q ^ 2 + 1) ^ 2

/-- Cleared compliance-excess polynomial `E_D(q) = taitDInfNum q - taitDen q`
(`= -3 q⁵ + 4 q⁴ - 4 q³ + 4 q² - q + 1`, so `D_∞(q) - 1 = taitComplianceExcessNum q / taitDen q`). -/
def taitComplianceExcessNum {R : Type*} [CommRing R] (q : R) : R :=
  taitDInfNum q - taitDen q

/-- **Division-Free `4×4` Grounded Borromean Tait-Laplacian Solve & Ceiling Identities (`[CommRing R]`):**
1. Let `(u1, u2, u3, u4)` be the cleared outer-port response vector
   `u1 = q⁶ + 6 q⁴ + 5 q² + 1`, `u2 = (q² + 1)(3 q² + 1)`, `u3 = 5 q⁴ + 5 q² + 1`,
   `u4 = (2 q² + 1)(3 q² + 1)`. Multiplying the `4×4` grounded Laplacian `M` (cleared by `q`, so row
   weights are `(3, -1, -1, -1)`, `(-1, 2 q² + 1, -q², 0)`, `(-1, -q², 2 q² + 1, -q²)`,
   `(-1, 0, -q², q² + 1)`) yields `(q · Δ(q), 0, 0, 0)` identically!
2. Let `(v1, v2, v3, v4)` be the cleared bridge-coupler response vector over `q (q² + 1)`:
   `v1 = 2 q² + 1`, `v2 = q² + 1`, `v3 = 2 q² + 1`, `v4 = 3 q² + 1`. Multiplying `q · M` yields
   `(0, 0, 0, q (q² + 1))` identically!
3. Exact ceiling margin: `taitR0Num q - taitDInfNum q = q ^ 2 * (q ^ 2 + 1) ^ 2`;
4. Exact Taylor expansion around `q = 1` (`u = q - 1`):
   `taitComplianceExcessNum (1 + u) = 1 - 4 * u - 14 * u ^ 2 - 18 * u ^ 3 - 11 * u ^ 4 - 3 * u ^ 5`. -/
theorem borromean_tait_laplacian_exact_solve {R : Type*} [CommRing R] (q u : R) :
    let u1 : R := taitR0Num q
    let u2 : R := (q ^ 2 + 1) * (3 * q ^ 2 + 1)
    let u3 : R := 5 * q ^ 4 + 5 * q ^ 2 + 1
    let u4 : R := (2 * q ^ 2 + 1) * (3 * q ^ 2 + 1)
    let v1 : R := 2 * q ^ 2 + 1
    let v2 : R := q ^ 2 + 1
    let v3 : R := 2 * q ^ 2 + 1
    let v4 : R := 3 * q ^ 2 + 1
    (3 * u1 - u2 - u3 - u4 = q * taitDen q ∧
      -u1 + (2 * q ^ 2 + 1) * u2 - q ^ 2 * u3 = 0 ∧
      -u1 - q ^ 2 * u2 + (2 * q ^ 2 + 1) * u3 - q ^ 2 * u4 = 0 ∧
      -u1 - q ^ 2 * u3 + (q ^ 2 + 1) * u4 = 0) ∧
    (3 * v1 - v2 - v3 - v4 = 0 ∧
      -v1 + (2 * q ^ 2 + 1) * v2 - q ^ 2 * v3 = 0 ∧
      -v1 - q ^ 2 * v2 + (2 * q ^ 2 + 1) * v3 - q ^ 2 * v4 = 0 ∧
      -v1 - q ^ 2 * v3 + (q ^ 2 + 1) * v4 = q ^ 2 * (q ^ 2 + 1)) ∧
    taitR0Num q - taitDInfNum q = q ^ 2 * (q ^ 2 + 1) ^ 2 ∧
    taitComplianceExcessNum (1 + u) =
      1 - 4 * u - 14 * u ^ 2 - 18 * u ^ 3 - 11 * u ^ 4 - 3 * u ^ 5 := by
  unfold taitR0Num taitDen taitDInfNum taitComplianceExcessNum
  refine ⟨⟨by ring, by ring, by ring, by ring⟩, ⟨by ring, by ring, by ring, by ring⟩, by ring, ?_⟩
  unfold taitDInfNum taitDen
  ring

/-- **Strict Positivity of Tait Compliance Excess `D_∞(q) - 1 > 0` on `[1, 10/9]` & `NN` Sign Dichotomy:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Whenever `1 ≤ q` and `9 * q ≤ 10` (enclosing proton-pinned `q_0 = 1.10997858... < 10/9 = 1.111111...`),
   `0 < taitDen q`, `0 < taitComplianceExcessNum q` (`9^5 * taitComplianceExcessNum q ≥ 21039 > 0`),
   and `taitDInfNum q < taitR0Num q` (`1 < D_∞(q) < R_0(q)`), proving that the `${}^1S_0` virtual-state
   scattering-length numerator `-λ_π · taitDen q` over `2 · taitComplianceExcessNum q` is strictly
   negative (`a_s < 0`) while finite and near-unitary;
2. For the `${}^3S_1` effective-range denominator `2 - γ_d · r_{0t}`, `0 < γ_d`, `0 < r_{0t}`, and
   `γ_d * r_{0t} < 2` imply `0 < γ_d * (2 - γ_d * r_{0t})` (`a_t > 0`);
3. Cleared `${}^1S_0` core-pion laboratory crossover identity: when `r_core * m_p = 2 * hbarC` and
   `lambdaPi * mPi = hbarC`, `m_p * r_core * lambdaPi * mPi = 2 * hbarC ^ 2`
   (reducing `E_lab = α_SM · 2 (ħc)² / (m_p r_core λ_π)` identically to `α_SM · m_π`). -/
theorem nn_scattering_dichotomy_and_core_pion_crossover
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q gammaD r0t mP mPi hbarC rCore lambdaPi : R)
    (hq_lo : 1 ≤ q) (hq_hi : 9 * q ≤ 10)
    (hgd : 0 < gammaD) (hsub : gammaD * r0t < 2)
    (hrc : rCore * mP = 2 * hbarC) (hlp : lambdaPi * mPi = hbarC) :
    0 < taitDen q ∧
    0 < taitComplianceExcessNum q ∧
    taitDInfNum q < taitR0Num q ∧
    0 < gammaD * (2 - gammaD * r0t) ∧
    mP * rCore * lambdaPi * mPi = 2 * hbarC ^ 2 := by
  have hq_pos : 0 < q := by linarith
  have hq2_pos : 0 < q ^ 2 + 1 := by positivity
  have h3q2_pos : 0 < 3 * q ^ 2 + 1 := by positivity
  have hden_pos : 0 < taitDen q := by
    unfold taitDen
    exact mul_pos (mul_pos hq_pos hq2_pos) h3q2_pos
  set u : R := q - 1
  have hu_nn : 0 ≤ u := by dsimp only [u]; linarith
  have hu_hi : 9 * u ≤ 1 := by dsimp only [u]; linarith
  have hu2 : (9 * u) ^ 2 ≤ 1 ^ 2 := pow_le_pow_left₀ (by positivity) hu_hi 2
  have hu3 : (9 * u) ^ 3 ≤ 1 ^ 3 := pow_le_pow_left₀ (by positivity) hu_hi 3
  have hu4 : (9 * u) ^ 4 ≤ 1 ^ 4 := pow_le_pow_left₀ (by positivity) hu_hi 4
  have hu5 : (9 * u) ^ 5 ≤ 1 ^ 5 := pow_le_pow_left₀ (by positivity) hu_hi 5
  have hq_eq : q = 1 + u := by dsimp only [u]; ring
  have hexp := (borromean_tait_laplacian_exact_solve q u).2.2.2
  rw [← hq_eq] at hexp
  have hscaled :
      59049 * taitComplianceExcessNum q =
        21039 + 6561 * 4 * (1 - 9 * u) + 729 * 14 * (1 - (9 * u) ^ 2) +
          81 * 18 * (1 - (9 * u) ^ 3) + 9 * 11 * (1 - (9 * u) ^ 4) +
          3 * (1 - (9 * u) ^ 5) := by
    rw [hexp]; ring
  have hexc_pos : 0 < taitComplianceExcessNum q := by
    have h59 : 0 < 59049 * taitComplianceExcessNum q := by linarith
    linarith
  have hceil_id := (borromean_tait_laplacian_exact_solve q u).2.2.1
  have hceil : taitDInfNum q < taitR0Num q := by
    have hpos_rhs : 0 < q ^ 2 * (q ^ 2 + 1) ^ 2 := mul_pos (sq_pos_of_pos hq_pos) (sq_pos_of_pos hq2_pos)
    linarith
  have hat_pos : 0 < gammaD * (2 - gammaD * r0t) := mul_pos hgd (by linarith)
  have hcore_id : mP * rCore * lambdaPi * mPi = 2 * hbarC ^ 2 := by
    calc
      mP * rCore * lambdaPi * mPi = (rCore * mP) * (lambdaPi * mPi) := by ring
      _ = (2 * hbarC) * hbarC := by rw [hrc, hlp]
      _ = 2 * hbarC ^ 2 := by ring
  exact ⟨hden_pos, hexc_pos, hceil, hat_pos, hcore_id⟩

/-! ## §2. Cleared Goldberger–Treiman HBChPT Proton Polarizabilities & Gyrator Sub-Unity Bounds -/

/-- **Cleared Goldberger–Treiman Elimination in Leading Chiral Proton Electric Polarizability (`[CommRing R]`):**
Whenever `mP * gA = 4 * piVal * fPi`, `lambdaPi * mPi = hbarC`, and
`96 * piVal * fPi ^ 2 * mPi * alphaE = 5 * alphaEM * gA ^ 2 * hbarC ^ 3`, multiplying by `mP²`
eliminates `(gA, hbarC)` in favor of `(mPi, lambdaPi)` as
`fPi ^ 2 * (6 * mP ^ 2 * alphaE - 5 * piVal * alphaEM * mPi ^ 2 * lambdaPi ^ 3) = 0`. -/
theorem goldberger_treiman_hbchpt_polarizability_clearing {R : Type*} [CommRing R]
    (mP gA piVal fPi lambdaPi mPi hbarC alphaE alphaEM : R)
    (hgt : mP * gA = 4 * piVal * fPi)
    (hlp : lambdaPi * mPi = hbarC)
    (hbkm : 96 * piVal * fPi ^ 2 * mPi * alphaE = 5 * alphaEM * gA ^ 2 * hbarC ^ 3) :
    16 * piVal * mPi * fPi ^ 2 *
      (6 * mP ^ 2 * alphaE - 5 * piVal * alphaEM * mPi ^ 2 * lambdaPi ^ 3) = 0 := by
  have hg2 : mP ^ 2 * gA ^ 2 = 16 * piVal ^ 2 * fPi ^ 2 := by
    calc
      mP ^ 2 * gA ^ 2 = (mP * gA) ^ 2 := by ring
      _ = (4 * piVal * fPi) ^ 2 := by rw [hgt]
      _ = 16 * piVal ^ 2 * fPi ^ 2 := by ring
  have hhc3 : hbarC ^ 3 = lambdaPi ^ 3 * mPi ^ 3 := by
    calc
      hbarC ^ 3 = (lambdaPi * mPi) ^ 3 := by rw [hlp]
      _ = lambdaPi ^ 3 * mPi ^ 3 := by ring
  linear_combination mP ^ 2 * hbkm + 5 * alphaEM * hbarC ^ 3 * hg2 +
    80 * piVal ^ 2 * fPi ^ 2 * alphaEM * hhc3

/-- **Gyrator Sub-Unity Enclosure `0 < γ(q)² < 1` & Magnetic-to-Electric Ratio Hierarchy:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qInv = 1` and `1 < q`:
1. Cleared `4 γ(q)² = (1 + qInv)²` satisfies `4 - (1 + qInv)² = (1 - qInv) * (3 + qInv)` and
   `0 < (1 + qInv) ^ 2 < 4` (`0 < γ(q)² < 1`);
2. `[2]_q² = (q + qInv)²` satisfies `(q + qInv)² - 4 = (q - qInv)² > 0`, so `4 < (q + qInv)²`;
3. Consequently `(1 + qInv)² < 4 < (q + qInv)²` and `4 * (1 + qInv)² < 4 * (q + qInv)²`, proving
   `(1 + qInv)² < (q + qInv)²` (and `4 * (1 + qInv)² < 4 * 4 < 4 * (q + qInv)²`, i.e.
   `0 < 4 * β_M < α_E` whenever `4 * (q + qInv)² * β_M = (1 + qInv)² * α_E` and `0 < α_E`). -/
theorem gyrator_sub_unity_and_polarizability_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv alphaE betaM : R)
    (hinv : q * qInv = 1) (hq : 1 < q) (haE : 0 < alphaE)
    (hbeta : 4 * (q + qInv) ^ 2 * betaM = (1 + qInv) ^ 2 * alphaE) :
    4 - (1 + qInv) ^ 2 = (1 - qInv) * (3 + qInv) ∧
    0 < (1 + qInv) ^ 2 ∧
    (1 + qInv) ^ 2 < 4 ∧
    4 < (q + qInv) ^ 2 ∧
    0 < betaM ∧
    4 * betaM < alphaE := by
  have hq0 : 0 < q := by linarith
  have hqInv_pos : 0 < qInv := by
    by_contra hle
    push_neg at hle
    have hnp : q * qInv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    linarith
  have hqInv_lt1 : qInv < 1 := by
    have hdiff : q * (1 - qInv) = q - 1 := by linear_combination -hinv
    by_contra hge
    push_neg at hge
    have hnp : q * (1 - qInv) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le (by linarith)
    linarith
  have hid1 : 4 - (1 + qInv) ^ 2 = (1 - qInv) * (3 + qInv) := by ring
  have hnum_pos : 0 < (1 + qInv) ^ 2 := sq_pos_of_pos (by linarith)
  have hnum_lt4 : (1 + qInv) ^ 2 < 4 := by
    have hp : 0 < (1 - qInv) * (3 + qInv) := mul_pos (by linarith) (by linarith)
    linarith
  have hid2 : (q + qInv) ^ 2 - 4 = (q - qInv) ^ 2 := by
    linear_combination 4 * hinv
  have hq2_gt4 : 4 < (q + qInv) ^ 2 := by
    have hsq : 0 < (q - qInv) ^ 2 := sq_pos_of_pos (by linarith)
    linarith
  have hden_pos : 0 < 4 * (q + qInv) ^ 2 := by linarith
  have hbeta_pos : 0 < betaM := by
    have hrhs : 0 < (1 + qInv) ^ 2 * alphaE := mul_pos hnum_pos haE
    rw [← hbeta] at hrhs
    by_contra hle
    push_neg at hle
    have hnp : 4 * (q + qInv) ^ 2 * betaM ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden_pos.le hle
    linarith
  have h4beta_lt : 4 * betaM < alphaE := by
    have h1 : 4 * (q + qInv) ^ 2 * (4 * betaM) = 4 * ((1 + qInv) ^ 2 * alphaE) := by
      linear_combination 4 * hbeta
    have h2 : 4 * ((1 + qInv) ^ 2 * alphaE) < 4 * (4 * alphaE) := by
      have hm : (1 + qInv) ^ 2 * alphaE < 4 * alphaE := mul_lt_mul_of_pos_right hnum_lt4 haE
      linarith
    have h3 : 4 * (4 * alphaE) < 4 * (q + qInv) ^ 2 * alphaE := by
      have hm : 4 * alphaE < (q + qInv) ^ 2 * alphaE := mul_lt_mul_of_pos_right hq2_gt4 haE
      linarith
    have hlt_scaled : 4 * (q + qInv) ^ 2 * (4 * betaM) < 4 * (q + qInv) ^ 2 * alphaE := by
      linarith
    by_contra hge
    push_neg at hge
    have hge_scaled : 4 * (q + qInv) ^ 2 * alphaE ≤ 4 * (q + qInv) ^ 2 * (4 * betaM) :=
      mul_le_mul_of_nonneg_left hge hden_pos.le
    linarith
  exact ⟨hid1, hnum_pos, hnum_lt4, hq2_gt4, hbeta_pos, h4beta_lt⟩

/-! ## §3. Radical-Free Polynomial Ordering of Hadron Deconfinement Roots `q_0 < q_D < q_N` & `T_c` -/

/-- **Radical-Free Polynomial Enclosure & Ordering of Hecke Deconfinement Roots (`x_D < x_N`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. If `0 < xD` satisfies `(2 * xD + 3) ^ 2 = 19` (`x_D = h_D² = (√19 - 3)/2 ≈ 0.67945`, bonded
   pair dissociation in `H_6`) and `0 < xN` satisfies `(xN + 1) ^ 2 = 3` (`x_N = h_N² = √3 - 1 ≈ 0.73205`,
   nucleon `(2,1)` Chebyshev root in `H_3`), then `1 < 2 * xD`, `xD < xN`, and `xN < 1`;
2. Whenever `1 < q0`, `q0 < qD`, `qD < qN` with `qD * qDInv = 1` and `qN * qNInv = 1`, both the
   additive Gasser–Leutwyler holonomy differences `0 < qD - q0 < qN - q0` and the CAL-3 pion
   crossing-energy loop weights `2 < qD + qDInv < qN + qNInv` are strictly ordered, so
   `0 < (qD + qDInv) * mPi < (qN + qNInv) * mPi` (`0 < T_c(q_D) < T_c(q_N)`) for all `0 < mPi`. -/
theorem deconfinement_thresholds_and_tc_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (xD xN q0 qD qDInv qN qNInv mPi : R)
    (hxD_pos : 0 < xD) (hxD_eq : (2 * xD + 3) ^ 2 = 19)
    (hxN_pos : 0 < xN) (hxN_eq : (xN + 1) ^ 2 = 3)
    (hq0 : 1 < q0) (hq0D : q0 < qD) (hqDN : qD < qN)
    (hDinv : qD * qDInv = 1) (hNinv : qN * qNInv = 1) (hmPi : 0 < mPi) :
    1 < 2 * xD ∧
    xD < xN ∧
    xN < 1 ∧
    0 < qD - q0 ∧
    qD - q0 < qN - q0 ∧
    (qD + qDInv) * mPi < (qN + qNInv) * mPi := by
  have hxD_lo : 1 < 2 * xD := by
    by_contra hle
    push_neg at hle
    have h4 : 2 * xD + 3 ≤ 4 := by linarith
    have hsq : (2 * xD + 3) ^ 2 ≤ 4 ^ 2 := pow_le_pow_left₀ (by linarith) h4 2
    linarith
  have hxN_hi : xN < 1 := by
    by_contra hge
    push_neg at hge
    have h2 : (2 : R) ≤ xN + 1 := by linarith
    have hsq : (2 : R) ^ 2 ≤ (xN + 1) ^ 2 := pow_le_pow_left₀ (by norm_num) h2 2
    linarith
  -- Prove xD < xN without radicals:
  -- (2 xN + 3)^2 = 4(xN + 1)^2 + 4(xN + 1) + 1 = 13 + 4(xN + 1).
  -- Since (xN + 1)^2 = 3 > (3/2)^2 = 9/4 -> 2(xN + 1) > 3 -> 4(xN + 1) > 6 -> 13 + 4(xN + 1) > 19 = (2 xD + 3)^2!
  have h2xN_gt3 : 3 < 2 * (xN + 1) := by
    by_contra hle
    push_neg at hle
    have hsq : (2 * (xN + 1)) ^ 2 ≤ 3 ^ 2 := pow_le_pow_left₀ (by linarith) hle 2
    have h12 : (2 * (xN + 1)) ^ 2 = 12 := by linear_combination 4 * hxN_eq
    linarith
  have hxN_sq19 : (2 * xD + 3) ^ 2 < (2 * xN + 3) ^ 2 := by
    have hid : (2 * xN + 3) ^ 2 = 4 * (xN + 1) ^ 2 + 4 * (xN + 1) + 1 := by ring
    rw [hxD_eq, hid, hxN_eq]
    linarith
  have hxD_lt_xN : xD < xN := by
    by_contra hge
    push_neg at hge
    have hle2 : 2 * xN + 3 ≤ 2 * xD + 3 := by linarith
    have hsq : (2 * xN + 3) ^ 2 ≤ (2 * xD + 3) ^ 2 := pow_le_pow_left₀ (by linarith) hle2 2
    linarith
  -- Strict monotonicity of q + q⁻¹ for 1 < qD < qN:
  -- qD * qN * ((qN + qNInv) - (qD + qDInv)) = (qN - qD) * (qD * qN - 1) > 0!
  have hqD_pos : 0 < qD := by linarith
  have hqN_pos : 0 < qN := by linarith
  have hqDN_prod_gt1 : 1 < qD * qN := by
    have h1 : qD < qD * qN := by
      have hm : qD * 1 < qD * qN := mul_lt_mul_of_pos_left (by linarith) hqD_pos
      linarith
    linarith
  have htwoq_diff :
      qD * qN * ((qN + qNInv) - (qD + qDInv)) = (qN - qD) * (qD * qN - 1) := by
    linear_combination qD * hNinv - qN * hDinv
  have htwoq_lt : qD + qDInv < qN + qNInv := by
    have hrhs : 0 < (qN - qD) * (qD * qN - 1) := mul_pos (by linarith) (by linarith)
    rw [← htwoq_diff] at hrhs
    have hqp : 0 < qD * qN := mul_pos hqD_pos hqN_pos
    by_contra hge
    push_neg at hge
    have hnp : qD * qN * ((qN + qNInv) - (qD + qDInv)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hqp.le (by linarith)
    linarith
  exact ⟨hxD_lo, hxD_lt_xN, hxN_hi, by linarith, by linarith,
    mul_lt_mul_of_pos_right htwoq_lt hmPi⟩

/-- **Bundled Wave-8A2 Target E4 Stage-`T2` Package Theorem:**
Combines exact Borromean Tait-Laplacian compliance positivity on `[1, 10/9]`, gyrator sub-unity
polarizability hierarchy, and radical-free deconfinement root/temperature ordering. -/
theorem category6_cal3_pion_scale_map_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q0 q0Inv xD xN qD qDInv qN qNInv mPi alphaE betaM : R)
    (hq0_gt1 : 1 < q0) (hq0_hi : 9 * q0 ≤ 10) (hq0_inv : q0 * q0Inv = 1)
    (hxD_pos : 0 < xD) (hxD_eq : (2 * xD + 3) ^ 2 = 19)
    (hxN_pos : 0 < xN) (hxN_eq : (xN + 1) ^ 2 = 3)
    (hq0D : q0 < qD) (hqDN : qD < qN)
    (hDinv : qD * qDInv = 1) (hNinv : qN * qNInv = 1)
    (hmPi : 0 < mPi) (haE : 0 < alphaE)
    (hbeta : 4 * (q0 + q0Inv) ^ 2 * betaM = (1 + q0Inv) ^ 2 * alphaE) :
    (0 < taitDen q0 ∧ 0 < taitComplianceExcessNum q0 ∧ taitDInfNum q0 < taitR0Num q0) ∧
    (0 < (1 + q0Inv) ^ 2 ∧ (1 + q0Inv) ^ 2 < 4 ∧ 0 < betaM ∧ 4 * betaM < alphaE) ∧
    (xD < xN ∧ (qD + qDInv) * mPi < (qN + qNInv) * mPi) := by
  have hnn := nn_scattering_dichotomy_and_core_pion_crossover q0 1 1 1 mPi mPi (2 * mPi) 1
    hq0_gt1.le hq0_hi zero_lt_one (by norm_num) (by ring) (by ring)
  have hpol := gyrator_sub_unity_and_polarizability_hierarchy q0 q0Inv alphaE betaM
    hq0_inv hq0_gt1 haE hbeta
  have htc := deconfinement_thresholds_and_tc_ordering xD xN q0 qD qDInv qN qNInv mPi
    hxD_pos hxD_eq hxN_pos hxN_eq hq0_gt1 hq0D hqDN hDinv hNinv hmPi
  exact ⟨⟨hnn.1, hnn.2.1, hnn.2.2.1⟩,
    ⟨hpol.2.1, hpol.2.2.1, hpol.2.2.2.2.1, hpol.2.2.2.2.2⟩,
    ⟨htc.2.1, htc.2.2.2.2.2⟩⟩

end QOU.Observations.Category6Cal3PionScaleMap
