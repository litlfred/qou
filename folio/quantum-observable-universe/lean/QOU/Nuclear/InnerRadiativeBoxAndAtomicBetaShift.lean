/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.InnerRadiativeBoxAlgebra
import QOU.Core.ElectroweakBosonThresholdsAndWeinberg
import QOU.StandardModel.NeutronInnerCharges
import Mathlib.Tactic

/-!
# Pre-Fibre Inner `γW` Radiative Box, Axial Born Dressing, & Atomic Electron-Binding Beta Shift

Stage-`T2` pre-fibre `[CommRing R]` and `[IsStrictOrderedRing R]` formalization of the cleared
multiplicative radiative factorization of free-neutron `τ_n` and superallowed `0⁺ → 0⁺` `ℱt`,
the convention-free inner `γW` box logarithm and Kinoshita–Lee–Nauenberg (KLN) outer infrared
double-log cancellation (Sirlin 1967, eq. 20c; Sirlin 1978; Marciano–Sirlin 2006), the `SU(6)`
constituent elastic Born `γW` box constants (`C_Born^V`, `C_Born^A`, and universal positivity of
the axial-minus-vector shift `δ_RC^{λ,Born}`), and the opposite-sign atomic electron-binding
endpoint shift `ΔB_e(Z)` between `β⁻` (`Z → Z + 1`) and `β⁺` (`Z + 1 → Z`) decays:

1. **§1 Cleared Radiative-Dressed `ℱt` & Free-Neutron Vector/Axial Rate Factorization:**
   - Exact cleared multiplicative composition of outer Wilkinson `(1 + δ_R')`, nuclear-structure
     isospin `(1 + δ_NS - δ_C)`, and universal inner `γW` box `(1 + Δ_R^V)` on superallowed `ℱt`
     (`superallowedFtClearedLaw`), and vector-plus-axial factorization
     `neutronRadKernel gV gA0 dOut dRV dLam = (1 + dOut) (gV² (1 + Δ_R^V) + 3 (g_A⁽⁰⁾)² (1 + Δ_R^A))`
     with `(1 + Δ_R^A) = (1 + Δ_R^V) (1 + δ_RC^λ)²` (`axialDressedFactor_sub_vector`).
   - Stage-`T2` division-free upgrade of the `τ_n / ℱt` rate-ratio identity over arbitrary
     `[CommRing R]` (`cleared_neutron_superallowed_rate_ratio` and
     `cleared_rate_ratio_indep_cabibbo_and_inner`), proving exact cancellation of `|V_ud|²` and
     `(1 + Δ_R^V)` while isolating `(1 + δ_RC^λ)²`.
   - Ordered-ring sign and direction theorems (`superallowed_ft_lt_tree_of_pos_inner`,
     `neutronRadKernel_lt_of_pos_inner`, `neutronRadKernel_lt_of_pos_axial`,
     `cleared_lifetime_strict_decrease`): `Δ_R^V > 0` and `δ_RC^λ ≥ 0` strictly lower predicted
     `ℱt` from its tree-level value and strictly lower predicted `τ_n` from its outer-only value.

2. **§2 Convention-Free Inner `γW` Log Invariant, UV/IR Scale Separation & Sirlin (1967) KLN Law:**
   - `innerBox_axialCoeff_of_determinant`: from trivialized `Λ⁵(V ⊕ W*)` determinant
     `2 y_V + 3 y_W = 0` and one neutral lepton `Q_ℓ² = 1`, the quark-doublet mean charge
     `Q̄ = y_V + y_W` satisfies `-6 Q̄ Q_ℓ = 1` and `3 - 6 Q̄ Q_ℓ = 4` (`2 α / π` UV enhancement).
   - `uv_ir_nucleon_mass_log_cancels`: combining Sirlin's outer `3 ln(m_p / m_e)` and inner
     `3 ln(M_Z / m_p)` cancels the intermediate nucleon scale `m_p` identically.
   - `sirlin1967_kln_double_log_cancels` & `sirlin1967_relativistic_outer_moments_exact`: exact
     `[CommRing R]` cancellation of `+48 L² - 48 L² = 0` (`L = ln(2 E_m)`) between real soft
     Bremsstrahlung and virtual vertex-Spence terms, plus constructive `ℚ` harmonic-moment proof
     of Sirlin's 1967 relativistic outer spectrum average `ḡ_rel(M, E_m) = 3 ln(M / (2 E_m)) + 81/10 - 4π²/3`.

3. **§3 Zero-Fit `SU(6)` Constituent Elastic Born `γW` Box & Universal Positivity of `δ_RC^{λ,Born}`:**
   - Constituent nuclear-magneton moments `(μ_p⁽⁰⁾, μ_n⁽⁰⁾) = (3, -2)` from cleared quark charges
     `(e_{3,u}, e_{3,d}) = (2, -1)` have `G`-independent isoscalar sum `μ_p⁽⁰⁾ + μ_n⁽⁰⁾ = 1`,
     isovector difference `μ_p⁽⁰⁾ - μ_n⁽⁰⁾ = 5`, and Hayen elastic spin-Born sum `2 μ_p⁽⁰⁾ = 6`.
   - `axialMinusVectorBornSym3Cleared_eq_pos_poly` & `axialMinusVectorBornSym3Cleared_pos`:
     for `g_A⁽⁰⁾(q) = 5 [3]_q / (3 [2]_q²)`, the cleared axial-minus-vector Born numerator
     `162 [2]_q⁴ - 75 [3]_q²` factors identically as `3 (29 h⁴ + 282 h² + 639)` (`h = q - q⁻¹`),
     which is strictly positive for every invertible `q` in every strict ordered commutative ring.
   - `axialMinusVectorBornSharedGCleared_pos_of_h_sq_le_seven`: strict positivity also holds on the
     shared-`G` axial form `g_A^shared(q) = (3 [3]_q - 4) / [2]_q²` whenever `h² ≤ 7`.

4. **§4 Opposite-Sign Atomic Electron-Binding Shift `ΔB_e(Z)` & Thomas–Fermi `Z⁷` Convexity:**
   - `atomic_beta_opposite_sign_shifts`: neutral-atom mass differences carry `+ΔB_e(Z)` relative to
     bare-nuclear `Q_{β⁻}^bare` on `β⁻` (`Z → Z + 1`) and `-ΔB_e(Z)` relative to bare-nuclear
     `Q_{β⁺}^bare` on `β⁺` (`Z + 1 → Z`, `Q_EC - 2 m_e`), reducing to `+B_e(1)` (the hydrogen
     Rydberg binding energy) for free-neutron decay (`Z = 0 → 1`, `B_e(0) = 0`).
   - `betaPlus_atomic_shift_lowers_endpoint_and_sargent5`: for `B_e(Z) < B_e(Z + 1)`, atomic
     electron binding strictly lowers the `β⁺` positron kinetic endpoint and fifth-power Sargent
     phase-space monomial `(W_0 - 1)⁵` across superallowed `0⁺ → 0⁺` `β⁺` emitters.
   - `thomasFermi_z7_strict_convex`: `(Z + 2)⁷ - 2 (Z + 1)⁷ + Z⁷ > 0` for all `Z : ℕ`.

5. **§5 Stage-`T2` Conditional Bridge Class (`0` Global Instances) & Rational Witness Over `ℚ`:**
   - `InnerGammaWRadiativeBoxAndAtomicShiftClass` (explicit hypothesis bundle, `0` global instances)
     with conditional discharge theorems and nontrivial rational consistency witness at `q = 2`.

-- Ref: [sirlin1967] A. Sirlin, Phys. Rev. 164 (1967) 1767–1775.
-- Ref: [sirlin1978] A. Sirlin, Rev. Mod. Phys. 50 (1978) 573–591.
-- Ref: [marciano-sirlin2006] W. J. Marciano, A. Sirlin, Phys. Rev. Lett. 96 (2006) 032002.
-- Ref: [wilkinson1982] D. H. Wilkinson, Nucl. Phys. A 377 (1982) 474–504.
-- Ref: [cirigliano-et-al2022] V. Cirigliano et al., Phys. Rev. Lett. 129 (2022) 121801.
-- Ref: [hardy-towner2020] J. C. Hardy, I. S. Towner, Phys. Rev. C 102 (2020) 045501.
-/

set_option autoImplicit false

namespace QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift

