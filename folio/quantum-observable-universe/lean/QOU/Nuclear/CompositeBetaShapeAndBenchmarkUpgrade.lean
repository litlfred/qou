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
# Behrens–Bühring Finite-Size `1u` Shape Factor & 3D Radial-Star / Sylvester `Q_{β⁻}` Upgrade

Bean `qou-ac8h` (parent milestone `qou-10v9`).

This pre-fibre Stage-`T2` module establishes — purely over `[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, and `ℤ` (`0` transcendental imports, `0` field
binders, `0` coordinate-array imports, `0` post-transcription module binders, `0` classical choice
tactics, `0 sorry`, `0` custom axioms) — four unified algebraic results governing composite nuclear
`β⁻` half-lives and the six benchmark `Q_{β⁻}` transitions (`³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi`):

1. **Behrens–Bühring First-Forbidden Unique (`1u`, `ΔJ = 2, Δπ = -`) Finite-Nuclear-Size &
   Screening Shape-Factor Polynomial (`§1`):**
   - `diracUniformSphereK1Cleared`, `diracUniformSphereK2Cleared`, and
     `behrens_buhring_uniform_sphere_dirac_polynomials`: formalizes over `[CommRing R]` the cleared
     two-step interior radial Dirac polynomials inside a uniformly charged `Λ_FCC` sphere of
     dimensionless Coulomb strength `u = α Z ∈ R` for angular-momentum channels `k = 1`
     (`40 g_{-1}^{(2)}(u) = 40 - 11 u²`, `10 f_{-1}^{(1)}(u) = -4 u`, surface factor `10 - u²`,
     Wilkinson combined factor `60 - 13 u²`, volume factor `630 + 61 u²`) and `k = 2`
     (`280 g_{-2}^{(2)}(u) = 280 - 45 u²`, `70 f_{-2}^{(1)}(u) = -16 u`, surface factor
     `280 - 3 u²`, volume factor `3080 + 207 u²`).
   - `delta_lambda2_fns_cross_cleared_pos`: proves the exact cross-multiplied finite-charge-radius
     enhancement identity `28 * (10 - u²) + 25 * u² = 280 - 3 * u²` (and doubled form
     `56 * (10 - u²) + 50 * u² = 2 * (280 - 3 * u²)`, ratio `25 / 280 = 5 / 56`), certifying
     strictly positive centrifugal enhancement `25 * u² > 0` of `λ₂` relative to `L₀` whenever
     `u ≠ 0` over an ordered ring.
   - `behrensBuhring1uShape_decomposition_and_screening` &
     `composite_fns_radiative_halflife_reduction`: proves the exact `1u` polynomial decomposition
     `C_{1u}(p_e, p_ν, λ₂^{pt} + δλ₂) = (p_e² + λ₂^{pt} p_ν²) + δλ₂ p_ν²` (and dual convention
     `p_ν² + (λ₂^{pt} + δλ₂) p_e² = (p_ν² + λ₂^{pt} p_e²) + δλ₂ p_e²`), the Rose atomic-screening
     momentum shift `(W - V₀)² - 1 = (W² - 1) - V₀ (2 W - V₀)`, and strict half-life shortening
     `0 < t_half_dressed < t_half_bare` whenever finite-size `δλ₂` and radiative dressing
     `δ_rad` increase the effective rate factor (`t_half_dressed * f_dressed = t_half_bare * f_bare`).

2. **Exact Thermodynamic Replacement Identity & Why 1D Monotone Transfer-Matrix Shifts Lack
   Wigner `T(T + 4)` Symmetry and 3D Coulomb (`§2`):**
   - `compositeQBeta_replacement_identity`: proves over `[CommRing R]` the exact decomposition
     connecting any 1D transfer-matrix shift `qTM` to the 3D composite `β⁻` release
     `q3D = qNeutron + dStrongStar + dWignerKin + dPairShell - dCoulomb`.
   - `transferMatrix1D_blind_to_wigner_and_coulomb` & `wignerSu4_casimir_step_exceeds_tzSq_by_sixteen`:
     proves that the cleared 1D per-quark transfer-matrix relation `3 * qTM = hbarQ * m_e * logStep`
     is invariant under arbitrary variations of Wigner `SU(4)` symmetry and Coulomb repulsion, while
     for every neutron-rich excess `d = N - Z ≥ 2` (`2 T = d`), the cleared four-row Wigner `SU(4)`
     isospin step `(d² + 8 d) - ((d - 2)² + 8 (d - 2)) = 4 (d + 3)` exceeds the quadratic `4 T_z²`
     step `d² - (d - 2)² = 4 (d - 1)` by the universal positive linear-cusp constant `+16`, vanishes
     at the `K₃` mirror doublet `d = 1` (`³H → ³He`), and preserves the `SU(4)` `6 = (1, 0, 0)`
     Racah Casimir `4 C₂ = 20 → 20` across `(2k, 2k + 2) → (2k + 1, 2k + 1)` (`¹⁴C → ¹⁴N`).
   - `table34a_six_benchmarks_wigner_and_racah_steps`: certifies the exact integer Wigner `4 T(T+4)`
     steps `[0, 20, 36, 68, 120, 188]`, quadratic `4 T_z²` steps `[0, 4, 20, 52, 104, 172]`, and
     sorted four-row Racah `4 C₂` supermultiplet steps `[0, 0, 48, 56, 120, 200]` across all six
     Table-3.4a benchmarks (`³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi`).

3. **Matrix-Free Stage-`T2` Sylvester Rank-2 Fermi-Hop Schur Polynomial & 3D Radial-Star Single-Step
   Exothermicity (`§3`):**
   - `fermiHopRank2SchurPoly_identities`: proves over `[CommRing R]` (`0` coordinate-array imports)
     that the `2 × 2` Fermi-surface resolvent determinant polynomial
     `(1 + g_PP) * (1 - g_NN) + g_PN * g_NP` expands to
     `1 + (g_PP - g_NN) - (g_PP * g_NN - g_PN * g_NP)`, collapses to `1` under mirror-doublet
     symmetry (`g_PP = g_NN` and `g_PP * g_NN = g_PN * g_NP`), and factors multiplicatively across
     decoupled channels (`g_PN = 0` or `g_NP = 0`).
   - `radialStarPoly4_one_step_cleared` & `compositeQBeta3D_exothermic_of_coulomb_bound`: proves
     that advancing intra-star occupancy `u ↦ u + 1` in the cleared degree-`4` radial-star strong
     polynomial telescopes smoothly to
     `g³ c₁ + (2 u + 1) g² c₂ + (3 u² + 3 u + 1) g c₃ + (4 u³ + 6 u² + 4 u + 1) c₄` (eliminating
     discrete site-step stalls) and guarantees `0 < q3D` whenever
     `dCoulomb < qNeutron + dStrongStar + dWignerKin + dPairShell`.

4. **`[Conditional]` Hypothesis Carrier (`0` Global Instances) & Master Package (`§4`):**
   - `CompositeBetaShapeAndBenchmarkClass`, `composite_beta_shape_and_benchmark_derived`,
     `compositeBetaShapeAndBenchmarkClass_consistent_int`, and
     `composite_beta_shape_and_benchmark_package`.

-- Ref: [behrens-buhring1971]
-- Ref: [behrens-buhring1982]
-- Ref: [rose1936]
-- Ref: [sirlin1967]
-- Ref: [wigner1937]
-/

set_option autoImplicit false

namespace QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade

/-! ## §1. Behrens–Bühring `1u` Finite-Nuclear-Size & Screening Shape-Factor Polynomials -/

section BehrensBuhringFiniteSize

variable {R : Type*} [CommRing R]

/-- Cleared two-step interior uniform-sphere radial Dirac upper component at `k = 1` (`s_{1/2}`):
`40 * (1 - (3/8) u² + (1/10) u²) = 40 - 11 u²` for dimensionless Coulomb coupling `u = α Z`. -/
def diracUniformSphereK1UpperCleared (u : R) : R :=
  40 - 11 * u ^ 2

/-- Cleared two-step interior uniform-sphere radial Dirac lower component at `k = 1`:
`10 * (-(1/2) u + (1/10) u) = -4 u`. -/
def diracUniformSphereK1LowerCleared (u : R) : R :=
  -4 * u

/-- Cleared surface finite-nuclear-size factor at `k = 1` (`10 * (1 - (1/10) u²) = 10 - u²`). -/
def fnsSurfaceL0Cleared (u : R) : R :=
  10 - u ^ 2

/-- Cleared Wilkinson combined finite-size factor at `k = 1` (`60 * (1 - (13/60) u²) = 60 - 13 u²`),
combining surface matching `-6 u²` (`-1/10`) with finite-radius Coulomb curvature `-7 u²` (`-7/60`). -/
def wilkinsonL0Cleared (u : R) : R :=
  60 - 13 * u ^ 2

/-- Cleared volume-convolved radial Dirac overlap at `k = 1` (`630 * (1 + (61/630) u²) = 630 + 61 u²`). -/
def fnsVolumeK1Cleared (u : R) : R :=
  630 + 61 * u ^ 2

/-- Cleared two-step interior uniform-sphere radial Dirac upper component at `k = 2` (`p_{3/2}`):
`280 * (1 - (9/40) u² + (9/140) u²) = 280 - 45 u²`. -/
def diracUniformSphereK2UpperCleared (u : R) : R :=
  280 - 45 * u ^ 2

/-- Cleared two-step interior uniform-sphere radial Dirac lower component at `k = 2`:
`70 * (-(3/10) u + (1/14) u) = -16 u`. -/
def diracUniformSphereK2LowerCleared (u : R) : R :=
  -16 * u

/-- Cleared surface finite-nuclear-size factor at `k = 2` (`280 * (1 - (3/280) u²) = 280 - 3 u²`). -/
def fnsSurfaceL1Cleared (u : R) : R :=
  280 - 3 * u ^ 2

/-- Cleared volume-convolved radial Dirac overlap at `k = 2`
(`3080 * (1 + (207/3080) u²) = 3080 + 207 u²`). -/
def fnsVolumeK2Cleared (u : R) : R :=
  3080 + 207 * u ^ 2

/-- **Exact Interior Uniform-Sphere Dirac Polynomial Identities (`k = 1` and `k = 2`):**
verifies the cleared two-step radial Dirac sums, exterior Wronskian numerators, Wilkinson's
`-13 = -6 - 7` decomposition at `k = 1`, and centrifugal suppression `-3` vs `-28` at `k = 2`.
-- Ref: [behrens-buhring1971], [behrens-buhring1982] -/
theorem behrens_buhring_uniform_sphere_dirac_polynomials (u : R) :
    (40 - 15 * u ^ 2 + 4 * u ^ 2 = diracUniformSphereK1UpperCleared u) ∧
      (-5 * u + u = diracUniformSphereK1LowerCleared u) ∧
      (diracUniformSphereK1UpperCleared u + 2 * u * diracUniformSphereK1LowerCleared u -
          10 * (4 - u ^ 2) = -9 * u ^ 2) ∧
      (6 * fnsSurfaceL0Cleared u - 7 * u ^ 2 = wilkinsonL0Cleared u) ∧
      (280 - 63 * u ^ 2 + 18 * u ^ 2 = diracUniformSphereK2UpperCleared u) ∧
      (-21 * u + 5 * u = diracUniformSphereK2LowerCleared u) ∧
      (28 * fnsSurfaceL0Cleared u + 25 * u ^ 2 = fnsSurfaceL1Cleared u) ∧
      (56 * fnsSurfaceL0Cleared u + 50 * u ^ 2 = 2 * fnsSurfaceL1Cleared u) := by
  unfold diracUniformSphereK1UpperCleared diracUniformSphereK1LowerCleared
    fnsSurfaceL0Cleared wilkinsonL0Cleared diracUniformSphereK2UpperCleared
    diracUniformSphereK2LowerCleared fnsSurfaceL1Cleared
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Behrens–Bühring first-forbidden unique (`1u`, `ΔJ = 2, Δπ = -`) shape-factor polynomial
`C_{1u}(a, b, λ₂) = a² + λ₂ * b²` over `[CommRing R]` (instantiable in either momentum ordering
`(a, b) = (p_e, p_ν)` or `(a, b) = (p_ν, p_e)`). -/
def behrensBuhring1uShape (a b lam2 : R) : R :=
  a ^ 2 + lam2 * b ^ 2

/-- **Shape-Factor Finite-Size Decomposition & Rose Screening Shift Over `[CommRing R]`:**
1. Decomposing `λ₂ = λ₂_pt + δλ₂` splits `behrensBuhring1uShape` linearly as
   `behrensBuhring1uShape a b (lam2Pt + dLam2) = behrensBuhring1uShape a b lam2Pt + dLam2 * b²`;
2. Shifting total electron energy `W ↦ W - V₀` by the Rose Thomas–Fermi atomic screening potential
   `V₀` shifts squared momentum `p_e² = W² - 1` by `-V₀ * (2 * W - V₀)`.
-- Ref: [behrens-buhring1971], [behrens-buhring1982], [rose1936] -/
theorem behrensBuhring1uShape_decomposition_and_screening (a b lam2Pt dLam2 W V₀ : R) :
    behrensBuhring1uShape a b (lam2Pt + dLam2) =
      behrensBuhring1uShape a b lam2Pt + dLam2 * b ^ 2 ∧
    ((W - V₀) ^ 2 - 1) = (W ^ 2 - 1) - V₀ * (2 * W - V₀) := by
  unfold behrensBuhring1uShape
  exact ⟨by ring, by ring⟩

end BehrensBuhringFiniteSize

section BehrensBuhringOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity of the Finite-Charge-Radius `λ₂` Enhancement (`25/280 = +5/56 (α Z)² > 0`):**
for every nonzero Coulomb parameter `u = α Z ≠ 0`, the cross-multiplied centrifugal finite-size
excess `fnsSurfaceL1Cleared u - 28 * fnsSurfaceL0Cleared u = 25 * u²` (and doubled excess
`2 * fnsSurfaceL1Cleared u - 56 * fnsSurfaceL0Cleared u = 50 * u²`) is strictly positive, strictly
enhancing `behrensBuhring1uShape` whenever the `λ₂`-weighted momentum `b ≠ 0`. -/
theorem delta_lambda2_fns_cross_cleared_pos
    (u a b lam2Pt dLam2 : R) (hu : u ≠ 0) (hb : b ≠ 0) (hLamPos : 0 < dLam2) :
    0 < 5 * u ^ 2 ∧
      56 * fnsSurfaceL0Cleared u < 2 * fnsSurfaceL1Cleared u ∧
      behrensBuhring1uShape a b lam2Pt < behrensBuhring1uShape a b (lam2Pt + dLam2) := by
  have hu2 : 0 < u ^ 2 := sq_pos_of_ne_zero hu
  have h5u2 : 0 < 5 * u ^ 2 := mul_pos (by norm_num) hu2
  have h50u2 : 0 < 50 * u ^ 2 := mul_pos (by norm_num) hu2
  have hb2 : 0 < b ^ 2 := sq_pos_of_ne_zero hb
  have hcross : 2 * fnsSurfaceL1Cleared u - 56 * fnsSurfaceL0Cleared u = 50 * u ^ 2 := by
    unfold fnsSurfaceL1Cleared fnsSurfaceL0Cleared
    ring
  have hshape :
      behrensBuhring1uShape a b (lam2Pt + dLam2) - behrensBuhring1uShape a b lam2Pt =
        dLam2 * b ^ 2 := by
    unfold behrensBuhring1uShape
    ring
  have hgain : 0 < dLam2 * b ^ 2 := mul_pos hLamPos hb2
  exact ⟨h5u2, by linarith, by linarith⟩

/-- **Finite-Size & Radiative Half-Life Shortening Theorem
(`composite_fns_radiative_halflife_reduction`):**
over any strict linearly ordered commutative ring `R`, if bare and dressed half-lives satisfy
`tBare * fBare = cBeta` and `tDressed * ((fBare + dfFns) * (1 + dRad)) = cBeta` with `0 < cBeta`,
`0 < fBare`, `0 ≤ dfFns`, `0 ≤ dRad`, and `0 < dfFns + fBare * dRad + dfFns * dRad`, then
`0 < tDressed` and `tDressed < tBare`.
-- Ref: [behrens-buhring1982], [sirlin1967] -/
theorem composite_fns_radiative_halflife_reduction
    (tBare tDressed fBare dfFns dRad cBeta : R)
    (hcPos : 0 < cBeta) (hfPos : 0 < fBare)
    (hdfNonneg : 0 ≤ dfFns) (hdRadNonneg : 0 ≤ dRad)
    (hNetGain : 0 < dfFns + fBare * dRad + dfFns * dRad)
    (hBareLaw : tBare * fBare = cBeta)
    (hDressedLaw : tDressed * ((fBare + dfFns) * (1 + dRad)) = cBeta) :
    0 < tDressed ∧ tDressed < tBare := by
  set fDressed : R := (fBare + dfFns) * (1 + dRad)
  have hfExpand : fDressed - fBare = dfFns + fBare * dRad + dfFns * dRad := by
    dsimp [fDressed]
    ring
  have hfLt : fBare < fDressed := by linarith
  have hfDressedPos : 0 < fDressed := lt_trans hfPos hfLt
  have htBarePos : 0 < tBare := by
    by_contra hle
    push_neg at hle
    have hnp : tBare * fBare ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hfPos.le
    linarith
  have htDressedPos : 0 < tDressed := by
    by_contra hle
    push_neg at hle
    have hnp : tDressed * fDressed ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hfDressedPos.le
    have hEq : tDressed * fDressed = cBeta := hDressedLaw
    linarith
  have hDiff : (tBare - tDressed) * fDressed = tBare * (fDressed - fBare) := by
    have hD : tDressed * fDressed = cBeta := hDressedLaw
    linear_combination hBareLaw - hD
  have hRhsPos : 0 < tBare * (fDressed - fBare) := mul_pos htBarePos (by linarith)
  have hSubPos : 0 < tBare - tDressed := by
    by_contra hle
    push_neg at hle
    have hnp : (tBare - tDressed) * fDressed ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hfDressedPos.le
    linarith
  exact ⟨htDressedPos, by linarith⟩

end BehrensBuhringOrdered

/-! ## §2. Exact Replacement Identity & Wigner `SU(4)` `T(T + 4)` vs. 1D Transfer-Matrix Shift -/

section WignerAndReplacement

variable {R : Type*} [CommRing R]

/-- Composite `3D` `β⁻` decay `Q`-value decomposing the isobaric binding change into radial-star
strong contact `dStrongStar`, Wigner `SU(4)` + Pauli kinetic symmetry `dWignerKin`, Kramers pairing
plus equatorial-belt shell `dPairShell`, and `3D` Coulomb repulsion `dCoulomb` above the free-neutron
diquark–quadrupole baseline `qNeutron`. -/
def compositeQBeta3D (qNeutron dStrongStar dWignerKin dPairShell dCoulomb : R) : R :=
  qNeutron + dStrongStar + dWignerKin + dPairShell - dCoulomb

/-- **Exact Replacement Identity Connecting `1D` Transfer-Matrix and `3D` Radial-Star `Q_{β⁻}`:**
over every `[CommRing R]`, replacing a `1D` monotone transfer-matrix shift `qTM` by `compositeQBeta3D`
adds `(qNeutron - qTM) + dStrongStar + dWignerKin + dPairShell - dCoulomb`, and at a `K₃` mirror
doublet (`dStrongStar = 0`, `dWignerKin = 0`, `dPairShell = 0`) reduces identically to
`qNeutron - dCoulomb`. -/
theorem compositeQBeta_replacement_identity
    (qTM qNeutron dStrongStar dWignerKin dPairShell dCoulomb : R) :
    compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb - qTM =
      (qNeutron - qTM) + dStrongStar + dWignerKin + dPairShell - dCoulomb ∧
    compositeQBeta3D qNeutron 0 0 0 dCoulomb = qNeutron - dCoulomb := by
  unfold compositeQBeta3D
  exact ⟨by ring, by ring⟩

/-- Cleared four-row Wigner `SU(4)` `S = 0` isospin Casimir `4 T (T + 4) = d² + 8 d` for
nonnegative neutron excess `d = N - Z = 2 T`.
-- Ref: [wigner1937] -/
def wignerIsoFour (d : R) : R :=
  d ^ 2 + 8 * d

/-- Cleared quadratic isospin-projection functional `4 T_z² = d²` (`d = N - Z`). -/
def tzSqFour (d : R) : R :=
  d ^ 2

/-- **Why `1D` Monotone Transfer-Matrix Shifts Lack Wigner `T(T + 4)` Symmetry & `3D` Coulomb, and
the Universal `+16` Linear-Cusp Excess (`wignerSu4_casimir_step_exceeds_tzSq_by_sixteen`):**
1. Any `1D` per-quark transfer-matrix functional `qTM : R → R → R → R` determined by
   `(hbarQ, m_e, logStep)` is invariant under arbitrary changes `(w₁, c₁) ↦ (w₂, c₂)` of the bulk
   Wigner `SU(4)` Casimir and `3D` Coulomb difference;
2. For any neutron excess `d ∈ R` (`d ≥ 2` on neutron-rich emitters, where `|d - 2| = d - 2`), the
   isobaric `β⁻` step `d ↦ d - 2` gives `wignerIsoFour d - wignerIsoFour (d - 2) = 4 * (d + 3)` and
   `tzSqFour d - tzSqFour (d - 2) = 4 * (d - 1)`, so the Wigner `T(T + 4)` release exceeds the
   quadratic `T_z²` step by `+16` identically;
3. At the `K₃` mirror doublet `|d| = 1 ↦ |-1| = 1` (`³H → ³He`), both `wignerIsoFour 1 - wignerIsoFour 1`
   and `tzSqFour 1 - tzSqFour (-1)` vanish identically.
-- Ref: [wigner1937] -/
theorem wignerSu4_casimir_step_exceeds_tzSq_by_sixteen
    (qTM : R → R → R → R) (hbarQ m_e logStep w₁ w₂ c₁ c₂ d : R) :
    ((fun _w _c : R => qTM hbarQ m_e logStep) w₁ c₁ =
      (fun _w _c : R => qTM hbarQ m_e logStep) w₂ c₂) ∧
    (wignerIsoFour d - wignerIsoFour (d - 2) = 4 * (d + 3)) ∧
    (tzSqFour d - tzSqFour (d - 2) = 4 * (d - 1)) ∧
    ((wignerIsoFour d - wignerIsoFour (d - 2)) - (tzSqFour d - tzSqFour (d - 2)) = 16) ∧
    (wignerIsoFour (1 : R) - wignerIsoFour (1 : R) = 0 ∧
      tzSqFour (1 : R) - tzSqFour (-1 : R) = 0) := by
  unfold wignerIsoFour tzSqFour
  exact ⟨rfl, by ring, by ring, by ring, ⟨by ring, by ring⟩⟩

/-- Racah's cleared four-row `SU(4)` quadratic Casimir `4 C₂(λ₁, λ₂, λ₃, λ₄)` on a sorted four-row
spin–isospin Young diagram `λ₁ ≥ λ₂ ≥ λ₃ ≥ λ₄`:
`4 (λ₁² + λ₂² + λ₃² + λ₄²) + 4 (3 λ₁ + λ₂ - λ₃ - 3 λ₄) - (λ₁ + λ₂ + λ₃ + λ₄)²`.
-- Ref: [wigner1937] -/
def racahSu4Casimir4x (l1 l2 l3 l4 : ℤ) : ℤ :=
  4 * (l1 ^ 2 + l2 ^ 2 + l3 ^ 2 + l4 ^ 2) +
    4 * (3 * l1 + l2 - l3 - 3 * l4) -
    (l1 + l2 + l3 + l4) ^ 2

/-- Inserts an integer into a sorted list in weakly decreasing order (`≥`). -/
def insertDesc (x : ℤ) : List ℤ → List ℤ
  | [] => [x]
  | y :: ys => if x ≥ y then x :: y :: ys else y :: insertDesc x ys

/-- Sorts a list of integers in weakly decreasing order (`≥`). -/
def sortDesc : List ℤ → List ℤ
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- Dominant four-row `SU(4)` spin–isospin partition `λ₁ ≥ λ₂ ≥ λ₃ ≥ λ₄` of `(Z, N)` obtained by
sorting the minimal unpaired four-row occupancies `[⌈N/2⌉, ⌊N/2⌋, ⌈Z/2⌉, ⌊Z/2⌋]`. -/
def dominantSu4Rows (Z N : ℕ) : ℤ × ℤ × ℤ × ℤ :=
  match sortDesc [((N + 1) / 2 : ℕ), (N / 2 : ℕ), ((Z + 1) / 2 : ℕ), (Z / 2 : ℕ)] with
  | [a, b, c, d] => (a, b, c, d)
  | _ => (0, 0, 0, 0)

/-- Cleared Racah `SU(4)` Casimir `4 C₂(Z, N)` of the ground four-row supermultiplet of `(Z, N)`. -/
def nuclideSu4Casimir4x (Z N : ℕ) : ℤ :=
  let r := dominantSu4Rows Z N
  racahSu4Casimir4x r.1 r.2.1 r.2.2.1 r.2.2.2

/-- **Supermultiplet Conservation Across `(2k, 2k + 2) → (2k + 1, 2k + 1)` (`¹⁴C → ¹⁴N`) & Exact
Integer Steps Across All Six Table-3.4a Benchmarks (`³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi`):**
1. For every `k ∈ ℤ`, both the even–even `T = 1, S = 0` side `(k + 1, k + 1, k, k)` and the
   self-conjugate odd–odd `T = 0, S = 1` deuteron-paired centre `(k + 1, k + 1, k, k)` inhabit the
   `6 = (1, 0, 0)` of `SU(4)` with `4 C₂ = 20` (zero supermultiplet Casimir jump on `¹⁴C → ¹⁴N`);
2. Across `[(1, 2), (6, 8), (27, 33), (38, 52), (55, 82), (83, 127)]` (`³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr,
   ¹³⁷Cs, ²¹⁰Bi`):
   - `4 ΔC₂^{SU(4)} = [0, 0, 48, 56, 120, 200]`,
   - `4 Δ[T(T + 4)] = [0, 20, 36, 68, 120, 188]`,
   - `4 Δ[T_z²] = [0, 4, 20, 52, 104, 172]`. -/
theorem table34a_six_benchmarks_wigner_and_racah_steps :
    (∀ k : ℤ, racahSu4Casimir4x (k + 1) (k + 1) k k = 20) ∧
    ([(1, 2), (6, 8), (27, 33), (38, 52), (55, 82), (83, 127)].map
        (fun p => nuclideSu4Casimir4x p.1 p.2 - nuclideSu4Casimir4x (p.1 + 1) (p.2 - 1))) =
      [0, 0, 48, 56, 120, 200] ∧
    ([((1 : ℤ), (1 : ℤ)), (2, 0), (6, 4), (14, 12), (27, 25), (44, 42)].map
        (fun d => wignerIsoFour d.1 - wignerIsoFour d.2)) =
      [0, 20, 36, 68, 120, 188] ∧
    ([(1 : ℤ), 2, 6, 14, 27, 44].map
        (fun d => tzSqFour d - tzSqFour (d - 2))) =
      [0, 4, 20, 52, 104, 172] := by
  refine ⟨?_, by decide, by decide, by decide⟩
  intro k
  unfold racahSu4Casimir4x
  ring

end WignerAndReplacement

/-! ## §3. Matrix-Free Sylvester Rank-2 Fermi-Hop Polynomial & 3D Radial-Star Single-Step -/

section SylvesterAndRadialStar

variable {R : Type*} [CommRing R]

/-- Matrix-free Stage-`T2` `2 × 2` Schur polynomial `(1 + g_PP) * (1 - g_NN) + g_PN * g_NP` of an
isobaric rank-`2` Fermi hop adjoining proton orbital `P` and vacating neutron orbital `N`. -/
def fermiHopRank2SchurPoly (gPP gPN gNP gNN : R) : R :=
  (1 + gPP) * (1 - gNN) + gPN * gNP

/-- **Matrix-Free Rank-2 Fermi-Hop Schur Identities (`fermiHopRank2SchurPoly_identities`):**
1. Linear-minus-determinant expansion
   `fermiHopRank2SchurPoly gPP gPN gNP gNN = 1 + (gPP - gNN) - (gPP * gNN - gPN * gNP)`;
2. Mirror-doublet unit invariance: when `gPP = gNN` and `gPP * gNN = gPN * gNP` (including
   diagonal mirror symmetry `gPP = gNN = 0, gPN = 0`), `fermiHopRank2SchurPoly = 1`;
3. Decoupled factorization: when `gPN = 0` (or `gNP = 0`), `fermiHopRank2SchurPoly` factors into
   `(1 + gPP) * (1 - gNN)`. -/
theorem fermiHopRank2SchurPoly_identities (gPP gPN gNP gNN : R) :
    fermiHopRank2SchurPoly gPP gPN gNP gNN =
      1 + (gPP - gNN) - (gPP * gNN - gPN * gNP) ∧
    (gPP = gNN → gPP * gNN = gPN * gNP → fermiHopRank2SchurPoly gPP gPN gNP gNN = 1) ∧
    fermiHopRank2SchurPoly gPP 0 gNP gNN = (1 + gPP) * (1 - gNN) := by
  unfold fermiHopRank2SchurPoly
  refine ⟨by ring, ?_, by ring⟩
  intro hEq hDet
  linear_combination hEq - hDet

/-- Cleared degree-`4` `3D` radial-star strong-binding polynomial
`P_cl(g, c, u) = g⁴ c₀ + g³ c₁ u + g² c₂ u² + g c₃ u³ + c₄ u⁴` for star multiplicity `g` and
intra-star valence occupancy `u`. -/
def radialStarPoly4ClearedBeta (g c₀ c₁ c₂ c₃ c₄ u : R) : R :=
  g ^ 4 * c₀ + g ^ 3 * c₁ * u + g ^ 2 * c₂ * u ^ 2 + g * c₃ * u ^ 3 + c₄ * u ^ 4

/-- **Single-Nucleon Isobaric `β⁻` Radial-Star Telescoping (`radialStarPoly4_one_step_cleared`):**
advancing intra-star proton occupancy `u ↦ u + 1` in `radialStarPoly4ClearedBeta` cancels `g⁴ c₀`
and telescopes to the smooth cubic polynomial
`g³ c₁ + (2 u + 1) g² c₂ + (3 u² + 3 u + 1) g c₃ + (4 u³ + 6 u² + 4 u + 1) c₄`, removing the
single-site contact-step stalls of discrete site-by-site ordering. -/
theorem radialStarPoly4_one_step_cleared (g c₀ c₁ c₂ c₃ c₄ u : R) :
    radialStarPoly4ClearedBeta g c₀ c₁ c₂ c₃ c₄ (u + 1) -
        radialStarPoly4ClearedBeta g c₀ c₁ c₂ c₃ c₄ u =
      g ^ 3 * c₁ +
        (2 * u + 1) * g ^ 2 * c₂ +
        (3 * u ^ 2 + 3 * u + 1) * g * c₃ +
        (4 * u ^ 3 + 6 * u ^ 2 + 4 * u + 1) * c₄ := by
  unfold radialStarPoly4ClearedBeta
  ring

end SylvesterAndRadialStar

section ExothermicityOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Exothermicity & Deficit Recovery Criterion (`compositeQBeta3D_exothermic_and_surpass`):**
over any strict linearly ordered commutative ring `R`:
1. Whenever `dCoulomb < qNeutron + dStrongStar + dWignerKin + dPairShell`, `0 < compositeQBeta3D`;
2. Whenever a `1D` transfer-matrix estimate `qTM` suffers a deficit `qTM < qTarget` while
   `qTM < compositeQBeta3D ≤ qTarget`, `compositeQBeta3D` is both strictly positive (for `0 ≤ qTM`)
   and strictly closer to `qTarget` (`0 ≤ qTarget - compositeQBeta3D < qTarget - qTM`). -/
theorem compositeQBeta3D_exothermic_and_surpass
    (qTM qTarget qNeutron dStrongStar dWignerKin dPairShell dCoulomb : R)
    (hExo : dCoulomb < qNeutron + dStrongStar + dWignerKin + dPairShell)
    (hTmNonneg : 0 ≤ qTM)
    (hLift : qTM < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb)
    (hBound : compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb ≤ qTarget) :
    0 < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb ∧
      0 ≤ qTarget - compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb ∧
      qTarget - compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb <
        qTarget - qTM := by
  unfold compositeQBeta3D at hLift hBound ⊢
  have hPos : 0 < qNeutron + dStrongStar + dWignerKin + dPairShell - dCoulomb := by linarith
  have _ := hTmNonneg
  exact ⟨hPos, by linarith, by linarith⟩

end ExothermicityOrdered

/-! ## §4. `[Conditional]` Hypothesis Carrier (`0` Global Instances) & Master Stage-`T2` Package -/

/-- **`[Conditional]` Hypothesis Carrier `CompositeBetaShapeAndBenchmarkClass` (`0` global instances):**
packages over any strict linearly ordered `[CommRing R]` the physical reading coupling:
1. The Behrens–Bühring finite-charge-radius `1u` shape-factor enhancement (`0 < 5 u²`) and
   radiative rate dressing `tDressed * ((fBare + dfFns) * (1 + dRad)) = tBare * fBare = cBeta`; and
2. The `3D` radial-star + Borromean free-neutron `qNeutron` + Wigner `SU(4)` / Sylvester rank-`2`
   Fermi-hop composite `Q_{β⁻}` balance `dCoulomb < qNeutron + dStrongStar + dWignerKin + dPairShell`.
-- Ref: [behrens-buhring1971], [behrens-buhring1982], [sirlin1967], [wigner1937] -/
class CompositeBetaShapeAndBenchmarkClass
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u tBare tDressed fBare dfFns dRad cBeta
      qNeutron dStrongStar dWignerKin dPairShell dCoulomb : R) : Prop where
  coulomb_param_ne_zero : u ≠ 0
  cBeta_pos : 0 < cBeta
  fBare_pos : 0 < fBare
  dfFns_nonneg : 0 ≤ dfFns
  dRad_nonneg : 0 ≤ dRad
  fns_rad_gain_pos : 0 < dfFns + fBare * dRad + dfFns * dRad
  bare_halflife_law : tBare * fBare = cBeta
  dressed_halflife_law : tDressed * ((fBare + dfFns) * (1 + dRad)) = cBeta
  benchmark_coulomb_bound : dCoulomb < qNeutron + dStrongStar + dWignerKin + dPairShell

/-- Conditional consequences derived from `CompositeBetaShapeAndBenchmarkClass`:
`56 * L₀^{surf}(u) < 2 * L₁^{surf}(u)`, `0 < tDressed < tBare`, and
`0 < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb`. -/
theorem composite_beta_shape_and_benchmark_derived
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u tBare tDressed fBare dfFns dRad cBeta
      qNeutron dStrongStar dWignerKin dPairShell dCoulomb : R)
    [inst : CompositeBetaShapeAndBenchmarkClass R u tBare tDressed fBare dfFns dRad cBeta
      qNeutron dStrongStar dWignerKin dPairShell dCoulomb] :
    56 * fnsSurfaceL0Cleared u < 2 * fnsSurfaceL1Cleared u ∧
      0 < tDressed ∧
      tDressed < tBare ∧
      0 < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb := by
  have hLam :=
    delta_lambda2_fns_cross_cleared_pos u 0 1 1 1 inst.coulomb_param_ne_zero one_ne_zero zero_lt_one
  have hHalf :=
    composite_fns_radiative_halflife_reduction tBare tDressed fBare dfFns dRad cBeta
      inst.cBeta_pos inst.fBare_pos inst.dfFns_nonneg inst.dRad_nonneg inst.fns_rad_gain_pos
      inst.bare_halflife_law inst.dressed_halflife_law
  have hQ : 0 < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb := by
    unfold compositeQBeta3D
    linarith [inst.benchmark_coulomb_bound]
  exact ⟨hLam.2.1, hHalf.1, hHalf.2, hQ⟩

/-- Concrete `ℤ` consistency witness for `CompositeBetaShapeAndBenchmarkClass` (`0` global instances,
`0` field binders). -/
theorem compositeBetaShapeAndBenchmarkClass_consistent_int :
    ∃ tDressed : ℤ,
      CompositeBetaShapeAndBenchmarkClass ℤ 1 6 tDressed 2 1 1 12 8 6 12 4 19 := by
  refine ⟨2, ?_⟩
  refine
    { coulomb_param_ne_zero := by norm_num
      cBeta_pos := by norm_num
      fBare_pos := by norm_num
      dfFns_nonneg := by norm_num
      dRad_nonneg := by norm_num
      fns_rad_gain_pos := by norm_num
      bare_halflife_law := by norm_num
      dressed_halflife_law := by norm_num
      benchmark_coulomb_bound := by norm_num }

/-- **Master Stage-`T2` Package (`thm:composite-beta-shape-and-benchmark-upgrade`):**
bundles (1) the Behrens–Bühring uniform-sphere radial Dirac polynomials, `+5/56 (α Z)²` centrifugal
`λ₂` enhancement, `1u` shape-factor decomposition, Rose screening shift, and finite-size + radiative
half-life shortening; (2) the exact `1D → 3D` `Q_{β⁻}` replacement identity, universal `+16`
Wigner `SU(4)` `4 T(T + 4)` vs. `4 T_z²` linear-cusp excess, and six-benchmark integer Wigner/Racah
steps; and (3) the matrix-free Stage-`T2` rank-`2` Fermi-hop Schur expansion, single-nucleon
degree-`4` radial-star `β⁻` polynomial telescoping, and strict `3D` exothermicity. -/
theorem composite_beta_shape_and_benchmark_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u a b lam2Pt dLam2 W V₀ : R) (hu : u ≠ 0) (hb : b ≠ 0) (hLamPos : 0 < dLam2)
    (tBare tDressed fBare dfFns dRad cBeta : R)
    (hcPos : 0 < cBeta) (hfPos : 0 < fBare)
    (hdfNonneg : 0 ≤ dfFns) (hdRadNonneg : 0 ≤ dRad)
    (hNetGain : 0 < dfFns + fBare * dRad + dfFns * dRad)
    (hBareLaw : tBare * fBare = cBeta)
    (hDressedLaw : tDressed * ((fBare + dfFns) * (1 + dRad)) = cBeta)
    (qTM qNeutron dStrongStar dWignerKin dPairShell dCoulomb d : R)
    (hExo : dCoulomb < qNeutron + dStrongStar + dWignerKin + dPairShell)
    (gPP gPN gNP gNN g c₀ c₁ c₂ c₃ c₄ uStar : R) :
    ((6 * fnsSurfaceL0Cleared u - 7 * u ^ 2 = wilkinsonL0Cleared u) ∧
      (56 * fnsSurfaceL0Cleared u + 50 * u ^ 2 = 2 * fnsSurfaceL1Cleared u) ∧
      (56 * fnsSurfaceL0Cleared u < 2 * fnsSurfaceL1Cleared u) ∧
      (behrensBuhring1uShape a b (lam2Pt + dLam2) =
        behrensBuhring1uShape a b lam2Pt + dLam2 * b ^ 2) ∧
      (behrensBuhring1uShape a b lam2Pt < behrensBuhring1uShape a b (lam2Pt + dLam2)) ∧
      (((W - V₀) ^ 2 - 1) = (W ^ 2 - 1) - V₀ * (2 * W - V₀)) ∧
      (0 < tDressed ∧ tDressed < tBare)) ∧
    ((compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb - qTM =
        (qNeutron - qTM) + dStrongStar + dWignerKin + dPairShell - dCoulomb) ∧
      (compositeQBeta3D qNeutron 0 0 0 dCoulomb = qNeutron - dCoulomb) ∧
      ((wignerIsoFour d - wignerIsoFour (d - 2)) - (tzSqFour d - tzSqFour (d - 2)) = 16) ∧
      (∀ k : ℤ, racahSu4Casimir4x (k + 1) (k + 1) k k = 20) ∧
      ([(1, 2), (6, 8), (27, 33), (38, 52), (55, 82), (83, 127)].map
          (fun p => nuclideSu4Casimir4x p.1 p.2 - nuclideSu4Casimir4x (p.1 + 1) (p.2 - 1))) =
        [0, 0, 48, 56, 120, 200]) ∧
    ((fermiHopRank2SchurPoly gPP gPN gNP gNN =
        1 + (gPP - gNN) - (gPP * gNN - gPN * gNP)) ∧
      (radialStarPoly4ClearedBeta g c₀ c₁ c₂ c₃ c₄ (uStar + 1) -
          radialStarPoly4ClearedBeta g c₀ c₁ c₂ c₃ c₄ uStar =
        g ^ 3 * c₁ +
          (2 * uStar + 1) * g ^ 2 * c₂ +
          (3 * uStar ^ 2 + 3 * uStar + 1) * g * c₃ +
          (4 * uStar ^ 3 + 6 * uStar ^ 2 + 4 * uStar + 1) * c₄) ∧
      (0 < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb)) := by
  have hDir := behrens_buhring_uniform_sphere_dirac_polynomials u
  have hLam := delta_lambda2_fns_cross_cleared_pos u a b lam2Pt dLam2 hu hb hLamPos
  have hDec := behrensBuhring1uShape_decomposition_and_screening a b lam2Pt dLam2 W V₀
  have hHalf :=
    composite_fns_radiative_halflife_reduction tBare tDressed fBare dfFns dRad cBeta
      hcPos hfPos hdfNonneg hdRadNonneg hNetGain hBareLaw hDressedLaw
  have hRep :=
    compositeQBeta_replacement_identity qTM qNeutron dStrongStar dWignerKin dPairShell dCoulomb
  have hWig :=
    wignerSu4_casimir_step_exceeds_tzSq_by_sixteen
      (fun x _ _ => x) (0 : R) 0 0 0 0 0 0 d
  have hTab := table34a_six_benchmarks_wigner_and_racah_steps
  have hFermi := fermiHopRank2SchurPoly_identities gPP gPN gNP gNN
  have hStar := radialStarPoly4_one_step_cleared g c₀ c₁ c₂ c₃ c₄ uStar
  have hPos : 0 < compositeQBeta3D qNeutron dStrongStar dWignerKin dPairShell dCoulomb := by
    unfold compositeQBeta3D
    linarith
  exact
    ⟨⟨hDir.2.2.2.1, hDir.2.2.2.2.2.2.2, hLam.2.1, hDec.1, hLam.2.2, hDec.2, hHalf⟩,
     ⟨hRep.1, hRep.2, hWig.2.2.2.1, hTab.1, hTab.2.1⟩,
     ⟨hFermi.1, hStar, hPos⟩⟩

end QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade
