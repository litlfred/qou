/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.LinearSpectralMeasureReduction

/-!
# QOU.Nuclear.SpectralMeasureUnit — the unit `I₀²` is a choice of normalising mode

Attack on the energy unit of `conj:linear-spectral-measure` (preregistration
`computations/probes/spectral_unit_i0/PREREGISTRATION.md`, test U3; audit
`docs/audits/2026-12-15-spectral-measure-unit.md`).

Under the Dirac observation law (`diracModeWeight ρ k = ħ·ρᵏ`, `ρ = q⁻¹`) the class
`LinearSpectralMeasure` holds with unit `I₀² = m_e·c` iff `c(q − 1) = q³`
(`linearSpectralMeasure_dirac_unit_iff`). This file identifies that `c`:

* `c(q − 1) = q³ ↔ c·w₂ = 1` (`unit_iff_mode_two`): the required unit is the one that gives the
  word `X²Y` (spectral mode `k = 2`, Hilbert degree 1 of `𝒪(SL₂)`, the generator level) weight
  exactly `m_e`;
* `w₂·(q·ℳ₁(ρ)) = ħρℳ₁(ρ)` and `w₁·ℳ₁(ρ) = ħρℳ₁(ρ)` (`dirac_eq_mode_two_production`,
  `dirac_eq_mode_one`): the production measure `q·ℳ₁` is the Dirac sum normalised at mode 2,
  the plain Hilbert series `ℳ₁` (the corpus's `activated_spectral_q_average` weights `x^{k−1}`)
  is the Dirac sum normalised at mode 1;
* if the unit normalises mode `j` (`c·w_j = 1`), the class holds iff `j = 2`
  (`linearSpectralMeasure_mode_normalised_iff`); in particular normalising the first activated
  mode refutes it for every `q > 1` (`not_linearSpectralMeasure_of_mode_one`).

So the conjecture's prefactor is exactly the premise "the generator mode carries `m_e`". No
corpus result says which mode carries `m_e`; this file proves the equivalence, not the premise.
Ring-first: `q⁻¹` is `Ring.inverse q`, every unit is a hypothesis. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralMeasureUnit

open QOU.MassTheory.MTower.SpectralLoopCurrent QOU.Nuclear.ProductionBindingHypotheses
open QOU.Nuclear.LinearSpectralMeasureReduction

section Ring

variable {K : Type*} [CommRing K]

/-- Mode `k + 1` is mode `1` times `ρᵏ`: the corpus activated weights `x^{k−1}` are the Dirac
weights normalised at the first activated mode. -/
theorem diracModeWeight_eq_mode_one_mul (ρ : K) (k : ℕ) :
    diracModeWeight ρ (k + 1) = diracModeWeight ρ 1 * ρ ^ k := by
  unfold diracModeWeight; ring

/-- **Mode-1 normalisation.** `ħρℳ₁(ρ) = w₁·ℳ₁(ρ)`. -/
theorem dirac_eq_mode_one (ρ : K) :
    diracSpectralMeasure ρ = diracModeWeight ρ 1 * spectralMultiplierM1 ρ := by
  unfold diracSpectralMeasure diracModeWeight; ring

/-- **Mode-2 normalisation is the production measure.** With `q·ρ = 1`,
`ħρℳ₁(ρ) = w₂·(q·ℳ₁(ρ))`. -/
theorem dirac_eq_mode_two_production {q ρ : K} (hqρ : q * ρ = 1) :
    diracSpectralMeasure ρ = diracModeWeight ρ 2 * (q * spectralMultiplierM1 ρ) := by
  unfold diracSpectralMeasure diracModeWeight
  linear_combination (-(1 - ρ) * ρ * spectralMultiplierM1 ρ) * hqρ

/-- **The required unit is the inverse mode-2 weight.** With `q·ρ = 1`,
`c·(q − 1) = q³ ↔ c·w₂ = 1`. -/
theorem unit_iff_mode_two {q ρ c : K} (hqρ : q * ρ = 1) :
    c * (q - 1) = q ^ 3 ↔ c * diracModeWeight ρ 2 = 1 := by
  unfold diracModeWeight
  constructor
  · intro h
    linear_combination ρ ^ 3 * h + (q ^ 2 * ρ ^ 2 + q * ρ + 1 - c * ρ ^ 2) * hqρ
  · intro h
    linear_combination q ^ 3 * h + c * (q ^ 2 * ρ ^ 2 + q * ρ + 1 - q * (q * ρ + 1)) * hqρ

/-- Under mode-1 normalisation the pair weight is `m_e·ℳ₁(q⁻¹)·b₁`. -/
theorem pairWeight_of_mode_one {q me b1 c : K} (hc : c * diracModeWeight (Ring.inverse q) 1 = 1) :
    me * c * diracSpectralMeasure (Ring.inverse q) * b1 =
      me * spectralMultiplierM1 (Ring.inverse q) * b1 := by
  rw [dirac_eq_mode_one]
  linear_combination me * spectralMultiplierM1 (Ring.inverse q) * b1 * hc

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The class is the mode-2 normalisation.** Under the Dirac law with unit `I₀² = m_e·c`,
`LinearSpectralMeasure ↔ c·w₂(q⁻¹) = 1`. -/
theorem linearSpectralMeasure_iff_mode_two {q me b1 c : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1) :
    LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ↔
      c * diracModeWeight (Ring.inverse q) 2 = 1 := by
  rw [linearSpectralMeasure_dirac_unit_iff hq hu uρ hme hb1]
  exact unit_iff_mode_two (Ring.mul_inverse_cancel q hu)

/-- **Which mode carries `m_e`.** If the unit normalises mode `j` (`c·w_j = 1`), the class holds
iff `j = 2`, for every `q > 1`. -/
theorem linearSpectralMeasure_mode_normalised_iff {q me b1 c : K} (j : ℕ) (hq : 1 < q)
    (hu : IsUnit q) (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hc : c * diracModeWeight (Ring.inverse q) j = 1) :
    LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ↔
      j = 2 := by
  rw [linearSpectralMeasure_iff_mode_two hq hu uρ hme hb1]
  obtain ⟨hρ0, hρ1⟩ := inverse_mem_Ioo hq hu
  set ρ := Ring.inverse q
  constructor
  · intro h2
    have hw : diracModeWeight ρ 2 = diracModeWeight ρ j := by
      have hcu : IsUnit c := IsUnit.of_mul_eq_one (a := _) _ hc
      exact (hcu.mul_right_inj).mp (h2.trans hc.symm)
    unfold diracModeWeight at hw
    have hp : ρ ^ 2 = ρ ^ j := (uρ.mul_right_inj).mp hw
    exact ((pow_right_strictAnti₀ hρ0 hρ1).injective hp).symm
  · rintro rfl; exact hc

/-- **Mode-1 normalisation refutes the class.** If the first activated mode `XY` carries `m_e`
(`c·w₁ = 1`, the corpus's own activated weights `x^{k−1}`), the pair weight is `m_e·ℳ₁(q⁻¹)·b₁`
and the class fails for every `q > 1`. -/
theorem not_linearSpectralMeasure_of_mode_one {q me b1 c : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hc : c * diracModeWeight (Ring.inverse q) 1 = 1) :
    ¬ LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) := by
  rw [linearSpectralMeasure_mode_normalised_iff 1 hq hu uρ hme hb1 hc]
  decide

end Ordered


section GeneratorMode

/-! ### The conjecture as one premise (owner card 2026-12-15, R1)

`conj:linear-spectral-measure` is restated as the premise that the generator mode carries the
electron unit: `I₀²·w₂(q⁻¹) = m_e`, the pair weight being the Dirac-law sum
`I₀²·ħ_q q⁻¹ℳ₁(q⁻¹)·b₁`. Under the premise the production pair weight follows
(`linearSpectralMeasure_of_generatorModeUnit`, any commutative ring), and conversely the
production pair weight forces the premise (`generatorModeUnit_of_linearSpectralMeasure`). -/

/-- **Conjecture: the generator mode carries the electron unit.** The pair current unit `I0sq`
gives the Dirac word `X²Y` (weight `w₂ = ħ_q q⁻²`) the weight `m_e`. A `Prop` class with no
instance. -/
class GeneratorModeUnit (K : Type*) [CommRing K] (q I0sq me : K) : Prop where
  unit_eq : I0sq * diracModeWeight (Ring.inverse q) 2 = me

/-- Under the premise, the Dirac-law pair weight is the production pair weight
`m_e·q·ℳ₁(q⁻¹)·b₁`. -/
theorem linearSpectralMeasure_of_generatorModeUnit {K : Type*} [CommRing K] {q I0sq me b1 : K}
    [h : GeneratorModeUnit K q I0sq me] (hu : IsUnit q) :
    LinearSpectralMeasure K q me b1 (I0sq * diracSpectralMeasure (Ring.inverse q) * b1) := by
  refine ⟨?_⟩
  rw [dirac_eq_mode_two_production (Ring.mul_inverse_cancel q hu), ← h.unit_eq]
  ring

/-- Conversely, if the Dirac-law pair weight is the production one, the generator mode carries
`m_e`. -/
theorem generatorModeUnit_of_linearSpectralMeasure {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q I0sq me b1 : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (h : LinearSpectralMeasure K q me b1 (I0sq * diracSpectralMeasure (Ring.inverse q) * b1)) :
    GeneratorModeUnit K q I0sq me := by
  have e : me * (Ring.inverse me * I0sq) = I0sq := by
    rw [← mul_assoc, Ring.mul_inverse_cancel me hme, one_mul]
  rw [← e] at h
  have hc := (linearSpectralMeasure_iff_mode_two hq hu uρ hme hb1).mp h
  have em : me * Ring.inverse me = 1 := Ring.mul_inverse_cancel me hme
  exact ⟨by linear_combination me * hc - I0sq * diracModeWeight (Ring.inverse q) 2 * em⟩

end GeneratorMode


section LaplacianLevel

/-! ### The premise on the Laplacian grading (preregistration
`computations/probes/spectral_unit_i0/PREREGISTRATION-laplacian-level.md`)

In `𝒟 = q⁻¹N + ħ_q P` the Reeb term `P` is the A-block of the square of the odd Dirac operator
(`prop:categorical-dirac-operator-exists`, item 4), and one horizontal step of `𝒟²` weighs `q⁻²`,
two `N` steps. Laplacian level `j` is the Dirac word `X^{2j}Y`.

* L1: level `j` weighs `ħ_q·(ρ²)ʲ`, and level 1 is mode 2 (`laplacianLevelWeight_eq`,
  `laplacianLevelWeight_one`).
* L2: normalising level `j` gives the class iff `j = 1` (`linearSpectralMeasure_laplacian_level_iff`).
* L3: normalising level 1 of the Laplacian's own observation law `(1 − ρ²)(ρ²)ʲ` refutes the class
  (`not_linearSpectralMeasure_of_laplacian_own_level_one`).

So the Laplacian grading picks the level (the first), but the weight at that level must be the
first-order observation `ħ_q`, not the second-order `1 − q⁻²`, which sums the two Dirac modes
`2j`, `2j + 1` (`laplacianOwnWeight_eq_pair`). -/

variable {K : Type*} [CommRing K]

/-- Weight of Laplacian level `j`: the Dirac word `X^{2j}Y`. -/
def laplacianLevelWeight (ρ : K) (j : ℕ) : K := diracModeWeight ρ (2 * j)

/-- **L1.** Level `j` weighs `ħ·(ρ²)ʲ`. -/
theorem laplacianLevelWeight_eq (ρ : K) (j : ℕ) :
    laplacianLevelWeight ρ j = (1 - ρ) * (ρ ^ 2) ^ j := by
  unfold laplacianLevelWeight diracModeWeight; rw [pow_mul]

/-- **L1.** The first Laplacian level is spectral mode 2. -/
theorem laplacianLevelWeight_one (ρ : K) : laplacianLevelWeight ρ 1 = diracModeWeight ρ 2 := rfl

/-- The Laplacian's own observation law: `(1 − ρ²)(ρ²)ʲ` (slot-depth law at `ρ²`). -/
def laplacianOwnWeight (ρ : K) (j : ℕ) : K := (1 - ρ ^ 2) * (ρ ^ 2) ^ j

/-- **Why L3 fails: the Laplacian law coarse-grains the Dirac law.** Level `j` of the
Laplacian's own observation law is the Dirac weight of the pair of modes `2j` and `2j + 1`:
`(1 − ρ²)(ρ²)ʲ = w_{2j} + w_{2j+1}`. So normalising it puts `m_e` on the bucket
`{X^{2j}Y, X^{2j+1}Y}`, not on the single word `X^{2j}Y`. -/
theorem laplacianOwnWeight_eq_pair (ρ : K) (j : ℕ) :
    laplacianOwnWeight ρ j = diracModeWeight ρ (2 * j) + diracModeWeight ρ (2 * j + 1) := by
  unfold laplacianOwnWeight diracModeWeight; rw [pow_succ, pow_mul]; ring

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **L2.** If the unit normalises Laplacian level `j`, the class holds iff `j = 1`. -/
theorem linearSpectralMeasure_laplacian_level_iff {q me b1 c : K} (j : ℕ) (hq : 1 < q)
    (hu : IsUnit q) (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hc : c * laplacianLevelWeight (Ring.inverse q) j = 1) :
    LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ↔
      j = 1 := by
  rw [linearSpectralMeasure_mode_normalised_iff (2 * j) hq hu uρ hme hb1 hc]
  omega

/-- **L3.** Normalising level 1 of the Laplacian's own law refutes the class for every `q > 1`. -/
theorem not_linearSpectralMeasure_of_laplacian_own_level_one {q me b1 c : K} (hq : 1 < q)
    (hu : IsUnit q) (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hc : c * laplacianOwnWeight (Ring.inverse q) 1 = 1) :
    ¬ LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) := by
  rw [linearSpectralMeasure_iff_mode_two hq hu uρ hme hb1]
  intro h2
  obtain ⟨hρ0, -⟩ := inverse_mem_Ioo hq hu
  unfold laplacianOwnWeight at hc
  unfold diracModeWeight at h2
  have : Ring.inverse q = 0 := by
    linear_combination hc - h2 - Ring.inverse q * h2
  exact hρ0.ne' this

end LaplacianLevel

end QOU.Nuclear.SpectralMeasureUnit