open QOU.Core.InnerRadiativeBoxAlgebra (bracketOf bracketOf_scale affine_shift)
open QOU.StandardModel.NeutronInnerRadiativeBox (axialLogCoeff leadingLogCoeff)

/-! ## §1. Cleared Radiative-Dressed `ℱt` & Free-Neutron Vector/Axial Rate Factorization -/

section RadiativeFactorization

variable {R : Type*} [CommRing R]

/-- Multiplicative superallowed `0⁺ → 0⁺` radiative and isospin-breaking dressing factor
`(1 + δ_R') (1 + δ_NS - δ_C) (1 + Δ_R^V)`. -/
def superallowedDressing (dOut dNS dC dRV : R) : R :=
  (1 + dOut) * (1 + dNS - dC) * (1 + dRV)

/-- Cleared superallowed comparative half-life relation `ℱt_rad · (1 + Δ_R^V) = ℱt_tree`. -/
def superallowedFtClearedLaw (FtRad FtTree dRV : R) : Prop :=
  FtRad * (1 + dRV) = FtTree

/-- Cleared transition-to-`ℱt` superallowed relation
`ft · (1 + δ_R') (1 + δ_NS - δ_C) = ℱt_rad` combined with `ℱt_rad · (1 + Δ_R^V) = ℱt_tree`. -/
theorem superallowed_ft_to_tree_cleared (ft FtRad FtTree dOut dNS dC dRV : R)
    (hFt : ft * ((1 + dOut) * (1 + dNS - dC)) = FtRad)
    (hLaw : superallowedFtClearedLaw FtRad FtTree dRV) :
    ft * superallowedDressing dOut dNS dC dRV = FtTree := by
  unfold superallowedFtClearedLaw at hLaw
  unfold superallowedDressing
  calc
    ft * ((1 + dOut) * (1 + dNS - dC) * (1 + dRV))
        = (ft * ((1 + dOut) * (1 + dNS - dC))) * (1 + dRV) := by ring
    _ = FtRad * (1 + dRV) := by rw [hFt]
    _ = FtTree := hLaw

/-- Effective inner axial radiative factor `1 + Δ_R^A := (1 + Δ_R^V) (1 + δ_RC^λ)²` corresponding
to the radiatively dressed axial-to-vector ratio `λ = g_A⁽⁰⁾ (1 + δ_RC^λ)`. -/
def axialDressedFactor (dRV dLam : R) : R :=
  (1 + dRV) * (1 + dLam) ^ 2

/-- Exact algebraic splitting between inner axial and inner vector radiative factors:
`(1 + Δ_R^A) - (1 + Δ_R^V) = (1 + Δ_R^V) · δ_RC^λ · (2 + δ_RC^λ)`. -/
theorem axialDressedFactor_sub_vector (dRV dLam : R) :
    axialDressedFactor dRV dLam - (1 + dRV) = (1 + dRV) * dLam * (2 + dLam) := by
  unfold axialDressedFactor
  ring

/-- Radiatively dressed vector-plus-axial free-neutron decay-rate kernel
`(1 + δ_out) (1 + Δ_R^V) (g_V² + 3 (g_A⁽⁰⁾)² (1 + δ_RC^λ)²)`. -/
def neutronRadKernel (gV gA0 dOut dRV dLam : R) : R :=
  (1 + dOut) * (1 + dRV) * (gV ^ 2 + 3 * gA0 ^ 2 * (1 + dLam) ^ 2)

/-- Equivalent channel-separated form `(1 + δ_out) (g_V² (1 + Δ_R^V) + 3 (g_A⁽⁰⁾)² (1 + Δ_R^A))`. -/
theorem neutronRadKernel_eq_vector_add_axial (gV gA0 dOut dRV dLam : R) :
    neutronRadKernel gV gA0 dOut dRV dLam =
      (1 + dOut) * (gV ^ 2 * (1 + dRV) + 3 * gA0 ^ 2 * axialDressedFactor dRV dLam) := by
  unfold neutronRadKernel axialDressedFactor
  ring

/-- Factorized free-neutron decay width `K · f_C · V_ud² · neutronRadKernel g_V g_A⁽⁰⁾ δ_out Δ_R^V δ_RC^λ`. -/
def neutronFullRate (K fC V2 gV gA0 dOut dRV dLam : R) : R :=
  K * fC * V2 * neutronRadKernel gV gA0 dOut dRV dLam

/-- Factorized superallowed `0⁺ → 0⁺` Fermi rate factor `K · 2 · V_ud² · (1 + Δ_R^V)` (`|M_F|² = 2`). -/
def superallowedFullRate (K V2 dRV : R) : R :=
  K * 2 * V2 * (1 + dRV)

/-- **Stage-`T2` Cleared `τ_n / ℱt` Universal Inner-Box Cancellation Theorem:**
Over any commutative ring `R`, `2 · Γ_n` factors through `Γ_{0⁺→0⁺}` with `|V_ud|²` and
`(1 + Δ_R^V)` absorbed identically into `Γ_{0⁺→0⁺}`, while retaining `(1 + δ_out)` and the
axial radiative factor `(1 + δ_RC^λ)²`. -/
theorem cleared_neutron_superallowed_rate_ratio (K fC V2 gA0 dOut dRV dLam : R) :
    2 * neutronFullRate K fC V2 1 gA0 dOut dRV dLam =
      fC * (1 + dOut) * (1 + 3 * (gA0 * (1 + dLam)) ^ 2) * superallowedFullRate K V2 dRV := by
  unfold neutronFullRate superallowedFullRate neutronRadKernel
  ring

/-- Cross-multiplied invariance of the `Γ_n / Γ_{0⁺→0⁺}` ratio under arbitrary changes of
`(|V_ud|², Δ_R^V)` over `[CommRing R]` (`0` field divisions). -/
theorem cleared_rate_ratio_indep_cabibbo_and_inner
    (K fC V2 V2' gA0 dOut dRV dRV' dLam : R) :
    neutronFullRate K fC V2 1 gA0 dOut dRV dLam * superallowedFullRate K V2' dRV' =
      neutronFullRate K fC V2' 1 gA0 dOut dRV' dLam * superallowedFullRate K V2 dRV := by
  unfold neutronFullRate superallowedFullRate neutronRadKernel
  ring

end RadiativeFactorization

section OrderedRadiativeDirection

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Superallowed `ℱt` Direction Theorem:** A strictly positive inner `γW` box correction
`Δ_R^V > 0` strictly lowers the radiatively dressed comparative half-life `ℱt_rad < ℱt_tree`. -/
theorem superallowed_ft_lt_tree_of_pos_inner {FtRad FtTree dRV : R}
    (hFt : 0 < FtRad) (hdRV : 0 < dRV) (hLaw : superallowedFtClearedLaw FtRad FtTree dRV) :
    FtRad < FtTree := by
  unfold superallowedFtClearedLaw at hLaw
  have hdiff : FtTree - FtRad = FtRad * dRV := by
    rw [← hLaw]
    ring
  have hpos : 0 < FtTree - FtRad := by
    rw [hdiff]
    exact mul_pos hFt hdRV
  linarith

/-- Turning on a positive universal inner `γW` box `Δ_R^V > 0` strictly increases the free-neutron
decay-rate kernel over the outer-only baseline (`Δ_R^V = 0, δ_RC^λ = 0`). -/
theorem neutronRadKernel_lt_of_pos_inner {gV gA0 dOut dRV : R}
    (hOut : 0 < 1 + dOut) (hdRV : 0 < dRV) (hCoupl : 0 < gV ^ 2 + 3 * gA0 ^ 2) :
    neutronRadKernel gV gA0 dOut 0 0 < neutronRadKernel gV gA0 dOut dRV 0 := by
  have hdiff :
      neutronRadKernel gV gA0 dOut dRV 0 - neutronRadKernel gV gA0 dOut 0 0 =
        (1 + dOut) * dRV * (gV ^ 2 + 3 * gA0 ^ 2) := by
    unfold neutronRadKernel
    ring
  have hpos : 0 < neutronRadKernel gV gA0 dOut dRV 0 - neutronRadKernel gV gA0 dOut 0 0 := by
    rw [hdiff]
    exact mul_pos (mul_pos hOut hdRV) hCoupl
  linarith

