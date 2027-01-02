import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Crow Instability Linearised Dispersion and Approach-Amplification Algebra

Algebraic and ordered-field formalisation for content block
`rem:crow-approach-amplification` (`fluid-dynamics/crow-approach-amplification.md`,
bean `qou-7fi2`, U3 of the model-to-PDE uniformity decomposition `qou-ohaz`).

In Crow's linear stability analysis of an anti-parallel vortex filament pair
(`crow1970`, AIAA J. 8 (1970) 2172–2179; `saffman1992`, §11.3), sinusoidal
symmetric-mode transverse displacements `(y_s, z_s)` at axial wavenumber `k`
(`β = k d`) evolve in dimensionless time `τ = (Γ / (2π d²)) t` under the
off-diagonal mutual-plus-self-induction matrix

  `M(aMut, bMut) = [[0, aMut], [bMut, 0]]`,

where `aMut(β) = 1 − ψ(β) + β² ϖ(β δ/d)` and `bMut(β) = 1 + χ(β) − β² ϖ(β δ/d)`.

This module stays strictly on the algebraic and ordered-field side of the
transcendental boundary (zero `Real.*` imports, matching
`QOU.FluidDynamics.pair_viscous_core_race` and
`QOU.FluidDynamics.pair_phase1_riccati`) and proves:

1. **Quadratic dispersion and neutral long-wave mode (`[CommRing R]`):**
   `M` is traceless with `det M = −aMut · bMut`, satisfies `M² = (aMut · bMut) • I₂`,
   admits the exact unstable eigenvector `![aMut, s]` whenever `s² = aMut · bMut`,
   and collapses to zero growth rate at the `aMut = 0` (`β → 0`) rigid-translation
   limit.
2. **Instability band, modal inclination, and strain-race exponent law
   (`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` with explicit units):**
   Strict instability `0 < s²` holds iff `aMut` and `bMut` have the same strict
   sign; the modal plane slope satisfies `(s · aMut⁻¹)² = bMut · aMut⁻¹`; and under
   the circulation-free strain-race scaling `(d²_strain)² = d₀² · V₁,₀`,
   `(d₀² · (d²_strain)⁻¹)² = d₀² · V₁,₀⁻¹`, converting half-integer `d₀² / d²_ov`
   powers into one-quarter `d₀² / V₁,₀` powers without transcendental logarithms.
3. **Uniform viscous engagement cap (cleared-denominator / unit form):**
   Taking the earlier engagement `d²_eng = max d²_strain d²_visc` with
   `(r + 4ν) · d²_visc = 4ν · d₀² + r · a₀²` caps the separation-shrinkage ratio
   `4ν · d₀² ≤ (r + 4ν) · d²_eng` uniformly across all core ratios `d²_strain` and
   initial core variances `0 ≤ a₀² < d₀²`.

## References

- [rem:crow-approach-amplification]
- [crow1970] S. C. Crow, *AIAA J.* **8** (1970), 2172–2179, Eqs. (24)–(29).
- [saffman1992] P. G. Saffman, *Vortex Dynamics*, Cambridge Univ. Press (1992), §11.3.
-/

namespace QOU.FluidDynamics.CrowDispersion

/-! ## §1  Quadratic dispersion algebra over a general commutative ring -/

section CommRingDispersion

variable {R : Type*} [CommRing R]

/-- Linearised `2 × 2` symmetric-mode transverse displacement matrix
`[[0, aMut], [bMut, 0]]` in units of `Γ / (2π d²)`. -/
def crowMatrix (aMut bMut : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, aMut; bMut, 0]

/-- Squared dimensionless Crow growth rate `s² = aMut · bMut`. -/
def crowGrowthSq (aMut bMut : R) : R :=
  aMut * bMut

/-- The linearised Crow coupling matrix is traceless (Hamiltonian / area-preserving
in the transverse `(y_s, z_s)` plane). -/
-- Ref: [crow1970] Eq. (26)
theorem crowMatrix_trace_eq_zero (aMut bMut : R) :
    Matrix.trace (crowMatrix aMut bMut) = 0 := by
  simp [crowMatrix, Matrix.trace, Fin.sum_univ_two]

/-- The determinant of `crowMatrix` equals `−crowGrowthSq aMut bMut`. -/
-- Ref: [crow1970] Eq. (28)
theorem crowMatrix_det_eq_neg_growthSq (aMut bMut : R) :
    Matrix.det (crowMatrix aMut bMut) = -crowGrowthSq aMut bMut := by
  simp [crowMatrix, crowGrowthSq, Matrix.det_fin_two]

