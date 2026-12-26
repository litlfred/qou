import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.FluidDynamics.pair_viscous_core_race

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
   (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`):**
   Strict instability `0 < s²` holds iff `aMut` and `bMut` have the same strict
   sign; the modal plane slope satisfies `(s / aMut)² = bMut / aMut`; and under
   the circulation-free strain-race scaling `(d²_strain)³ = d₀² · V₁,₀²`,
   `(d₀² / d²_strain)³ = (d₀² / V₁,₀)²`, converting half-integer `d₀² / d²_ov`
   powers into one-third `d₀² / V₁,₀` powers without transcendental logarithms.
3. **Uniform viscous engagement cap (`PairViscousRace` bridge):**
   Taking the earlier engagement `d²_eng = max d²_strain d²_visc` caps the
   separation-shrinkage ratio `d₀² / d²_eng ≤ (r + 4ν) / (4ν)` uniformly across
   all core ratios `d²_strain` and initial core variances `0 ≤ a₀² < d₀²`.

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

/-! ## §2  Pure-field inclination slope and strain-race exponent identities -/

section FieldIdentities

variable {K : Type*} [Field K]

/-- Squared tangent of the unstable Crow eigenmode plane angle:
from `![aMut, s]`, the slope ratio `z_s / y_s = s / aMut` satisfies
`(s / aMut)² = bMut / aMut` (giving `θ* ≈ 47.7°` at `a/d = 0.1`). -/
-- Ref: [crow1970] Eq. (29)
theorem crow_inclination_tan_sq (aMut bMut s : K)
    (ha : aMut ≠ 0) (hs : s ^ 2 = crowGrowthSq aMut bMut) :
    (s / aMut) ^ 2 = bMut / aMut := by
  unfold crowGrowthSq at hs
  rw [div_pow, hs]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (bMut*aMut⁻¹) * (mul_inv_cancel₀ ha)

/-- Circulation-free strain-race cube-square conversion: when the strain-race
engagement separation `d2Strain` satisfies `d2Strain³ = d0sq · v10²`, the
cubed separation-shrinkage ratio `(d0sq / d2Strain)³` equals `(d0sq / v10)²`.
This is the pure-field identity underlying `(d0sq / d2Strain)^{s*/2} = (d0sq / v10)^{s*/3}`. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
theorem strain_overlap_ratio_cubed_eq_core_ratio_sq
    (d0sq d2Strain v10 : K)
    (hd2 : d2Strain ≠ 0) (hv : v10 ≠ 0)
    (hrace : d2Strain ^ 3 = d0sq * v10 ^ 2) :
    (d0sq / d2Strain) ^ 3 = (d0sq / v10) ^ 2 := by
  rw [div_pow, div_pow, div_eq_div_iff (pow_ne_zero 3 hd2) (pow_ne_zero 2 hv), hrace]
  ring

/-- Polynomial sixth-power law for rational growth rates: if `aLin² = (d0sq / d2Strain)^p`
along the strain-race overlap `d2Strain³ = d0sq · v10²`, then `aLin⁶ = (d0sq / v10)^(2p)`. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
theorem crow_strain_power_law_sixth_pow
    (d0sq d2Strain v10 aLin : K) (p : ℕ)
    (hd2 : d2Strain ≠ 0) (hv : v10 ≠ 0)
    (hrace : d2Strain ^ 3 = d0sq * v10 ^ 2)
    (ha : aLin ^ 2 = (d0sq / d2Strain) ^ p) :
    aLin ^ 6 = (d0sq / v10) ^ (2 * p) := by
  have hcube := strain_overlap_ratio_cubed_eq_core_ratio_sq d0sq d2Strain v10 hd2 hv hrace
  calc
    aLin ^ 6 = (aLin ^ 2) ^ 3 := by ring
    _ = ((d0sq / d2Strain) ^ p) ^ 3 := by rw [ha]
    _ = ((d0sq / d2Strain) ^ 3) ^ p := by ring
    _ = ((d0sq / v10) ^ 2) ^ p := by rw [hcube]
    _ = (d0sq / v10) ^ (2 * p) := by rw [← pow_mul]

end FieldIdentities

/-! ## §3  Ordered-field instability band and viscous engagement bounds -/

section OrderedFieldApproach

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Crow instability band criterion: `0 < crowGrowthSq aMut bMut` holds if and
only if the two induction factors `aMut` and `bMut` share the same strict sign. -/
-- Ref: [crow1970] Eq. (28); [saffman1992] §11.3 Eq. (12)
theorem crow_unstable_iff_same_sign (aMut bMut : K) :
    0 < crowGrowthSq aMut bMut ↔ (0 < aMut ∧ 0 < bMut) ∨ (aMut < 0 ∧ bMut < 0) := by
  unfold crowGrowthSq
  exact mul_pos_iff

/-- Earlier-engagement separation squared: `max` of the strain-race engagement
`d2Strain` and the Lamb–Oseen viscous-race engagement from `PairViscousRace`. -/
def d2Engage (d0sq d2Strain a0sq r ν : K) : K :=
  max d2Strain
    (PairViscousRace.sepSq d0sq r (PairViscousRace.tOverlap d0sq a0sq r ν))

/-- Closed-form expression for the viscous-race engagement separation squared:
`sepSq d0sq r (tOverlap d0sq a0sq r ν) = (4ν · d0sq + r · a0sq) / (r + 4ν)`. -/
theorem d2_viscous_eq_explicit (d0sq a0sq r ν : K) (hr : 0 < r) (hν : 0 < ν) :
    PairViscousRace.sepSq d0sq r (PairViscousRace.tOverlap d0sq a0sq r ν) =
      (4 * ν * d0sq + r * a0sq) / (r + 4 * ν) := by
  unfold PairViscousRace.sepSq PairViscousRace.tOverlap
  have hden : r + 4 * ν ≠ 0 := by linarith
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-d0sq) * (mul_inv_cancel₀ hden)

/-- The earlier-engagement separation squared is strictly positive for all
`d2Strain : K` whenever `0 < r`, `0 < ν`, and `0 ≤ a0sq < d0sq`. -/
theorem d2Engage_pos (d0sq d2Strain a0sq r ν : K)
    (hr : 0 < r) (hν : 0 < ν) (ha0 : 0 ≤ a0sq) (hlt : a0sq < d0sq) :
    0 < d2Engage d0sq d2Strain a0sq r ν := by
  unfold d2Engage
  exact lt_of_lt_of_le
    (PairViscousRace.sep_pos_at_tOverlap d0sq a0sq r ν hr hν ha0 hlt)
    (le_max_right _ _)

/-- **Uniform viscous cap on separation shrinkage:** for every strain-race
cutoff `d2Strain : K` (arbitrarily small as core volume `V₁,₀ → 0⁺`) and every
initial core variance `0 ≤ a0sq < d0sq`, the separation-shrinkage factor
`d0sq / d2Engage` is uniformly bounded above by `(r + 4ν) / (4ν)`. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
theorem shrinkRatio_viscous_cap (d0sq d2Strain a0sq r ν : K)
    (hr : 0 < r) (hν : 0 < ν) (ha0 : 0 ≤ a0sq) (hlt : a0sq < d0sq) :
    d0sq / d2Engage d0sq d2Strain a0sq r ν ≤ (r + 4 * ν) / (4 * ν) := by
  have hd0 : 0 < d0sq := lt_of_le_of_lt ha0 hlt
  have hden : 0 < r + 4 * ν := by linarith
  have h4ν : 0 < 4 * ν := by linarith
  have heng_pos : 0 < d2Engage d0sq d2Strain a0sq r ν :=
    d2Engage_pos d0sq d2Strain a0sq r ν hr hν ha0 hlt
  have hvisc_le : (4 * ν * d0sq) / (r + 4 * ν) ≤ d2Engage d0sq d2Strain a0sq r ν := by
    calc
      (4 * ν * d0sq) / (r + 4 * ν)
          ≤ (4 * ν * d0sq + r * a0sq) / (r + 4 * ν) := by
            apply div_le_div_of_nonneg_right _ (le_of_lt hden)
            nlinarith
      _ = PairViscousRace.sepSq d0sq r (PairViscousRace.tOverlap d0sq a0sq r ν) :=
            (d2_viscous_eq_explicit d0sq a0sq r ν hr hν).symm
      _ ≤ d2Engage d0sq d2Strain a0sq r ν := le_max_right _ _
  rw [div_le_div_iff₀ heng_pos h4ν]
  have hmul : 4 * ν * d0sq ≤ (r + 4 * ν) * d2Engage d0sq d2Strain a0sq r ν := by
    have := (div_le_iff₀ hden).mp hvisc_le
    linarith
  linarith

/-- **Headline Crow dispersion and approach-engagement summary** for
`rem:crow-approach-amplification`: combines the instability-band sign criterion,
the strain-race cube-square exponent identity, positivity of the earlier
engagement separation, and the core-ratio-independent viscous shrinkage cap. -/
-- Ref: [leitner2026] fluid-dynamics/crow-approach-amplification
-- Ref: [crow1970] Eqs. (26)–(29); [saffman1992] §11.3
theorem crow_band_and_engage_summary
    (aMut bMut d0sq d2Strain v10 a0sq r ν : K)
    (hd2 : d2Strain ≠ 0) (hv : v10 ≠ 0)
    (hrace : d2Strain ^ 3 = d0sq * v10 ^ 2)
    (hr : 0 < r) (hν : 0 < ν) (ha0 : 0 ≤ a0sq) (hlt : a0sq < d0sq) :
    (0 < crowGrowthSq aMut bMut ↔ (0 < aMut ∧ 0 < bMut) ∨ (aMut < 0 ∧ bMut < 0)) ∧
    (d0sq / d2Strain) ^ 3 = (d0sq / v10) ^ 2 ∧
    0 < d2Engage d0sq d2Strain a0sq r ν ∧
    d0sq / d2Engage d0sq d2Strain a0sq r ν ≤ (r + 4 * ν) / (4 * ν) :=
  ⟨crow_unstable_iff_same_sign aMut bMut,
   strain_overlap_ratio_cubed_eq_core_ratio_sq d0sq d2Strain v10 hd2 hv hrace,
   d2Engage_pos d0sq d2Strain a0sq r ν hr hν ha0 hlt,
   shrinkRatio_viscous_cap d0sq d2Strain a0sq r ν hr hν ha0 hlt⟩

end OrderedFieldApproach

end QOU.FluidDynamics.CrowDispersion