/-- Turning on a positive inner axial radiative dressing `δ_RC^λ > 0` strictly increases the
free-neutron decay-rate kernel beyond the vector-box-dressed value. -/
theorem neutronRadKernel_lt_of_pos_axial {gV gA0 dOut dRV dLam : R}
    (hOut : 0 < 1 + dOut) (hIn : 0 < 1 + dRV) (hgA : 0 < gA0) (hdLam : 0 < dLam) :
    neutronRadKernel gV gA0 dOut dRV 0 < neutronRadKernel gV gA0 dOut dRV dLam := by
  have hdiff :
      neutronRadKernel gV gA0 dOut dRV dLam - neutronRadKernel gV gA0 dOut dRV 0 =
        3 * (1 + dOut) * (1 + dRV) * gA0 ^ 2 * (dLam * (2 + dLam)) := by
    unfold neutronRadKernel
    ring
  have h2lam : 0 < 2 + dLam := by linarith
  have hpos : 0 < neutronRadKernel gV gA0 dOut dRV dLam - neutronRadKernel gV gA0 dOut dRV 0 := by
    rw [hdiff]
    have h3 : (0 : R) < 3 := by norm_num
    exact mul_pos (mul_pos (mul_pos (mul_pos h3 hOut) hIn) (sq_pos_of_pos hgA)) (mul_pos hdLam h2lam)
  linarith

/-- **Cleared Inverse-Lifetime Monotonicity (`0` field divisions):**
If `τ_full · Γ_full = τ_base · Γ_base` with `0 < τ_full`, `0 < Γ_base`, and `Γ_base < Γ_full`,
then `τ_full < τ_base`. -/
theorem cleared_lifetime_strict_decrease {tauFull tauBase GammaFull GammaBase : R}
    (htau : 0 < tauFull) (hGbase : 0 < GammaBase) (hGlt : GammaBase < GammaFull)
    (hLaw : tauFull * GammaFull = tauBase * GammaBase) :
    tauFull < tauBase := by
  have hprod : (tauBase - tauFull) * GammaBase = tauFull * (GammaFull - GammaBase) := by
    linear_combination -hLaw
  have hrhs : 0 < tauFull * (GammaFull - GammaBase) :=
    mul_pos htau (sub_pos.mpr hGlt)
  rw [← hprod] at hrhs
  have hsub : 0 < tauBase - tauFull := pos_of_mul_pos_left hrhs (le_of_lt hGbase)
  linarith

end OrderedRadiativeDirection

/-! ## §2. Convention-Free Inner `γW` Log Invariant, UV/IR Scale Separation & Sirlin (1967) KLN Law -/

section InnerBoxAndSirlinOuterKLN

variable {R : Type*} [CommRing R]

/-- **Convention-Free `γW` Box Leading-Log Invariant:**
Given trivialized `Λ⁵(V ⊕ W*)` determinant charge `2 y_V + 3 y_W = 0` and charged-lepton doublet
sum `Q_ℓ = 2 (y_V + 3 y_W)` with one neutral lepton (`Q_ℓ² = 1`), the mean quark-doublet charge
`Q̄ = y_V + y_W` satisfies `Q_ℓ = -6 Q̄`, `-6 Q̄ Q_ℓ = 1`, and total UV leading-log invariant
`3 - 6 Q̄ Q_ℓ = 4` (independent of the sign convention on electric charge). -/
theorem innerBox_axialCoeff_of_determinant (yV yW : R)
    (hdet : 2 * yV + 3 * yW = 0)
    (hQell : (2 * (yV + 3 * yW)) ^ 2 = 1) :
    let Qbar := yV + yW
    let Qell := 2 * (yV + 3 * yW)
    Qell = -6 * Qbar ∧ -6 * Qbar * Qell = 1 ∧ 3 - 6 * Qbar * Qell = 4 := by
  dsimp only
  have hrel : 2 * (yV + 3 * yW) = -6 * (yV + yW) := by
    linear_combination 4 * hdet
  have hprod : -6 * (yV + yW) * (2 * (yV + 3 * yW)) = 1 := by
    calc
      -6 * (yV + yW) * (2 * (yV + 3 * yW))
          = (2 * (yV + 3 * yW)) ^ 2 := by rw [hrel]; ring
      _ = 1 := hQell
  refine ⟨hrel, hprod, ?_⟩
  linear_combination hprod

/-- Sirlin's relativistic outer radiative bracket `3 L(m_p / m_e) - 3 L(2 E_m) + c_out`. -/
def sirlinRelOuterBracket (lMpMe lTwoEm cOut : R) : R :=
  3 * lMpMe - 3 * lTwoEm + cOut

/-- **UV/IR Intermediate Nucleon-Mass Cancellation:**
Adding Sirlin's relativistic outer bracket `3 L(m_p / m_e) - 3 L(2 E_m) + c_out` and the inner
electroweak bracket `3 L(M_Z / m_p) + ax · L(M_Z / m_A) + 2 C_Born + A_g` cancels `m_p` out of
the short-distance `3 L` gauge piece whenever `L(M_Z / m_p) + L(m_p / m_e) = L(M_Z / m_e)`. -/
theorem uv_ir_nucleon_mass_log_cancels (L : R → R)
    (ax rp ra CBorn Ag lMpMe lTwoEm lMzMe cOut : R)
    (hadd : L rp + lMpMe = lMzMe) :
    sirlinRelOuterBracket lMpMe lTwoEm cOut + bracketOf L ax rp ra CBorn Ag =
      3 * lMzMe - 3 * lTwoEm + ax * L ra + 2 * CBorn + Ag + cOut := by
  unfold sirlinRelOuterBracket bracketOf
  linear_combination 3 * hadd

/-- Cleared `12 × g_rel(u)` relativistic Sirlin (1967) outer integrand as a function of
`L = ln(2 E_m)` over `[CommRing R]`, combining real soft-photon Bremsstrahlung
`8 (L + lnu - 1) (2 u_1 - 9 + 6 L + 6 ln1mu)` and virtual vertex-plus-Spence dressing
`2 (L + lnu) (24 + u_2 - 24 L - 24 lnu)`. -/
def sirlinClearedRelIntegrand (lM pi2 L lnu ln1mu u1 u2 : R) : R :=
  (36 * lM - 9 - 8 * pi2)
    + 8 * (L + lnu - 1) * (2 * u1 - 9 + 6 * L + 6 * ln1mu)
    + 2 * (L + lnu) * (24 + u2 - 24 * L - 24 * lnu)

/-- **Kinoshita–Lee–Nauenberg (KLN) Double-Logarithm Cancellation (`+48 L² - 48 L² = 0`):**
In `sirlinClearedRelIntegrand`, the quadratic `L² = ln²(2 E_m)` infrared mass singularity from
real Bremsstrahlung (`+48 L²`) and virtual vertex dressing (`-48 L²`) cancels identically over any
commutative ring `R`, leaving an affine function of `L`. -/
theorem sirlin1967_kln_double_log_cancels (lM pi2 L lnu ln1mu u1 u2 : R) :
    sirlinClearedRelIntegrand lM pi2 L lnu ln1mu u1 u2 =
      L * (16 * u1 + 2 * u2 - 72 + 48 * ln1mu - 48 * lnu)
        + ((36 * lM - 9 - 8 * pi2)
            + 8 * (lnu - 1) * (2 * u1 - 9 + 6 * ln1mu)
            + 2 * lnu * (24 + u2 - 24 * lnu)) := by
  unfold sirlinClearedRelIntegrand
  ring

/-- First harmonic number `H_m = ∑_{k=1}^m 1/k` in `ℚ` for small `m`. -/
def harmonicH1 : ℕ → ℚ
  | 0 => 0
  | n + 1 => harmonicH1 n + 1 / ((n : ℚ) + 1)

/-- Second harmonic number `H_m^{(2)} = ∑_{k=1}^m 1/k²` in `ℚ` for small `m`. -/
def harmonicH2 : ℕ → ℚ
  | 0 => 0
  | n + 1 => harmonicH2 n + 1 / (((n : ℚ) + 1) ^ 2)

