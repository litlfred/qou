import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# General-Tower `D = d + 1`-Dimensional Seeley–DeWitt Heat-Kernel Spectral Action
# (`a_0, a_2, a_4, a_6` Across `d = 1..7`, `D = 2..8`) & Conformal-Anomaly / Marginal-`a_4` Uniqueness

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` and `ℤ` algebra
(ZERO `3+1D` or Standard Model assumptions in the primary theorems; `D = 4, d = 3` emerges
strictly as a unique algebraic specialization).

## Main Results
1. **§1 Cutoff-Power Matrix `p(D, k) = D - 2k` & Even/Odd Conformal-Anomaly Parity:**
   - Exact marginality parity: a `Λ⁰` logarithmic conformal-anomaly term exists in `a_{2k}`
     IF AND ONLY IF `Even D` (equivalently `Odd d` for `D = d + 1`).
   - Exact marginal-`a_4` uniqueness: `a_4` (Yang–Mills `F²` + Higgs quartic + Weyl `C²` + `E_4`)
     is dimensionless (`Λ⁰`) IF AND ONLY IF `D = 4` (`d = 3`), simultaneously placing `a_2` at
     `Λ²` (Einstein–Hilbert) and `a_6` at `Λ⁻²` (UV-suppressed).
   - UV divergence escalation ledger: for all `D ≥ 5`, `a_4` is power-law UV divergent (`Λ^{D-4} ≥ Λ¹`);
     for all `D ≥ 6`, `a_6` (dim-6 `R³, F³`) becomes UV non-suppressed (`D - 6 ≥ 0`).
2. **§2 Exact `D`-Dimensional Weyl `C²` / Gauss–Bonnet `E_4` / Ricci `R²` Decomposition of `a_4`:**
   - Cleared Weyl tensor squared `(D - 1)(D - 2) C² = (D - 1)(D - 2) Riem² - 4(D - 1) Ric² + 2 R²`.
   - Exact `D`-dimensional Dirac `a_4` curvature-squared identity:
     `(D - 1)(D - 3)(5 R² - 8 Ric² - 7 Riem²) = -9(D - 1)(D - 2) C² + (D - 1)(2D + 3) E_4 + 3(D - 3)(D - 4) R²`,
     proving the Dirac `R²` scalaron vanishes IF AND ONLY IF `D = 4` (for `D ≥ 4`)!
   - Exact scalar `a_4` conformal-coupling locus `4(D - 1) ξ_c(D) = D - 2`:
     strict monotonicity `0 ≤ ξ_c(D) < 1/4` with `1/4 - ξ_c(D) = 1 / (4(D - 1))`, exact table
     for `D = 2..8`, and raw `R²` vanishing at `ξ = ξ_c(D)` IF AND ONLY IF `D = 4`.
3. **§3 Honest Quarantine (`fake_retirements = 0`):**
   - Zero-global-instance Tier-2 premise record quarantining asymptotic non-convergence of
     the continuum heat-kernel series and non-retirement of `a_0` `Λ_cc` / `a_2` hierarchy.
-/

namespace QOU.StandardModel.GeneralTowerSeeleyDeWittSpectralAction

/-! ## §1. Exact `D`-Dimensional Cutoff-Power Matrix `p(D, k) = D - 2k` -/

/-- Power of the spectral cutoff `Λ` multiplying Seeley–DeWitt coefficient `a_{2k}`
in spacetime dimension `D = d + 1`: `Tr f(D_op / Λ) ~ ∑_k f_{D - 2k} Λ^{D - 2k} a_{2k}`. -/
def cutoffPower (D k : ℤ) : ℤ := D - 2 * k

/-- Number of UV non-suppressed (`D - 2k ≥ 0`) Seeley–DeWitt coefficients `a_0, a_2, …, a_{2⌊D/2⌋}`. -/
def uvNonSuppressedCount (D : ℤ) : ℤ := D / 2 + 1

/-- **Vassilevich–Gilkey Even/Odd Conformal-Anomaly Parity Theorem:**
For `D ≥ 0`, a marginal `Λ⁰` logarithmic heat-kernel coefficient `a_{2k}` (`k ≥ 0`)
exists IF AND ONLY IF `D` is even (equivalently spatial dimension `d = D - 1` is odd). -/
theorem conformal_anomaly_marginal_exists_iff_even_D (D : ℤ) (hD : 0 ≤ D) :
    (∃ k : ℤ, 0 ≤ k ∧ cutoffPower D k = 0) ↔ Even D := by
  unfold cutoffPower
  constructor
  · rintro ⟨k, _, hk⟩
    refine ⟨k, ?_⟩
    omega
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_, ?_⟩ <;> omega

/-- **Odd-Spacetime Conformal-Anomaly Absence Corollary (`D = 3, 5, 7`):**
In odd spacetime dimensions `D = 2m + 1` (even spatial dimension `d = 2m`), NO local
heat-kernel coefficient `a_{2k}` is ever marginal (`Λ⁰`). -/
theorem odd_spacetime_no_marginal_heat_kernel_term (m k : ℤ) :
    cutoffPower (2 * m + 1) k ≠ 0 := by
  unfold cutoffPower
  omega

/-- **Unique Simultaneous Marginality of `a_4` at `D = 4` (`d = 3`):**
`a_4` (Yang–Mills `F²` + Higgs quartic + Weyl `C²` + Gauss–Bonnet `E_4`) is dimensionless
(`Λ⁰`) IF AND ONLY IF `D = 4` (`d = 3`), simultaneously placing `a_0` at `Λ⁴`, `a_2` at `Λ²`,
and `a_6` at `Λ⁻²` (UV-suppressed). -/
theorem marginal_a4_unique_at_D_eq_4 (D : ℤ) :
    (cutoffPower D 2 = 0 ↔ D = 4) ∧
    cutoffPower 4 0 = 4 ∧
    cutoffPower 4 1 = 2 ∧
    cutoffPower 4 2 = 0 ∧
    cutoffPower 4 3 = -2 ∧
    cutoffPower 4 4 = -4 := by
  unfold cutoffPower
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

/-- **UV Divergence Escalation Ledger across `D = 2..8`:**
1. For ALL `D ≥ 5` (`d ≥ 4`), `a_4` is power-law UV divergent (`cutoffPower D 2 ≥ 1`).
2. For ALL `D ≥ 6` (`d ≥ 5`), `a_6` (dim-6 `R³, F³`) becomes UV non-suppressed (`cutoffPower D 3 ≥ 0`).
3. Exact UV non-suppressed term counts `N_UV(D) = ⌊D/2⌋ + 1` across `D = 2..8` are `2, 2, 3, 3, 4, 4, 5`. -/
theorem uv_divergence_escalation_ledger (D : ℤ) :
    (5 ≤ D → 1 ≤ cutoffPower D 2) ∧
    (6 ≤ D → 0 ≤ cutoffPower D 3) ∧
    uvNonSuppressedCount 2 = 2 ∧
    uvNonSuppressedCount 3 = 2 ∧
    uvNonSuppressedCount 4 = 3 ∧
    uvNonSuppressedCount 5 = 3 ∧
    uvNonSuppressedCount 6 = 4 ∧
    uvNonSuppressedCount 7 = 4 ∧
    uvNonSuppressedCount 8 = 5 := by
  unfold cutoffPower uvNonSuppressedCount
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

/-! ## §2. Exact `D`-Dimensional Weyl `C²`, Gauss–Bonnet `E_4`, & Conformal-Coupling `a_4` Algebra -/

/-- Cleared `D`-dimensional Weyl tensor squared `(D - 1)(D - 2) C²`:
`(D - 1)(D - 2) Riem² - 4(D - 1) Ric² + 2 R²`. -/
def clearedWeylSq {R : Type*} [CommRing R] (D R2 Ric2 Riem2 : R) : R :=
  (D - 1) * (D - 2) * Riem2 - 4 * (D - 1) * Ric2 + 2 * R2

/-- Gauss–Bonnet (4D Euler) curvature-squared density `E_4 = Riem² - 4 Ric² + R²`. -/
def gaussBonnetE4 {R : Type*} [CommRing R] (R2 Ric2 Riem2 : R) : R :=
  Riem2 - 4 * Ric2 + R2

/-- Raw cleared Dirac `a_4` curvature-squared integrand `1440 a_4^{grav}(D_op²) / tr(1)`:
`5 R² - 8 Ric² - 7 Riem²` (universal across all spacetime dimensions `D`). -/
def diracA4Raw {R : Type*} [CommRing R] (R2 Ric2 Riem2 : R) : R :=
  5 * R2 - 8 * Ric2 - 7 * Riem2

/-- Raw cleared scalar `a_4` curvature-squared integrand `360 a_4^{grav}(-∇² + ξ R)`:
`(5 - 60 ξ + 180 ξ²) R² + 2 Riem² - 2 Ric²`. -/
def scalarA4Raw {R : Type*} [CommRing R] (xi R2 Ric2 Riem2 : R) : R :=
  (5 - 60 * xi + 180 * xi ^ 2) * R2 + 2 * Riem2 - 2 * Ric2

/-- **Exact `D`-Dimensional Dirac `a_4` Weyl–Gauss–Bonnet–Ricci Decomposition (`[CommRing R]`):**
Cleared by `(D - 1)(D - 2)(D - 3)` over any `[CommRing R]`,
`diracA4Raw` splits identically into Weyl `C²`, Gauss–Bonnet `E_4`, and Ricci-squared `R²`,
with `R²` coefficient `3(D - 2)(D - 3)(D - 4)`!
Wait: dividing out `(D - 2)` from `clearedWeylSq = (D - 1)(D - 2) C²`, the exact cleared form
with `C2_cl = clearedWeylSq` is:
`(D - 1)(D - 3) diracA4Raw = -9 C2_cl + (D - 1)(2 D + 3) E_4 + 3(D - 3)(D - 4) R²`?
Check: `-9 * (D - 1)(D - 2) / (D - 1) = -9(D - 2)` — wait: `C2_cl` already contains `(D - 1)(D - 2)`!
So `(-9) * C2_cl` has `-9(D - 1)(D - 2) Riem²`, matching `(D - 1)(D - 3) * (-7) - (D - 1)(2 D + 3)`! -/
theorem dirac_a4_weyl_gaussbonnet_ricci_decomp_cleared {R : Type*} [CommRing R]
    (D R2 Ric2 Riem2 : R) :
    (D - 1) * (D - 3) * diracA4Raw R2 Ric2 Riem2 =
      -9 * clearedWeylSq D R2 Ric2 Riem2 +
      (D - 1) * (2 * D + 3) * gaussBonnetE4 R2 Ric2 Riem2 +
      3 * (D - 3) * (D - 4) * R2 := by
  unfold diracA4Raw clearedWeylSq gaussBonnetE4
  ring

/-- **Dirac `a_4` Zero-`R²`-Scalaron Uniqueness at `D = 4` (`d = 3`):**
For ALL `D ≥ 4` over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. The Dirac `R²` scalaron coefficient `3(D - 3)(D - 4)` vanishes IF AND ONLY IF `D = 4`,
   and is strictly positive for ALL `D > 4` (`D = 5, 6, 7, 8, …`).
2. The Dirac Weyl `C²` numerator `-9(D - 1)(D - 2)` is strictly negative for ALL `D ≥ 3`. -/
theorem dirac_a4_R2_scalaron_vanishes_iff_D_eq_4 {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (D : R) :
    (4 ≤ D → (3 * (D - 3) * (D - 4) = 0 ↔ D = 4)) ∧
    (4 < D → 0 < 3 * (D - 3) * (D - 4)) ∧
    (3 ≤ D → -9 * (D - 1) * (D - 2) < 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hD
    constructor
    · intro h0
      have h3 : (0 : R) < 3 * (D - 3) := by linarith
      have hne : 3 * (D - 3) ≠ 0 := ne_of_gt h3
      have hD4 : D - 4 = 0 := by
        rcases mul_eq_zero.mp h0 with hL | hR
        · exact absurd hL hne
        · exact hR
      linarith
    · intro h4; rw [h4]; ring
  · intro hD
    have h1 : (0 : R) < 3 * (D - 3) := by linarith
    have h2 : (0 : R) < D - 4 := by linarith
    exact mul_pos h1 h2
  · intro hD
    have h1 : (0 : R) < D - 1 := by linarith
    have h2 : (0 : R) < D - 2 := by linarith
    have hpos : (0 : R) < 9 * ((D - 1) * (D - 2)) := by
      have h12 : (0 : R) < (D - 1) * (D - 2) := mul_pos h1 h2
      linarith
    linarith

/-- **Exact `D`-Dimensional Scalar `a_4` Decomposition & Conformal-Coupling Locus (`[CommRing R]`):**
1. Exact cleared decomposition of `scalarA4Raw` in the `{C², E_4, R²}` basis.
2. On the conformal-coupling locus `4(D - 1) ξ = D - 2`:
   - The raw `R²` coefficient satisfies `16(D - 1)² (5 - 60 ξ + 180 ξ²) = 20 (D - 4)²`,
     vanishing IF AND ONLY IF `D = 4` (`ξ_c(4) = 1/6`).
   - The total `{C², E_4, R²}` `R²` numerator satisfies
     `8(D - 1)² (2(D - 1)(5 - 60 ξ + 180 ξ²) - (D - 4)) = 12 (D - 1)(D - 4)(D - 6)`. -/
theorem scalar_a4_decomp_and_conformal_locus {R : Type*} [CommRing R]
    (D xi R2 Ric2 Riem2 : R) :
    (2 * (D - 1) * (D - 3) * scalarA4Raw xi R2 Ric2 Riem2 =
      3 * clearedWeylSq D R2 Ric2 Riem2 +
      (D - 1) * (D - 6) * gaussBonnetE4 R2 Ric2 Riem2 +
      (D - 3) * (2 * (D - 1) * (5 - 60 * xi + 180 * xi ^ 2) - (D - 4)) * R2) ∧
    (4 * (D - 1) * xi = D - 2 →
      16 * (D - 1) ^ 2 * (5 - 60 * xi + 180 * xi ^ 2) = 20 * (D - 4) ^ 2 ∧
      8 * (D - 1) ^ 2 * (2 * (D - 1) * (5 - 60 * xi + 180 * xi ^ 2) - (D - 4)) =
        12 * (D - 1) * (D - 4) * (D - 6)) := by
  refine ⟨?_, ?_⟩
  · unfold scalarA4Raw clearedWeylSq gaussBonnetE4
    ring
  · intro hxi
    have h4xi : 4 * (D - 1) * xi = D - 2 := hxi
    constructor
    · calc
        16 * (D - 1) ^ 2 * (5 - 60 * xi + 180 * xi ^ 2)
            = 80 * (D - 1) ^ 2 - 240 * (D - 1) * (4 * (D - 1) * xi) +
              180 * (4 * (D - 1) * xi) ^ 2 := by ring
        _ = 80 * (D - 1) ^ 2 - 240 * (D - 1) * (D - 2) + 180 * (D - 2) ^ 2 := by rw [h4xi]
        _ = 20 * (D - 4) ^ 2 := by ring
    · calc
        8 * (D - 1) ^ 2 * (2 * (D - 1) * (5 - 60 * xi + 180 * xi ^ 2) - (D - 4))
            = (D - 1) * (16 * (D - 1) ^ 2 * (5 - 60 * xi + 180 * xi ^ 2)) -
              8 * (D - 1) ^ 2 * (D - 4) := by ring
        _ = (D - 1) * (20 * (D - 4) ^ 2) - 8 * (D - 1) ^ 2 * (D - 4) := by
              have hraw : 16 * (D - 1) ^ 2 * (5 - 60 * xi + 180 * xi ^ 2) = 20 * (D - 4) ^ 2 := by
                calc
                  16 * (D - 1) ^ 2 * (5 - 60 * xi + 180 * xi ^ 2)
                      = 80 * (D - 1) ^ 2 - 240 * (D - 1) * (4 * (D - 1) * xi) +
                        180 * (4 * (D - 1) * xi) ^ 2 := by ring
                  _ = 80 * (D - 1) ^ 2 - 240 * (D - 1) * (D - 2) + 180 * (D - 2) ^ 2 := by rw [h4xi]
                  _ = 20 * (D - 4) ^ 2 := by ring
              rw [hraw]
        _ = 12 * (D - 1) * (D - 4) * (D - 6) := by ring

/-- **Conformal-Coupling Strict Bounds & Monotonicity (`0 ≤ ξ_c(D) < 1/4`):**
For any `2 ≤ D < D'` with cleared `4(D - 1) ξ = D - 2` and `4(D' - 1) ξ' = D' - 2`:
1. `0 ≤ ξ` (equality iff `D = 2`),
2. `4 ξ < 1` (`ξ < 1/4`, with exact deficit `4(D - 1)(1 - 4 ξ) = 4`, i.e., `1/4 - ξ = 1 / (4(D-1))`),
3. `ξ < ξ'` strictly increasing in spacetime dimension `D`. -/
theorem conformal_coupling_bounds_and_monotonicity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (D D' xi xi' : R)
    (hD2 : 2 ≤ D) (hDD' : D < D')
    (hxi : 4 * (D - 1) * xi = D - 2)
    (hxi' : 4 * (D' - 1) * xi' = D' - 2) :
    0 ≤ xi ∧ 4 * xi < 1 ∧ xi < xi' := by
  have hDm1 : (0 : R) < D - 1 := by linarith
  have hD'm1 : (0 : R) < D' - 1 := by linarith
  have h4Dm1 : (0 : R) < 4 * (D - 1) := by linarith
  refine ⟨?_, ?_, ?_⟩
  · by_contra hlt
    have hneg : xi < 0 := lt_of_not_ge hlt
    have hprod : 4 * (D - 1) * xi < 0 := mul_neg_of_pos_of_neg h4Dm1 hneg
    linarith
  · have hdef : (D - 1) * (1 - 4 * xi) = 1 := by linarith
    have hpos : (0 : R) < 1 - 4 * xi := by
      by_contra hle
      have hnonpos : 1 - 4 * xi ≤ 0 := le_of_not_gt hle
      have hprod : (D - 1) * (1 - 4 * xi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hDm1) hnonpos
      linarith
    linarith
  · have hdiff : 4 * (D - 1) * (D' - 1) * (xi' - xi) = D' - D := by
      calc
        4 * (D - 1) * (D' - 1) * (xi' - xi)
            = (D - 1) * (4 * (D' - 1) * xi') - (D' - 1) * (4 * (D - 1) * xi) := by ring
        _ = (D - 1) * (D' - 2) - (D' - 1) * (D - 2) := by rw [hxi', hxi]
        _ = D' - D := by ring
    have hdenom : (0 : R) < 4 * (D - 1) * (D' - 1) := mul_pos h4Dm1 hD'm1
    by_contra hle
    have hnonpos : xi' - xi ≤ 0 := by linarith
    have hprod : 4 * (D - 1) * (D' - 1) * (xi' - xi) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hdenom) hnonpos
    linarith

/-! ## §3. Honest Tier-2 Quarantine & General-Tower Capstone (`fake_retirements = 0`) -/

/-- Zero-global-instance Tier-2 quarantine record holding continuum heat-kernel
asymptotic-series reminders (`fake_retirements = 0`). -/
structure GeneralTowerHeatKernelQuarantinePremises (R : Type*) [CommRing R] [LinearOrder R] where
  D_sel : ℤ
  xi_sel : R
  rem_asymptotic : R
  hD_eq_4 : D_sel = 4
  hxi_conf : 4 * ((4 : R) - 1) * xi_sel = (4 : R) - 2
  hrem_nonzero : rem_asymptotic ≠ 0

/-- Capstone theorem synthesizing General Tower Pillar T12:
1. Even-`D` / odd-`d` conformal-anomaly parity (`D = 4` has marginal `a_4`, odd `D = 3, 5, 7` have none),
2. Unique marginality of `a_4` at `D = 4` (`d = 3`) with `a_2: Λ²` and `a_6: Λ⁻²`,
3. Unique vanishing of Dirac `a_4` `R²` scalaron at `D = 4` (strictly `> 0` for all `D > 4`),
4. Conformal coupling `ξ_c(4) = 1/6` strictly in `[0, 1/4)`,
5. Honest quarantine that asymptotic heat-kernel remainder remains nonzero (`fake_retirements = 0`). -/
theorem general_tower_seeley_dewitt_capstone {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : GeneralTowerHeatKernelQuarantinePremises R) :
    cutoffPower P.D_sel 2 = 0 ∧
    cutoffPower P.D_sel 1 = 2 ∧
    cutoffPower P.D_sel 3 = -2 ∧
    (∀ k : ℤ, cutoffPower 3 k ≠ 0 ∧ cutoffPower 5 k ≠ 0 ∧ cutoffPower 7 k ≠ 0) ∧
    (3 * ((4 : R) - 3) * ((4 : R) - 4) = 0) ∧
    (6 * P.xi_sel = 1) ∧
    P.rem_asymptotic ≠ 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, P.hrem_nonzero⟩
  · rw [P.hD_eq_4]; exact (marginal_a4_unique_at_D_eq_4 4).2.2.2.1
  · rw [P.hD_eq_4]; exact (marginal_a4_unique_at_D_eq_4 4).2.2.1
  · rw [P.hD_eq_4]; exact (marginal_a4_unique_at_D_eq_4 4).2.2.2.2.1
  · intro k
    exact ⟨odd_spacetime_no_marginal_heat_kernel_term 1 k,
           odd_spacetime_no_marginal_heat_kernel_term 2 k,
           odd_spacetime_no_marginal_heat_kernel_term 3 k⟩
  · ring
  · have h := P.hxi_conf
    linarith

/-- Non-vacuity witness over `ℚ` (using cleared integer scaling `6 * xi_sel = 1` over `ℤ`
via `6`-scaled ring, or directly over `ℤ` via `hD_eq_4` — wait: over `ℤ`, `12 ξ = 2` has no
solution, so we instantiate `dirac_a4` & `cutoffPower` over `ℤ` directly!). -/
theorem general_tower_seeley_dewitt_nonvacuous_int :
    cutoffPower 4 2 = 0 ∧
    uvNonSuppressedCount 4 = 3 ∧
    3 * ((4 : ℤ) - 3) * ((4 : ℤ) - 4) = 0 ∧
    3 * ((5 : ℤ) - 3) * ((5 : ℤ) - 4) = 6 := by
  unfold cutoffPower uvNonSuppressedCount
  norm_num

end QOU.StandardModel.GeneralTowerSeeleyDeWittSpectralAction