/-- Exact Cayley–Hamilton involution identity: `M² = (aMut · bMut) • 1`. -/
-- Ref: [crow1970] Eqs. (26)–(28)
theorem crowMatrix_sq_eq_growthSq_smul (aMut bMut : R) :
    crowMatrix aMut bMut * crowMatrix aMut bMut =
      crowGrowthSq aMut bMut • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [crowMatrix, crowGrowthSq, Matrix.mul_apply, Fin.sum_univ_two, mul_comm]

/-- Division-free unstable eigenmode identity: whenever `s² = aMut · bMut`,
the vector `![aMut, s]` is an exact eigenvector of `crowMatrix aMut bMut`
with eigenvalue `s`. -/
-- Ref: [crow1970] Eq. (29); [saffman1992] §11.3
theorem crowMatrix_eigenmode_vec (aMut bMut s : R)
    (hs : s ^ 2 = crowGrowthSq aMut bMut) :
    (crowMatrix aMut bMut).mulVec ![aMut, s] = s • ![aMut, s] := by
  ext i
  fin_cases i
  · simp [crowMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    ring
  · simp [crowMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    calc
      bMut * aMut = crowGrowthSq aMut bMut := by simp [crowGrowthSq, mul_comm]
      _ = s ^ 2 := hs.symm
      _ = s * s := sq s

/-- Long-wavelength (`β → 0`) neutral-mode vanishing: when `aMut = 0` (rigid
transverse translation induces zero normal velocity), the squared Crow growth
rate vanishes identically regardless of the shear entry `bMut`. -/
-- Ref: [saffman1992] §11.3
theorem crow_longwave_neutral_mode (bMut : R) :
    crowGrowthSq (0 : R) bMut = 0 := by
  simp [crowGrowthSq]

end CommRingDispersion

/-! ## §2  Unit-ring inclination slope and strain-race exponent identities -/

section UnitIdentities

variable {K : Type*} [CommRing K]

/-- Squared tangent of the unstable Crow eigenmode plane angle:
from `![aMut, s]`, the slope ratio `z_s / y_s = s · aMut⁻¹` satisfies
`(s · aMut⁻¹)² = bMut · aMut⁻¹` (giving `θ* ≈ 47.7°` at `a/d = 0.1`). -/
-- Ref: [crow1970] Eq. (29)
theorem crow_inclination_tan_sq (aMut : Kˣ) (bMut s : K)
    (hs : s ^ 2 = crowGrowthSq (aMut : K) bMut) :
    (s * ((aMut⁻¹ : Kˣ) : K)) ^ 2 = bMut * ((aMut⁻¹ : Kˣ) : K) := by
  unfold crowGrowthSq at hs
  have ha : (aMut : K) * ((aMut⁻¹ : Kˣ) : K) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  linear_combination ((aMut⁻¹ : Kˣ) : K) ^ 2 * hs + bMut * ((aMut⁻¹ : Kˣ) : K) * ha

/-- Circulation-free strain-race conversion over any commutative ring with units `d2Strain, v10`.
Along `d2Strain² = d0sq · v10`, the squared separation-shrinkage ratio
`(d0sq · d2Strain⁻¹)²` equals `d0sq · v10⁻¹`. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
theorem strain_overlap_ratio_sq_eq_core_ratio
    (d0sq : K) (d2Strain v10 : Kˣ)
    (hrace : (d2Strain : K) ^ 2 = d0sq * (v10 : K)) :
    (d0sq * ((d2Strain⁻¹ : Kˣ) : K)) ^ 2 = d0sq * ((v10⁻¹ : Kˣ) : K) := by
  have hd : (d2Strain : K) ^ 2 * ((d2Strain⁻¹ : Kˣ) : K) ^ 2 = 1 := by
    rw [← mul_pow, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_pow]
  have hv : (v10 : K) * ((v10⁻¹ : Kˣ) : K) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  linear_combination (-d0sq * ((d2Strain⁻¹ : Kˣ) : K) ^ 2 * ((v10⁻¹ : Kˣ) : K)) * hrace
    + d0sq * ((v10⁻¹ : Kˣ) : K) * hd
    - d0sq ^ 2 * ((d2Strain⁻¹ : Kˣ) : K) ^ 2 * hv

/-- Polynomial fourth-power law for rational growth rates: if `aLin² = (d0sq · d2Strain⁻¹)^p`
along the strain-race overlap `d2Strain² = d0sq · v10`, then `aLin⁴ = (d0sq · v10⁻¹)^p`. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
theorem crow_strain_power_law_fourth_pow
    (d0sq : K) (d2Strain v10 : Kˣ) (aLin : K) (p : ℕ)
    (hrace : (d2Strain : K) ^ 2 = d0sq * (v10 : K))
    (ha : aLin ^ 2 = (d0sq * ((d2Strain⁻¹ : Kˣ) : K)) ^ p) :
    aLin ^ 4 = (d0sq * ((v10⁻¹ : Kˣ) : K)) ^ p := by
  have hsq := strain_overlap_ratio_sq_eq_core_ratio d0sq d2Strain v10 hrace
  calc
    aLin ^ 4 = (aLin ^ 2) ^ 2 := by ring
    _ = ((d0sq * ((d2Strain⁻¹ : Kˣ) : K)) ^ p) ^ 2 := by rw [ha]
    _ = ((d0sq * ((d2Strain⁻¹ : Kˣ) : K)) ^ 2) ^ p := by ring
    _ = (d0sq * ((v10⁻¹ : Kˣ) : K)) ^ p := by rw [hsq]

end UnitIdentities

/-! ## §3  Ordered-ring instability band and viscous engagement bounds -/

section OrderedRingApproach

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Crow instability band criterion: `0 < crowGrowthSq aMut bMut` holds if and
only if the two induction factors `aMut` and `bMut` share the same strict sign. -/
-- Ref: [crow1970] Eq. (28); [saffman1992] §11.3 Eq. (12)
theorem crow_unstable_iff_same_sign (aMut bMut : K) :
    0 < crowGrowthSq aMut bMut ↔ (0 < aMut ∧ 0 < bMut) ∨ (aMut < 0 ∧ bMut < 0) := by
  unfold crowGrowthSq
  exact mul_pos_iff

/-- Linearised separation squared `d₀² - r · t` at time `t` (matching `PairViscousRace.sepSq`). -/
def sepSq (d0sq r t : K) : K := d0sq - r * t

/-- Earlier-engagement separation squared with unit denominator `uDen` representing `r + 4ν`:
`max d2Strain (d0sq - r · (d0sq - a0sq) · uDen⁻¹)`. -/
def d2Engage (d0sq d2Strain a0sq r : K) (uDen : Kˣ) : K :=
  max d2Strain (sepSq d0sq r ((d0sq - a0sq) * ((uDen⁻¹ : Kˣ) : K)))

/-- Closed-form expression for the viscous-race engagement separation squared:
`sepSq d0sq r ((d0sq - a0sq) · (r + 4ν)⁻¹) = (4ν · d0sq + r · a0sq) · (r + 4ν)⁻¹`. -/
theorem d2_viscous_eq_explicit (d0sq a0sq r ν : K) (uDen : Kˣ) (hDen : (uDen : K) = r + 4 * ν) :
    sepSq d0sq r ((d0sq - a0sq) * ((uDen⁻¹ : Kˣ) : K)) =
      (4 * ν * d0sq + r * a0sq) * ((uDen⁻¹ : Kˣ) : K) := by
  unfold sepSq
  have hu : (r + 4 * ν) * ((uDen⁻¹ : Kˣ) : K) = 1 := by
    rw [← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  linear_combination -d0sq * hu

/-- The earlier-engagement separation squared is strictly positive for all `d2Strain : K`
whenever `0 < r`, `0 < ν`, `0 ≤ a0sq < d0sq`, and `uDen = r + 4ν`. -/
theorem d2Engage_pos (d0sq d2Strain a0sq r ν : K) (uDen : Kˣ) (hDen : (uDen : K) = r + 4 * ν)
    (hr : 0 < r) (hν : 0 < ν) (ha0 : 0 ≤ a0sq) (hlt : a0sq < d0sq) :
    0 < d2Engage d0sq d2Strain a0sq r uDen := by
  unfold d2Engage
  rw [d2_viscous_eq_explicit d0sq a0sq r ν uDen hDen]
  have hd0 : 0 < d0sq := lt_of_le_of_lt ha0 hlt
  have hden_pos : 0 < (uDen : K) := by rw [hDen]; linarith
  have hinv_pos : 0 < ((uDen⁻¹ : Kˣ) : K) := by
    have hm : (uDen : K) * ((uDen⁻¹ : Kˣ) : K) = 1 := by
      rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    exact pos_of_mul_pos_right (by rw [hm]; exact zero_lt_one) (le_of_lt hden_pos)
  have hnum_pos : 0 < 4 * ν * d0sq + r * a0sq := by nlinarith
  exact lt_of_lt_of_le (mul_pos hnum_pos hinv_pos) (le_max_right _ _)

/-- **Uniform viscous cap on separation shrinkage (cleared-denominator form):**
for every strain-race cutoff `d2Strain : K` and every initial core variance `0 ≤ a0sq < d0sq`,
`4ν · d0sq ≤ (r + 4ν) · d2Engage` (equivalently `d0sq / d2Engage ≤ (r + 4ν) / (4ν)`). -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
theorem shrinkRatio_viscous_cap (d0sq d2Strain a0sq r ν : K) (uDen : Kˣ)
    (hDen : (uDen : K) = r + 4 * ν)
    (hr : 0 < r) (hν : 0 < ν) (ha0 : 0 ≤ a0sq) (hlt : a0sq < d0sq) :
    4 * ν * d0sq ≤ (r + 4 * ν) * d2Engage d0sq d2Strain a0sq r uDen := by
  have hd0 : 0 < d0sq := lt_of_le_of_lt ha0 hlt
  have hden_pos : 0 < r + 4 * ν := by linarith
  have hinv_pos : 0 < ((uDen⁻¹ : Kˣ) : K) := by
    have hm : (r + 4 * ν) * ((uDen⁻¹ : Kˣ) : K) = 1 := by
      rw [← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
    exact pos_of_mul_pos_right (by rw [hm]; exact zero_lt_one) (le_of_lt hden_pos)
  have hvisc_le : (4 * ν * d0sq) * ((uDen⁻¹ : Kˣ) : K) ≤
      d2Engage d0sq d2Strain a0sq r uDen := by
    calc
      (4 * ν * d0sq) * ((uDen⁻¹ : Kˣ) : K)
          ≤ (4 * ν * d0sq + r * a0sq) * ((uDen⁻¹ : Kˣ) : K) := by
            apply mul_le_mul_of_nonneg_right _ (le_of_lt hinv_pos)
            nlinarith
      _ = sepSq d0sq r ((d0sq - a0sq) * ((uDen⁻¹ : Kˣ) : K)) :=
            (d2_viscous_eq_explicit d0sq a0sq r ν uDen hDen).symm
      _ ≤ d2Engage d0sq d2Strain a0sq r uDen := le_max_right _ _
  have hmul := mul_le_mul_of_nonneg_left hvisc_le (le_of_lt hden_pos)
  have hu : (r + 4 * ν) * ((uDen⁻¹ : Kˣ) : K) = 1 := by
    rw [← hDen, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hEq : (r + 4 * ν) * ((4 * ν * d0sq) * ((uDen⁻¹ : Kˣ) : K)) = 4 * ν * d0sq := by
    linear_combination (4 * ν * d0sq) * hu
  rwa [hEq] at hmul

/-- **Headline Crow dispersion and approach-engagement summary** for
`rem:crow-approach-amplification`: combines the instability-band sign criterion,
the strain-race exponent identity, positivity of the earlier
engagement separation, and the core-ratio-independent viscous shrinkage cap. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
-- Ref: [crow1970] Eqs. (26)–(29); [saffman1992] §11.3
theorem crow_band_and_engage_summary
    (aMut bMut d0sq : K) (d2Strain v10 : Kˣ) (a0sq r ν : K) (uDen : Kˣ)
    (hDen : (uDen : K) = r + 4 * ν)
    (hrace : (d2Strain : K) ^ 2 = d0sq * (v10 : K))
    (hr : 0 < r) (hν : 0 < ν) (ha0 : 0 ≤ a0sq) (hlt : a0sq < d0sq) :
    (0 < crowGrowthSq aMut bMut ↔ (0 < aMut ∧ 0 < bMut) ∨ (aMut < 0 ∧ bMut < 0)) ∧
    (d0sq * ((d2Strain⁻¹ : Kˣ) : K)) ^ 2 = d0sq * ((v10⁻¹ : Kˣ) : K) ∧
    0 < d2Engage d0sq (d2Strain : K) a0sq r uDen ∧
    4 * ν * d0sq ≤ (r + 4 * ν) * d2Engage d0sq (d2Strain : K) a0sq r uDen :=
  ⟨crow_unstable_iff_same_sign aMut bMut,
   strain_overlap_ratio_sq_eq_core_ratio d0sq d2Strain v10 hrace,
   d2Engage_pos d0sq (d2Strain : K) a0sq r ν uDen hDen hr hν ha0 hlt,
   shrinkRatio_viscous_cap d0sq (d2Strain : K) a0sq r ν uDen hDen hr hν ha0 hlt⟩

end OrderedRingApproach

end QOU.FluidDynamics.CrowDispersion