/-- Exact `[0, 1]` rational moments of `u^d · {1, ln u, ln² u, ln(1 - u)}` and the rational and
`π²` parts of `∫₀¹ u^d ln u ln(1 - u) du`. -/
def monomMoment1 (d : ℕ) : ℚ := 1 / ((d : ℚ) + 1)
def monomMomentLnU (d : ℕ) : ℚ := -1 / (((d : ℚ) + 1) ^ 2)
def monomMomentLnU2 (d : ℕ) : ℚ := 2 / (((d : ℚ) + 1) ^ 3)
def monomMomentLn1mU (d : ℕ) : ℚ := -harmonicH1 (d + 1) / ((d : ℚ) + 1)
def monomMomentLnULn1mU_rat (d : ℕ) : ℚ :=
  harmonicH1 (d + 1) / (((d : ℚ) + 1) ^ 2) + harmonicH2 (d + 1) / ((d : ℚ) + 1)
def monomMomentLnULn1mU_pi2 (d : ℕ) : ℚ := -1 / (6 * ((d : ℚ) + 1))

/-- Spectrum-averaged moment of the normalized relativistic beta weight `w(u) = 30 u² - 60 u³ + 30 u⁴`. -/
def weightW0 (f : ℕ → ℚ) : ℚ := 30 * f 2 - 60 * f 3 + 30 * f 4

/-- Moment of `w(u) · (1 - u)/(3 u) = 10 u - 30 u² + 30 u³ - 10 u⁴`. -/
def weightWDiv1 (f : ℕ → ℚ) : ℚ := 10 * f 1 - 30 * f 2 + 30 * f 3 - 10 * f 4

/-- Moment of `w(u) · (1 - u)²/(6 u²) = 5 - 20 u + 30 u² - 20 u³ + 5 u⁴`. -/
def weightWDiv2 (f : ℕ → ℚ) : ℚ := 5 * f 0 - 20 * f 1 + 30 * f 2 - 20 * f 3 + 5 * f 4

/-- **Constructive Proof of Sirlin's (1967) Eq. (20c) Relativistic Outer Average Over `ℚ`:**
On the normalized relativistic phase-space density `w(u) = 30 u² (1 - u)²`,
1. `∫₀¹ w(u) du = 1`,
2. the `ln(2 E_m)` coefficient is `-3` (combining with `3 ln M` to give `3 ln(M / (2 E_m))`),
3. the rational constant is `81 / 10`, and
4. the `π²` coefficient is `-4 / 3`,
yielding `ḡ_rel(M, E_m) = 3 ln(M / (2 E_m)) + 81 / 10 - (4 / 3) π²`. -/
theorem sirlin1967_relativistic_outer_moments_exact :
    weightW0 monomMoment1 = 1 ∧
      (4 * weightWDiv1 monomMoment1 + weightWDiv2 monomMoment1 - 6
        + 4 * weightW0 monomMomentLn1mU - 4 * weightW0 monomMomentLnU) = -3 ∧
      (-3 / 4
        + 4 * (weightWDiv1 monomMomentLnU - weightWDiv1 monomMoment1)
        + 4 * ((-3 / 2) * (weightW0 monomMomentLnU - 1))
        + 4 * (weightW0 monomMomentLnULn1mU_rat - weightW0 monomMomentLn1mU)
        + 4 * weightW0 monomMomentLnU + weightWDiv2 monomMomentLnU
        - 4 * weightW0 monomMomentLnU2) = 81 / 10 ∧
      (-2 / 3 + 4 * weightW0 monomMomentLnULn1mU_pi2) = -4 / 3 := by
  simp only [weightW0, weightWDiv1, weightWDiv2, monomMoment1, monomMomentLnU, monomMomentLnU2,
    monomMomentLn1mU, monomMomentLnULn1mU_rat, monomMomentLnULn1mU_pi2, harmonicH1, harmonicH2]
  norm_num

end InnerBoxAndSirlinOuterKLN

/-! ## §3. Zero-Fit `SU(6)` Constituent Elastic Born `γW` Box & Universal Positivity of `δ_RC^{λ,Born}` -/

section ConstituentBornAndAxialDressing

variable {R : Type*} [CommRing R]

/-- Constituent proton magnetic moment in nuclear magnetons (`m_p = 3 m_q`) times `3`, expressed in
terms of cleared quark electric charges `(e3_u, e3_d) = (3 e_u, 3 e_d)`: `3 μ_p = 4 e3_u - e3_d`. -/
def threeMulConstituentMuP (e3u e3d : R) : R := 4 * e3u - e3d

/-- Constituent neutron magnetic moment in nuclear magnetons (`m_p = 3 m_q`) times `3`:
`3 μ_n = 4 e3_d - e3_u`. -/
def threeMulConstituentMuN (e3u e3d : R) : R := 4 * e3d - e3u

/-- At cleared quark charges `(e3_u, e3_d) = (2, -1)`, the constituent nuclear-magneton moments
evaluate to `μ_p⁽⁰⁾ = 3`, `μ_n⁽⁰⁾ = -2`, isoscalar Sachs magnetic moment `μ_p⁽⁰⁾ + μ_n⁽⁰⁾ = 1`,
isovector Sachs magnetic moment `μ_p⁽⁰⁾ - μ_n⁽⁰⁾ = 5`, and Hayen spin-Born sum `2 μ_p⁽⁰⁾ = 6`. -/
theorem constituent_sachs_magnetic_moments_exact :
    threeMulConstituentMuP (2 : R) (-1) = 3 * 3 ∧
      threeMulConstituentMuN (2 : R) (-1) = 3 * (-2) ∧
      threeMulConstituentMuP (2 : R) (-1) + threeMulConstituentMuN (2 : R) (-1) = 3 * 1 ∧
      threeMulConstituentMuP (2 : R) (-1) - threeMulConstituentMuN (2 : R) (-1) = 3 * 5 ∧
      (threeMulConstituentMuP (2 : R) (-1) + threeMulConstituentMuN (2 : R) (-1))
        + (threeMulConstituentMuP (2 : R) (-1) - threeMulConstituentMuN (2 : R) (-1)) = 3 * 6 := by
  unfold threeMulConstituentMuP threeMulConstituentMuN
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- In the general one-body constituent parameterization `(2 μ_p, 2 μ_n) = (S + 3 G, S - 3 G)`
(at `m_p = 3 m_q`), the spin-isospin expectation `G` cancels identically in the isoscalar sum
`μ_p + μ_n = S` while entering solely in the isovector difference `μ_p - μ_n = 3 G`. -/
theorem isoscalar_magnetic_moment_indep_of_G (S G : R) :
    (S + 3 * G) + (S - 3 * G) = 2 * S ∧ (S + 3 * G) - (S - 3 * G) = 6 * G := by
  exact ⟨by ring, by ring⟩

/-- Balanced quantum integer `[2]_q = q + q⁻¹` from an invertible pair `(q, q_inv)`. -/
def qTwo (q qInv : R) : R := q + qInv

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qThree (q qInv : R) : R := q ^ 2 + 1 + qInv ^ 2

/-- Hecke skein parameter `h = q - q⁻¹`. -/
def hSkein (q qInv : R) : R := q - qInv

theorem qTwo_sq_sub_four (q qInv : R) (hq : q * qInv = 1) :
    qTwo q qInv ^ 2 - 4 = hSkein q qInv ^ 2 := by
  unfold qTwo hSkein
  linear_combination 4 * hq

theorem qTwo_sq_sub_one (q qInv : R) (hq : q * qInv = 1) :
    qTwo q qInv ^ 2 - 1 = qThree q qInv := by
  unfold qTwo qThree
  linear_combination 2 * hq

/-- Cleared numerator `162 [2]_q⁴ - 75 [3]_q²` of the elastic Born axial-minus-vector `γW` box
difference `C_Born^A(q) - C_Born^V(q) = 9 / (2 g_A⁽⁰⁾) - (3 / 4) g_A⁽⁰⁾` on the `Sym³` `5/3`
reflection-depleted axial charge `g_A⁽⁰⁾(q) = 5 [3]_q / (3 [2]_q²)`. -/
def axialMinusVectorBornSym3Cleared (q qInv : R) : R :=
  162 * qTwo q qInv ^ 4 - 75 * qThree q qInv ^ 2

/-- **Exact Positive-Coefficient Factorization of `axialMinusVectorBornSym3Cleared`:**
Whenever `q · q⁻¹ = 1`, `162 [2]_q⁴ - 75 [3]_q² = 3 (29 h⁴ + 282 h² + 639)`. -/
theorem axialMinusVectorBornSym3Cleared_eq_pos_poly (q qInv : R) (hq : q * qInv = 1) :
    axialMinusVectorBornSym3Cleared q qInv =
      3 * (29 * hSkein q qInv ^ 4 + 282 * hSkein q qInv ^ 2 + 639) := by
  have h2 : qTwo q qInv ^ 2 = hSkein q qInv ^ 2 + 4 := by
    linear_combination qTwo_sq_sub_four q qInv hq
  have h3 : qThree q qInv = hSkein q qInv ^ 2 + 3 := by
    linear_combination h2 - qTwo_sq_sub_one q qInv hq
  unfold axialMinusVectorBornSym3Cleared
  calc
    162 * qTwo q qInv ^ 4 - 75 * qThree q qInv ^ 2
        = 162 * (qTwo q qInv ^ 2) ^ 2 - 75 * qThree q qInv ^ 2 := by ring
    _ = 162 * (hSkein q qInv ^ 2 + 4) ^ 2 - 75 * (hSkein q qInv ^ 2 + 3) ^ 2 := by rw [h2, h3]
    _ = 3 * (29 * hSkein q qInv ^ 4 + 282 * hSkein q qInv ^ 2 + 639) := by ring

/-- Cleared numerator `18 [2]_q⁴ - 3 (3 [3]_q - 4)²` of `C_Born^A(q) - C_Born^V(q)` on the
shared-`G` `q`-Clebsch–Gordan axial form `g_A^shared(q) = (3 [3]_q - 4) / [2]_q²`. -/
def axialMinusVectorBornSharedGCleared (q qInv : R) : R :=
  18 * qTwo q qInv ^ 4 - 3 * (3 * qThree q qInv - 4) ^ 2

theorem axialMinusVectorBornSharedGCleared_eq_poly (q qInv : R) (hq : q * qInv = 1) :
    axialMinusVectorBornSharedGCleared q qInv =
      3 * (71 + 18 * hSkein q qInv ^ 2 - 3 * hSkein q qInv ^ 4) := by
  have h2 : qTwo q qInv ^ 2 = hSkein q qInv ^ 2 + 4 := by
    linear_combination qTwo_sq_sub_four q qInv hq
  have h3 : qThree q qInv = hSkein q qInv ^ 2 + 3 := by
    linear_combination h2 - qTwo_sq_sub_one q qInv hq
  unfold axialMinusVectorBornSharedGCleared
  calc
    18 * qTwo q qInv ^ 4 - 3 * (3 * qThree q qInv - 4) ^ 2
        = 18 * (qTwo q qInv ^ 2) ^ 2 - 3 * (3 * qThree q qInv - 4) ^ 2 := by ring
    _ = 18 * (hSkein q qInv ^ 2 + 4) ^ 2 - 3 * (3 * (hSkein q qInv ^ 2 + 3) - 4) ^ 2 := by
      rw [h2, h3]
    _ = 3 * (71 + 18 * hSkein q qInv ^ 2 - 3 * hSkein q qInv ^ 4) := by ring

end ConstituentBornAndAxialDressing

section OrderedBornPositivity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Universal Ordered-Ring Positivity of the `Sym³` Axial-Minus-Vector Born Shift:**
For every invertible `q` (`q · q⁻¹ = 1`) in any strict ordered commutative ring `R`,
`0 < 162 [2]_q⁴ - 75 [3]_q²`, so the elastic Born axial radiative dressing `δ_RC^{λ,Born}(q) > 0`
enhances `λ / g_A⁽⁰⁾` unconditionally with zero numerical assumption on `q`. -/
theorem axialMinusVectorBornSym3Cleared_pos (q qInv : R) (hq : q * qInv = 1) :
    0 < axialMinusVectorBornSym3Cleared q qInv := by
  rw [axialMinusVectorBornSym3Cleared_eq_pos_poly q qInv hq]
  have hh2 : 0 ≤ hSkein q qInv ^ 2 := sq_nonneg (hSkein q qInv)
  have hh4 : 0 ≤ hSkein q qInv ^ 4 := by
    have hsq : 0 ≤ (hSkein q qInv ^ 2) ^ 2 := sq_nonneg (hSkein q qInv ^ 2)
    have heq : (hSkein q qInv ^ 2) ^ 2 = hSkein q qInv ^ 4 := by ring
    rwa [heq] at hsq
  linarith

/-- On the shared-`G` axial form, `0 < 18 [2]_q⁴ - 3 (3 [3]_q - 4)²` holds whenever `h² ≤ 7`
(at the proton pin `q₀ ≈ 1.110`, `h₀² ≈ 0.0437 ≪ 7`). -/
theorem axialMinusVectorBornSharedGCleared_pos_of_h_sq_le_seven
    (q qInv : R) (hq : q * qInv = 1) (hbound : hSkein q qInv ^ 2 ≤ 7) :
    0 < axialMinusVectorBornSharedGCleared q qInv := by
  rw [axialMinusVectorBornSharedGCleared_eq_poly q qInv hq]
  have hh2 : 0 ≤ hSkein q qInv ^ 2 := sq_nonneg (hSkein q qInv)
  have hdecomp :
      71 + 18 * hSkein q qInv ^ 2 - 3 * hSkein q qInv ^ 4 =
        3 * (7 - hSkein q qInv ^ 2) * hSkein q qInv ^ 2 + (71 - 3 * hSkein q qInv ^ 2) := by
    ring
  have hterm1 : 0 ≤ 3 * (7 - hSkein q qInv ^ 2) * hSkein q qInv ^ 2 :=
    mul_nonneg (mul_nonneg (by norm_num) (sub_nonneg.mpr hbound)) hh2
  have hterm2 : (50 : R) ≤ 71 - 3 * hSkein q qInv ^ 2 := by linarith
  linarith

end OrderedBornPositivity

/-! ## §4. Opposite-Sign Atomic Electron-Binding Shift `ΔB_e(Z)` & Thomas–Fermi `Z⁷` Convexity -/

section AtomicElectronBindingShift

variable {R : Type*} [CommRing R]

/-- Neutral ground-state atomic rest mass `M_atom(Z) = M_nuc + Z · m_e - B_e(Z)`. -/
def atomicMass (Mnuc me : R) (Be : ℕ → R) (Z : ℕ) : R :=
  Mnuc + (Z : R) * me - Be Z

/-- Bare-nuclear beta kinetic energy release `Q_β^bare = M_nuc^par - M_nuc^dau - m_e`. -/
def qBetaBare (MnucPar MnucDau me : R) : R :=
  MnucPar - MnucDau - me

/-- Neutral-atom tabular `β⁻` mass release (`Z → Z + 1`): `M_atom(Z) - M_atom(Z + 1)`. -/
def qBetaMinusAtomic (MnucPar MnucDau me : R) (Be : ℕ → R) (Z : ℕ) : R :=
  atomicMass MnucPar me Be Z - atomicMass MnucDau me Be (Z + 1)

/-- Neutral-atom tabular `β⁺` kinetic release (`Z + 1 → Z`) from `Q_EC - 2 m_e`:
`(M_atom(Z + 1) - M_atom(Z)) - 2 m_e`. -/
def qBetaPlusFromQEC (MnucPar MnucDau me : R) (Be : ℕ → R) (Z : ℕ) : R :=
  (atomicMass MnucPar me Be (Z + 1) - atomicMass MnucDau me Be Z) - 2 * me

/-- Single-step atomic electron-binding increment `ΔB_e(Z) = B_e(Z + 1) - B_e(Z)`. -/
def deltaBe (Be : ℕ → R) (Z : ℕ) : R :=
  Be (Z + 1) - Be Z

/-- **Exact Opposite-Sign Atomic Electron-Binding Boundary Shift Theorem:**
Over any commutative ring `R`:
1. On `β⁻` decay (`Z → Z + 1`), the neutral-atom mass difference exceeds the bare-nuclear release
   by `+ΔB_e(Z) = +(B_e(Z + 1) - B_e(Z))`.
2. On `β⁺` decay (`Z + 1 → Z`), `Q_EC - 2 m_e` lies *below* the bare-nuclear positron kinetic
   release by `-ΔB_e(Z) = -(B_e(Z + 1) - B_e(Z))`.
3. For free-neutron decay (`Z = 0 → 1`) with `B_e(0) = 0`, the shift reduces to `+B_e(1)`
   (the neutral-hydrogen ground-state binding energy `R_∞ h c`). -/
theorem atomic_beta_opposite_sign_shifts (MnucPar MnucDau me : R) (Be : ℕ → R) (Z : ℕ) :
    qBetaMinusAtomic MnucPar MnucDau me Be Z = qBetaBare MnucPar MnucDau me + deltaBe Be Z ∧
      qBetaPlusFromQEC MnucPar MnucDau me Be Z = qBetaBare MnucPar MnucDau me - deltaBe Be Z ∧
      (Be 0 = 0 →
        qBetaMinusAtomic MnucPar MnucDau me Be 0 = qBetaBare MnucPar MnucDau me + Be 1) := by
  unfold qBetaMinusAtomic qBetaPlusFromQEC qBetaBare atomicMass deltaBe
  push_cast
  refine ⟨by ring, by ring, ?_⟩
  intro h0
  rw [h0]
  ring

/-- Exact cancellation of the linear `±ΔB_e(Z)` atomic shifts in the sum of mirror `β⁻` (`Z → Z+1`)
and `β⁺` (`Z+1 → Z`) transitions sharing the `(Z, Z+1)` atomic pair. -/
theorem mirror_betaMinus_add_betaPlus_cancels_atomic_binding
    (MnucA MnucB MnucC MnucD me : R) (Be : ℕ → R) (Z : ℕ) :
    qBetaMinusAtomic MnucA MnucB me Be Z + qBetaPlusFromQEC MnucC MnucD me Be Z =
      qBetaBare MnucA MnucB me + qBetaBare MnucC MnucD me := by
  obtain ⟨hm, hp, _⟩ := atomic_beta_opposite_sign_shifts MnucA MnucB me Be Z
  obtain ⟨_, hp2, _⟩ := atomic_beta_opposite_sign_shifts MnucC MnucD me Be Z
  rw [hm, hp2]
  ring

end AtomicElectronBindingShift

section OrderedAtomicShiftAndThomasFermi

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict `β⁺` Endpoint & Sargent `(W_0 - 1)⁵` Phase-Space Reduction Theorem:**
Whenever `B_e(Z) < B_e(Z + 1)`, atomic electron binding strictly lowers the `β⁺` kinetic release
below `Q_{β⁺}^bare` (while strictly raising the neutral-atom `β⁻` release above `Q_{β⁻}^bare`),
and whenever `0 < Q_atom` (i.e. `1 < W_0^atom`), strictly reduces the fifth-power Sargent
phase-space factor `Q_atom⁵ < Q_bare⁵` across superallowed `0⁺ → 0⁺` `β⁺` emitters. -/
theorem betaPlus_atomic_shift_lowers_endpoint_and_sargent5
    (MnucPar MnucDau me : R) (Be : ℕ → R) (Z : ℕ)
    (hBe : Be Z < Be (Z + 1))
    (hExo : 0 < qBetaPlusFromQEC MnucPar MnucDau me Be Z) :
    qBetaPlusFromQEC MnucPar MnucDau me Be Z < qBetaBare MnucPar MnucDau me ∧
      qBetaBare MnucPar MnucDau me < qBetaMinusAtomic MnucPar MnucDau me Be Z ∧
      qBetaPlusFromQEC MnucPar MnucDau me Be Z ^ 5 < qBetaBare MnucPar MnucDau me ^ 5 := by
  obtain ⟨hm, hp, _⟩ := atomic_beta_opposite_sign_shifts MnucPar MnucDau me Be Z
  have hd : 0 < deltaBe Be Z := sub_pos.mpr hBe
  have hlt_p : qBetaPlusFromQEC MnucPar MnucDau me Be Z < qBetaBare MnucPar MnucDau me := by
    rw [hp]
    linarith
  have hlt_m : qBetaBare MnucPar MnucDau me < qBetaMinusAtomic MnucPar MnucDau me Be Z := by
    rw [hm]
    linarith
  have hpow :
      qBetaPlusFromQEC MnucPar MnucDau me Be Z ^ 5 < qBetaBare MnucPar MnucDau me ^ 5 :=
    pow_lt_pow_left₀ hlt_p (le_of_lt hExo) (by decide)
  exact ⟨hlt_p, hlt_m, hpow⟩

/-- **Cleared Thomas–Fermi `Z⁷` Virial Scaling Strict Monotonicity & Discrete Convexity:**
In Thomas–Fermi neutral-atom theory (`B_e^{TF}(Z)³ ∝ α⁶ m_e³ Z⁷`), the seventh-power charge scale
`Z⁷` is strictly increasing (`Z⁷ < (Z + 1)⁷`) and strictly convex
(`0 < (Z + 2)⁷ - 2 (Z + 1)⁷ + Z⁷`) for every `Z : ℕ`. -/
theorem thomasFermi_z7_strict_mono_and_convex (Z : ℕ) :
    (Z : R) ^ 7 < ((Z + 1 : ℕ) : R) ^ 7 ∧
      0 < ((Z + 2 : ℕ) : R) ^ 7 - 2 * ((Z + 1 : ℕ) : R) ^ 7 + (Z : R) ^ 7 := by
  push_cast
  have hz : (0 : R) ≤ (Z : R) := Nat.cast_nonneg Z
  have hdiff1 :
      ((Z : R) + 1) ^ 7 - (Z : R) ^ 7 =
        7 * (Z : R) ^ 6 + 21 * (Z : R) ^ 5 + 35 * (Z : R) ^ 4 + 35 * (Z : R) ^ 3
          + 21 * (Z : R) ^ 2 + 7 * (Z : R) + 1 := by
    ring
  have hdiff2 :
      ((Z : R) + 2) ^ 7 - 2 * ((Z : R) + 1) ^ 7 + (Z : R) ^ 7 =
        42 * (Z : R) ^ 5 + 210 * (Z : R) ^ 4 + 490 * (Z : R) ^ 3 + 630 * (Z : R) ^ 2
          + 434 * (Z : R) + 126 := by
    ring
  have hp1 : 0 < ((Z : R) + 1) ^ 7 - (Z : R) ^ 7 := by
    rw [hdiff1]
    positivity
  have hp2 : 0 < ((Z : R) + 2) ^ 7 - 2 * ((Z : R) + 1) ^ 7 + (Z : R) ^ 7 := by
    rw [hdiff2]
    positivity
  exact ⟨by linarith, hp2⟩

end OrderedAtomicShiftAndThomasFermi

/-! ## §5. Stage-`T2` Conditional Bridge Class (`0` Global Instances) & Rational Witness Over `ℚ` -/

section ConditionalBridgeAndRationalWitness

/-- **Conditional Hypothesis Bundle (`0` global instances; `conj:inner-gamma-w-radiative-box-beta-shift`):**
Stage-`T2` pre-fibre cleared algebraic hypothesis bundle connecting QOU's Bring–Schwinger weak
coupling `α_v`, proton and electron scales `(m_p, m_e)`, invertible `q`-parameter `(q, q⁻¹)`,
outer Sirlin–Wilkinson correction `δ_out`, zero-fit Bring–Schwinger inner `γW` box `Δ_R^V`,
constituent Born axial dressing `δ_RC^λ`, and atomic electron-binding ladder `B_e(Z)` to the
radiatively dressed superallowed `0⁺ → 0⁺` comparative half-life `ℱt_rad` and free-neutron
decay width `Γ_n^rad` (`τ_n^rad · Γ_n^rad = 1`).

No global instance is declared: the identification of the physical electroweak loop integral,
elastic constituent Born `γW` box, and neutral-atom electron-binding shift with these zero-fit
model expressions is the explicit conditional bridge content. -/
class InnerGammaWRadiativeBoxAndAtomicShiftClass (R : Type*) [CommRing R] where
  q : R
  qInv : R
  alphaV : R
  me : R
  mp : R
  MW : R
  MZ : R
  pi3HbarLn2 : R
  ln2 : R
  fC : R
  gA : R
  dOut : R
  dRV : R
  dLam : R
  FtTree : R
  FtRad : R
  GammaNRad : R
  tauNRad : R
  Be : ℕ → R
  q_mul_qInv : q * qInv = 1
  be_zero : Be 0 = 0
  /-- Derived Plancherel torus-link `M_Z / M_W` mass ratio from `ElectroweakBosonThresholdsAndWeinberg`
      (`W = T(2,4)`, `Z = T(2,6)`, zero hand-inserted electroweak boson ratio). -/
  plancherel_mz_mw_cleared :
    MZ * (QOU.StandardModel.twoMulP 2 (hSkein q qInv) * 4) =
      MW * (QOU.StandardModel.twoMulP 3 (hSkein q qInv) * qTwo q qInv ^ 2)
  /-- Tree-level cleared superallowed `0⁺ → 0⁺` law from `FccGamowTellerSelection`. -/
  ft_tree_cleared :
    FtTree * (2 * alphaV ^ 4 * me ^ 5 * qTwo q qInv ^ 2) =
      4 * pi3HbarLn2 * mp ^ 4 * (qTwo q qInv ^ 2 + 4 * hSkein q qInv ^ 2)
  /-- Inner `γW` box dressing of superallowed `ℱt`. -/
  ft_rad_cleared : superallowedFtClearedLaw FtRad FtTree dRV
  /-- Cleared radiatively dressed free-neutron decay width law (including `δ_out`, `Δ_R^V`, `δ_RC^λ`). -/
  gamma_n_rad_cleared :
    GammaNRad * (4 * pi3HbarLn2 * mp ^ 4 * (qTwo q qInv ^ 2 + 4 * hSkein q qInv ^ 2)) =
      ln2 * alphaV ^ 4 * me ^ 5 * qTwo q qInv ^ 2 * fC * neutronRadKernel 1 gA dOut dRV dLam
  /-- Cleared inverse-lifetime relation `τ_n^rad · Γ_n^rad = 1`. -/
  tau_mul_gamma : tauNRad * GammaNRad = 1

/-- Under `InnerGammaWRadiativeBoxAndAtomicShiftClass`, the cleared `Z - W` mass gap is governed
identically by the `T(2,6) / T(2,4)` Plancherel polynomial `h² (13 + 22 h² + 9 h⁴ + h⁶)` of
`QOU.Core.ElectroweakBosonThresholdsAndWeinberg`, and rescaling the electroweak boson scale by `k`
shifts the inner `γW` box bracket by `(3 + ax) L(k)` (`bracketOf_scale` / `deltaRV_scale_shift`). -/
theorem plancherel_mz_sub_mw_and_innerBracket_scale
    {R : Type*} [CommRing R] [c : InnerGammaWRadiativeBoxAndAtomicShiftClass R]
    (L : R → R) (ax rp ra CBorn Ag k : R)
    (hL1 : L (k * rp) = L k + L rp) (hL2 : L (k * ra) = L k + L ra) :
    (c.MZ - c.MW) * (QOU.StandardModel.twoMulP 2 (hSkein c.q c.qInv) * 4) =
      c.MW * (hSkein c.q c.qInv ^ 2
        * (13 + 22 * hSkein c.q c.qInv ^ 2 + 9 * hSkein c.q c.qInv ^ 4 + hSkein c.q c.qInv ^ 6)) ∧
    bracketOf L ax (k * rp) (k * ra) CBorn Ag =
      bracketOf L ax rp ra CBorn Ag + (3 + ax) * L k := by
  have hgap := QOU.StandardModel.plancherel_zw_gap_laurent_eq c.q c.qInv c.q_mul_qInv
  have hrel := c.plancherel_mz_mw_cleared
  unfold hSkein qTwo at hrel
  unfold hSkein
  refine ⟨?_, bracketOf_scale L ax rp ra CBorn Ag k hL1 hL2⟩
  linear_combination hrel + c.MW * hgap

/-- Under `InnerGammaWRadiativeBoxAndAtomicShiftClass`, the radiatively dressed superallowed
comparative half-life `ℱt_rad` satisfies the exact cleared Bring–Schwinger + Cayley + inner-box
master identity over `[CommRing R]`. -/
theorem superallowed_ft_rad_master_cleared
    {R : Type*} [CommRing R] [c : InnerGammaWRadiativeBoxAndAtomicShiftClass R] :
    c.FtRad * (2 * c.alphaV ^ 4 * c.me ^ 5 * qTwo c.q c.qInv ^ 2 * (1 + c.dRV)) =
      4 * c.pi3HbarLn2 * c.mp ^ 4 * (qTwo c.q c.qInv ^ 2 + 4 * hSkein c.q c.qInv ^ 2) := by
  have hLaw := c.ft_rad_cleared
  unfold superallowedFtClearedLaw at hLaw
  calc
    c.FtRad * (2 * c.alphaV ^ 4 * c.me ^ 5 * qTwo c.q c.qInv ^ 2 * (1 + c.dRV))
        = (c.FtRad * (1 + c.dRV)) * (2 * c.alphaV ^ 4 * c.me ^ 5 * qTwo c.q c.qInv ^ 2) := by
          ring
    _ = c.FtTree * (2 * c.alphaV ^ 4 * c.me ^ 5 * qTwo c.q c.qInv ^ 2) := by rw [hLaw]
    _ = 4 * c.pi3HbarLn2 * c.mp ^ 4 * (qTwo c.q c.qInv ^ 2 + 4 * hSkein c.q c.qInv ^ 2) :=
          c.ft_tree_cleared

/-- Under `InnerGammaWRadiativeBoxAndAtomicShiftClass`, the product `Γ_n^rad · ℱt_rad` satisfies a
cleared master relation in which `α_v`, `m_p`, `m_e`, `|V_ud|²`, and `(1 + Δ_R^V)` cancel out of the
ratio `Γ_n^rad / ℱt_rad⁻¹`, isolating `f_C (1 + δ_out) (1 + 3 g_A² (1 + δ_RC^λ)²)`. -/
theorem neutron_ft_product_cancels_couplings_and_inner_box
    {R : Type*} [CommRing R] [c : InnerGammaWRadiativeBoxAndAtomicShiftClass R] :
    (2 * c.GammaNRad * c.FtRad - c.ln2 * c.fC * (1 + c.dOut) * (1 + 3 * (c.gA * (1 + c.dLam)) ^ 2))
      * (4 * c.pi3HbarLn2 * c.mp ^ 4 * (qTwo c.q c.qInv ^ 2 + 4 * hSkein c.q c.qInv ^ 2)) = 0 := by
  have hFt := superallowed_ft_rad_master_cleared (c := c)
  have hGn := c.gamma_n_rad_cleared
  unfold neutronRadKernel at hGn
  linear_combination
    2 * c.FtRad * hGn
      + c.ln2 * c.fC * (1 + c.dOut) * (1 + 3 * (c.gA * (1 + c.dLam)) ^ 2) * hFt

/-- **Nontrivial Rational Consistency Witness (`q = 2, q⁻¹ = 1/2` over `ℚ`):**
Constructs a strictly positive non-vacuous `ℚ` realization of
`InnerGammaWRadiativeBoxAndAtomicShiftClass ℚ` (`dOut, dRV, dLam, FtRad, GammaNRad, tauNRad > 0`),
certifying that all cleared equations in the hypothesis bundle are mutually consistent. -/
theorem innerGammaWRadiativeBox_rational_consistent :
    Nonempty (InnerGammaWRadiativeBoxAndAtomicShiftClass ℚ) := by
  refine ⟨{
    q := 2
    qInv := 1 / 2
    alphaV := 1
    me := 1
    mp := 1
    MW := QOU.StandardModel.twoMulP 2 (3 / 2 : ℚ) * 4
    MZ := QOU.StandardModel.twoMulP 3 (3 / 2 : ℚ) * (5 / 2 : ℚ) ^ 2
    pi3HbarLn2 := 25
    ln2 := 1
    fC := 1
    gA := 1
    dOut := 1 / 50
    dRV := 1 / 40
    dLam := 1 / 200
    FtTree := 122
    FtRad := 4880 / 41
    GammaNRad := 337075473 / 19520000000
    tauNRad := 19520000000 / 337075473
    Be := fun Z => (Z : ℚ) ^ 2
    q_mul_qInv := by norm_num
    be_zero := by norm_num
    plancherel_mz_mw_cleared := by
      unfold qTwo hSkein QOU.StandardModel.twoMulP
      norm_num
    ft_tree_cleared := by
      unfold qTwo hSkein
      norm_num
    ft_rad_cleared := by
      unfold superallowedFtClearedLaw
      norm_num
    gamma_n_rad_cleared := by
      unfold qTwo hSkein neutronRadKernel
      norm_num
    tau_mul_gamma := by norm_num
  }⟩

/-- **Bundled Stage-`T2` Package Theorem (`inner_radiative_box_and_atomic_beta_shift_package`):**
Packages the four Stage-`T2` pre-fibre results of `prop:inner-gamma-w-radiative-box-beta-shift`
into four conjuncts over a strict ordered commutative ring `R`:
1. Cleared radiative-dressed `ℱt` and vector-plus-axial free-neutron rate factorization, universal
   `(|V_ud|², Δ_R^V)` cancellation in the `Γ_n / Γ_{0⁺→0⁺}` ratio, and strict decrease of `ℱt_rad`
   and `τ_n^rad` when `Δ_R^V > 0` and `δ_RC^λ > 0`.
2. Convention-free `Λ⁵(V ⊕ W*)` determinant invariant `-6 Q̄ Q_ℓ = 1` (`3 - 6 Q̄ Q_ℓ = 4`),
   Kinoshita–Lee–Nauenberg `+48 L² - 48 L² = 0` outer infrared double-log cancellation, and
   Sirlin's (1967) eq. (20c) relativistic harmonic-moment constants `(-3, 81/10, -4/3)` over `ℚ`.
3. `SU(6)` constituent Sachs magnetic moments `(μ_p⁽⁰⁾ + μ_n⁽⁰⁾, μ_p⁽⁰⁾ - μ_n⁽⁰⁾, 2 μ_p⁽⁰⁾) = (1, 5, 6)`,
   positive-coefficient factorization `162 [2]_q⁴ - 75 [3]_q² = 3 (29 h⁴ + 282 h² + 639)`, and
   unconditional positivity `0 < axialMinusVectorBornSym3Cleared q q⁻¹`.
4. Opposite-sign atomic electron-binding boundary shifts `+ΔB_e(Z)` (`β⁻`) versus `-ΔB_e(Z)`
   (`β⁺`), strict `β⁺` endpoint and fifth-power Sargent phase-space reduction when `B_e(Z) < B_e(Z+1)`,
   and discrete Thomas–Fermi `Z⁷` monotonicity and convexity. -/
theorem inner_radiative_box_and_atomic_beta_shift_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv : R) (hq : q * qInv = 1)
    (yV yW : R) (hdet : 2 * yV + 3 * yW = 0) (hQell : (2 * (yV + 3 * yW)) ^ 2 = 1)
    (K fC V2 gA0 dOut dRV dLam FtRad FtTree : R)
    (hFtPos : 0 < FtRad) (hOutPos : 0 < 1 + dOut) (hdRVPos : 0 < dRV)
    (hgAPos : 0 < gA0) (hdLamPos : 0 < dLam)
    (hFtLaw : superallowedFtClearedLaw FtRad FtTree dRV)
    (MnucPar MnucDau me : R) (Be : ℕ → R) (Z : ℕ)
    (hBeLt : Be Z < Be (Z + 1))
    (hExo : 0 < qBetaPlusFromQEC MnucPar MnucDau me Be Z) :
    (axialDressedFactor dRV dLam - (1 + dRV) = (1 + dRV) * dLam * (2 + dLam) ∧
      2 * neutronFullRate K fC V2 1 gA0 dOut dRV dLam =
        fC * (1 + dOut) * (1 + 3 * (gA0 * (1 + dLam)) ^ 2) * superallowedFullRate K V2 dRV ∧
      FtRad < FtTree ∧
      neutronRadKernel 1 gA0 dOut 0 0 < neutronRadKernel 1 gA0 dOut dRV dLam) ∧
    ((-6 * (yV + yW) * (2 * (yV + 3 * yW)) = 1 ∧
        3 - 6 * (yV + yW) * (2 * (yV + 3 * yW)) = 4) ∧
      (∀ lM pi2 L lnu ln1mu u1 u2 : R,
        sirlinClearedRelIntegrand lM pi2 L lnu ln1mu u1 u2 =
          L * (16 * u1 + 2 * u2 - 72 + 48 * ln1mu - 48 * lnu)
            + ((36 * lM - 9 - 8 * pi2)
                + 8 * (lnu - 1) * (2 * u1 - 9 + 6 * ln1mu)
                + 2 * lnu * (24 + u2 - 24 * lnu))) ∧
      (weightW0 monomMoment1 = 1 ∧
        (4 * weightWDiv1 monomMoment1 + weightWDiv2 monomMoment1 - 6
          + 4 * weightW0 monomMomentLn1mU - 4 * weightW0 monomMomentLnU) = -3 ∧
        (-3 / 4
          + 4 * (weightWDiv1 monomMomentLnU - weightWDiv1 monomMoment1)
          + 4 * ((-3 / 2) * (weightW0 monomMomentLnU - 1))
          + 4 * (weightW0 monomMomentLnULn1mU_rat - weightW0 monomMomentLn1mU)
          + 4 * weightW0 monomMomentLnU + weightWDiv2 monomMomentLnU
          - 4 * weightW0 monomMomentLnU2) = 81 / 10 ∧
        (-2 / 3 + 4 * weightW0 monomMomentLnULn1mU_pi2) = -4 / 3)) ∧
    (threeMulConstituentMuP (2 : R) (-1) + threeMulConstituentMuN (2 : R) (-1) = 3 * 1 ∧
      threeMulConstituentMuP (2 : R) (-1) - threeMulConstituentMuN (2 : R) (-1) = 3 * 5 ∧
      axialMinusVectorBornSym3Cleared q qInv =
        3 * (29 * hSkein q qInv ^ 4 + 282 * hSkein q qInv ^ 2 + 639) ∧
      0 < axialMinusVectorBornSym3Cleared q qInv) ∧
    (qBetaMinusAtomic MnucPar MnucDau me Be Z = qBetaBare MnucPar MnucDau me + deltaBe Be Z ∧
      qBetaPlusFromQEC MnucPar MnucDau me Be Z = qBetaBare MnucPar MnucDau me - deltaBe Be Z ∧
      qBetaPlusFromQEC MnucPar MnucDau me Be Z ^ 5 < qBetaBare MnucPar MnucDau me ^ 5 ∧
      (Z : R) ^ 7 < ((Z + 1 : ℕ) : R) ^ 7 ∧
      0 < ((Z + 2 : ℕ) : R) ^ 7 - 2 * ((Z + 1 : ℕ) : R) ^ 7 + (Z : R) ^ 7) := by
  have hInPos : 0 < 1 + dRV := by linarith
  have hCoupl : 0 < (1 : R) ^ 2 + 3 * gA0 ^ 2 := by
    have hsq : 0 < gA0 ^ 2 := sq_pos_of_pos hgAPos
    linarith
  have hK1 := neutronRadKernel_lt_of_pos_inner (gV := (1 : R)) (gA0 := gA0) hOutPos hdRVPos hCoupl
  have hK2 := neutronRadKernel_lt_of_pos_axial (gV := (1 : R)) hOutPos hInPos hgAPos hdLamPos
  obtain ⟨_, hAxProd, hAxFour⟩ := innerBox_axialCoeff_of_determinant yV yW hdet hQell
  obtain ⟨_, _, hMuIsoS, hMuIsoV, _⟩ := constituent_sachs_magnetic_moments_exact (R := R)
  obtain ⟨hBm, hBp, _⟩ := atomic_beta_opposite_sign_shifts MnucPar MnucDau me Be Z
  obtain ⟨_, _, hSarg⟩ :=
    betaPlus_atomic_shift_lowers_endpoint_and_sargent5 MnucPar MnucDau me Be Z hBeLt hExo
  obtain ⟨hZmono, hZconv⟩ := thomasFermi_z7_strict_mono_and_convex (R := R) Z
  exact ⟨
    ⟨axialDressedFactor_sub_vector dRV dLam,
     cleared_neutron_superallowed_rate_ratio K fC V2 gA0 dOut dRV dLam,
     superallowed_ft_lt_tree_of_pos_inner hFtPos hdRVPos hFtLaw,
     lt_trans hK1 hK2⟩,
    ⟨⟨hAxProd, hAxFour⟩,
     sirlin1967_kln_double_log_cancels,
     sirlin1967_relativistic_outer_moments_exact⟩,
    ⟨hMuIsoS, hMuIsoV,
     axialMinusVectorBornSym3Cleared_eq_pos_poly q qInv hq,
     axialMinusVectorBornSym3Cleared_pos q qInv hq⟩,
    ⟨hBm, hBp, hSarg, hZmono, hZconv⟩
  ⟩

end ConditionalBridgeAndRationalWitness

end QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift
