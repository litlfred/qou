/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import QOU.Nuclear.ProductionBindingHypotheses
import QOU.Nuclear.NuclearBindingConjectures
import CompactQuantumMetrics.HaarMomentKernel

/-!
# QOU.Nuclear.LinearSpectralMeasureReduction — the spectral measure is one scalar premise

Attack on `conj:linear-spectral-measure` (class `LinearSpectralMeasure`, preregistration
`computations/probes/port_cap_spectral_measure/PREREGISTRATION.md`, tests T6, T7).

## T6: reduction to the strand-step weight

The corpus already proves the product shape: `spectral_current_rerouting_binding` (item 1) gives
`I²(R_sep − R_joined) = ℳ_spec · I₀²(R_sep − R_joined)`. With `I₀² = m_e`, `R_sep − R_joined = b₁`
and the Hilbert-series measure `ℳ_spec = q·ℳ₁(x)` (`ℳ₁(x) = Σ (n+1)² xⁿ`, one `x` per generator
of `𝒪(SL₂)`), the pair weight is `m_e·(q·ℳ₁(x))·b₁` (`pairWeight_of_rayleigh`). Since `ℳ₁` is
strictly increasing on `[0, 1)` (`spectralMultiplierM1_strictMono`), it is injective there
(`spectralMultiplierM1_injOn`), so

  `LinearSpectralMeasure ↔ x = q⁻¹`   (`linearSpectralMeasure_iff_step_weight`).

The whole conjecture is the one premise "one strand step weighs `q⁻¹`"; no other argument in
`[0, 1)` gives the same pair weight. The corpus Dirac operator `𝒟 = q⁻¹∇_H + ∇_V` fixes both
candidate weights: one first-order step weighs `q⁻¹` (class holds,
`linearSpectralMeasure_of_dirac_step`), one Laplacian (`𝒟²`) step weighs `q⁻²` (class fails,
`not_linearSpectralMeasure_of_laplacian_step`). What remains is which operator one strand
applies.

## T7: the Haar state does not supply a per-generator weight

The Haar moments of `𝒪_q(SU₂)` on the Cartan block, `h((βγ)^k) = (−q)^k / [k+1]_{q²}`
(`haarMoment`, Woronowicz 1987), are not geometric in `k` for any unit `q`
(`haarMoment_not_geometric`: `h(ζ)² ≠ h(1)·h(ζ²)`). So no Boltzmann weight per generator
reproduces the Haar state, and the premise of T6 is not derived from it (outcome C of the
preregistration). The ratio `h(ζ^{k+1})/h(ζ^k) = −q·[k+1]_{q²}/[k+2]_{q²}` tends to a constant
only as `k → ∞`; that limit is recorded in the audit, not used here.

No measured value enters any proof.
-/

set_option autoImplicit false

namespace QOU.Nuclear.LinearSpectralMeasureReduction

open QOU.MassTheory.MTower.SpectralLoopCurrent QOU.Nuclear.ProductionBindingHypotheses

section Reduction

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `ℳ₁` is injective on `[0, 1)`. -/
theorem spectralMultiplierM1_injOn {x y : K} (hx0 : 0 ≤ x) (hx1 : x < 1) (hy0 : 0 ≤ y)
    (hy1 : y < 1) (h : spectralMultiplierM1 x = spectralMultiplierM1 y) : x = y := by
  have ux : IsUnit (1 - x) := isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (ne_of_gt hx1))
  have uy : IsUnit (1 - y) := isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (ne_of_gt hy1))
  rcases lt_trichotomy x y with hxy | hxy | hxy
  · exact absurd h (spectralMultiplierM1_strictMono hx0 hxy hy1 ux uy).ne
  · exact hxy
  · exact absurd h.symm (spectralMultiplierM1_strictMono hy0 hxy hx1 uy ux).ne

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The corpus's Rayleigh product shape gives the pair weight `m_e·ℳ_spec·b₁`. -/
theorem pairWeight_of_rayleigh {I0 me Rsep Rjoin b1 M : K} (hI : I0 ^ 2 = me)
    (hR : Rsep - Rjoin = b1) :
    spectralScaledBinding I0 M Rsep Rjoin = me * M * b1 := by
  unfold spectralScaledBinding
  rw [hI, hR]

/-- **T6.** If the pair weight is `m_e·(q·ℳ₁(x))·b₁` with `0 ≤ x < 1`, `q > 1`, `m_e ≠ 0` and
`b₁ ≠ 0`, the linear spectral measure holds exactly when `x = q⁻¹`. -/
theorem linearSpectralMeasure_iff_step_weight {q me b1 x pairWeight : K} (hq : 1 < q)
    (hx0 : 0 ≤ x) (hx1 : x < 1) (hme : me ≠ 0) (hb1 : b1 ≠ 0)
    (hpw : pairWeight = me * (q * spectralMultiplierM1 x) * b1) :
    LinearSpectralMeasure K q me b1 pairWeight ↔ x = q⁻¹ := by
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  constructor
  · intro h
    have e := h.pair_eq
    rw [hpw] at e
    have e1 := mul_right_cancel₀ hb1 e
    have e2 := mul_left_cancel₀ hme e1
    have e3 := mul_left_cancel₀ hq0 e2
    exact spectralMultiplierM1_injOn hx0 hx1 (inv_nonneg.mpr (le_of_lt (lt_trans zero_lt_one hq)))
      (inv_lt_one_of_one_lt₀ hq) e3
  · intro hx
    exact ⟨by rw [hpw, hx]⟩

/-- **T6, Rayleigh form.** Under the corpus product shape (`I₀² = m_e`, `R_sep − R_joined = b₁`),
the class for the spectrally scaled binding with measure `q·ℳ₁(x)` holds exactly when
`x = q⁻¹`. -/
theorem linearSpectralMeasure_rayleigh_iff {q me b1 x I0 Rsep Rjoin : K} (hq : 1 < q)
    (hx0 : 0 ≤ x) (hx1 : x < 1) (hme : me ≠ 0) (hb1 : b1 ≠ 0) (hI : I0 ^ 2 = me)
    (hR : Rsep - Rjoin = b1) :
    LinearSpectralMeasure K q me b1
        (spectralScaledBinding I0 (q * spectralMultiplierM1 x) Rsep Rjoin) ↔ x = q⁻¹ :=
  linearSpectralMeasure_iff_step_weight hq hx0 hx1 hme hb1 (pairWeight_of_rayleigh hI hR)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Dirac reading: one first-order step per strand derives the class.** The corpus Dirac operator
weighs each horizontal step by `q⁻¹` (`QOU.Core.DiracHorizontalVerticalWeights.dirac_split`). If
one strand is one such step, `x = q⁻¹` and the class holds. -/
theorem linearSpectralMeasure_of_dirac_step {q me b1 pairWeight : K}
    (hpw : pairWeight = me * (q * spectralMultiplierM1 q⁻¹) * b1) :
    LinearSpectralMeasure K q me b1 pairWeight :=
  ⟨hpw⟩

/-- **Laplacian reading: one second-order step per strand refutes the class.** In `𝒟²` the
horizontal weight squares to `q⁻²` (`squared_weights`). If one strand is one Laplacian step,
`x = q⁻²` and the class fails for every `q > 1`. -/
theorem not_linearSpectralMeasure_of_laplacian_step {q me b1 pairWeight : K} (hq : 1 < q)
    (hme : me ≠ 0) (hb1 : b1 ≠ 0)
    (hpw : pairWeight = me * (q * spectralMultiplierM1 (q⁻¹ ^ 2)) * b1) :
    ¬ LinearSpectralMeasure K q me b1 pairWeight := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hs0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hs1 : q⁻¹ ^ 2 < 1 := by nlinarith
  rw [linearSpectralMeasure_iff_step_weight hq hs0 hs1 hme hb1 hpw]
  intro h
  have : q⁻¹ * (q⁻¹ - 1) = 0 := by linear_combination h
  rcases mul_eq_zero.mp this with h0 | h1
  · exact absurd h0 (ne_of_gt hi0)
  · exact absurd (sub_eq_zero.mp h1) (ne_of_lt hi1)

end Reduction

section Haar

open QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [Field K] (q : Kˣ)

/-- **T7.** The Haar moments `h((βγ)^k) = (−q)^k/[k+1]_{q²}` are not a geometric sequence:
`h(ζ)² ≠ h(1)·h(ζ²)` whenever `[2]_{q²}` and `[3]_{q²}` are nonzero. -/
theorem haarMoment_not_geometric (h1 : qSqNum q 1 ≠ (0 : K)) (h2 : qSqNum q 2 ≠ (0 : K)) :
    haarMoment q 1 ^ 2 ≠ haarMoment q 0 * haarMoment q 2 := by
  have hq : (q : K) ≠ 0 := q.ne_zero
  have e1 : qSqNum q 1 = (1 + (q : K) ^ 2 : K) := by
    simp [qSqNum, Finset.sum_range_succ]
  have e2 : qSqNum q 2 = (1 + (q : K) ^ 2 + (q : K) ^ 4 : K) := by
    simp [qSqNum, Finset.sum_range_succ]
  have e0 : qSqNum q 0 = (1 : K) := by simp [qSqNum]
  simp only [haarMoment, Ring.inverse_eq_inv', e0, e1, e2, pow_zero, inv_one, one_mul]
  rw [e1] at h1; rw [e2] at h2
  intro h
  field_simp at h
  have : (q : K) ^ 2 = 0 := by linear_combination -h
  exact hq (pow_eq_zero_iff two_ne_zero |>.mp this)

end Haar

section DiracObservationLaw

/-! ### The per-step weight from the Dirac observation law

`𝒟 = q⁻¹X + ħ_q Y` (`def:categorical-dirac-operator`; `X` raises degree, `Y = ι_ξ∇` observes).
Reading a word until its first observation, `XᵏY` carries weight `ħ_q·ρᵏ`, `ρ = q⁻¹`, and these
weights sum to `1` (`FilteredLocality.observation_mass`). Take spectral mode `k` to be the word
`XᵏY` (degree `k` at the first observation; the ground mode `k = 0` drops out of `(λ_k − λ_0)²`).
Then:

* the mode weights are geometric with ratio exactly `ρ = q⁻¹` (`diracModeWeight_succ`): the linear
  argument is **derived**, and the Laplacian argument `q⁻²` (which the `𝒟²` slot depth carries)
  is not the spectral one;
* the spectral sum is `ħ_q·ρ·ℳ₁(ρ)` (`dirac_spectral_trunc` for every finite `N`);
* that is **not** the production `q·ℳ₁(q⁻¹)`: `ħ_q·(q·ℳ₁) = q²·(ħ_q ρ ℳ₁)`
  (`production_eq_dirac_mul`), so with `I₀² = m_e` the class fails for every `q > 1`
  (`not_linearSpectralMeasure_of_dirac_law`). It holds only if the unit is `I₀² = m_e·q²/ħ_q`.
-/

variable {K : Type*} [Field K]

/-- Weight of spectral mode `k` under the Dirac observation law: the word `XᵏY`, `ħ·ρᵏ`. -/
def diracModeWeight (ρ : K) (k : ℕ) : K := (1 - ρ) * ρ ^ k

/-- The mode weights are geometric with ratio `ρ`. -/
theorem diracModeWeight_succ (ρ : K) (k : ℕ) :
    diracModeWeight ρ (k + 1) = ρ * diracModeWeight ρ k := by
  unfold diracModeWeight; ring

/-- Closed form of the Dirac-weighted spectral sum: `ħ·ρ·ℳ₁(ρ)`. -/
noncomputable def diracSpectralMeasure (ρ : K) : K := (1 - ρ) * ρ * spectralMultiplierM1 ρ

/-- **Finite sums.** `(1 − ρ)³ Σ_{k=1}^N k²·ħρᵏ = ħρ((1 + ρ) − ρᴺ(...))`: the Dirac-weighted
sum is `ħρ` times the Casimir series, whose closed form is `ℳ₁(ρ)`. -/
theorem dirac_spectral_trunc (ρ : K) (N : ℕ) :
    (1 - ρ) ^ 3 * ∑ k ∈ Finset.Icc 1 N, (k : K) ^ 2 * diracModeWeight ρ k =
      (1 - ρ) * ρ * ((1 + ρ) - ρ ^ N * (((N : K) + 1) ^ 2 - (2 * (N : K) ^ 2 + 2 * (N : K) - 1) * ρ +
        (N : K) ^ 2 * ρ ^ 2)) := by
  rw [← cubic_casimir_generating_series ρ N]
  unfold casimirGeneratingTrunc diracModeWeight
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by have := (Finset.mem_Icc.1 hk).1; omega⟩
  simp only [Nat.add_sub_cancel, pow_succ]
  ring

/-- **Production versus the Dirac law.** `ħ_q·(q·ℳ₁(q⁻¹)) = q²·(ħ_q q⁻¹ ℳ₁(q⁻¹))`. -/
theorem production_eq_dirac_mul {q : K} (hq : q ≠ 0) :
    (1 - q⁻¹) * (q * spectralMultiplierM1 q⁻¹) = q ^ 2 * diracSpectralMeasure q⁻¹ := by
  unfold diracSpectralMeasure
  field_simp

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **No-go for the stated prefactor.** With the Dirac observation law and the unit `I₀² = m_e`,
the pair weight `m_e·(ħ_q q⁻¹ ℳ₁(q⁻¹))·b₁` does not satisfy `LinearSpectralMeasure` for any
`q > 1` (`m_e, b₁ ≠ 0`). -/
theorem not_linearSpectralMeasure_of_dirac_law {q me b1 : K} (hq : 1 < q) (hme : me ≠ 0)
    (hb1 : b1 ≠ 0) :
    ¬ LinearSpectralMeasure K q me b1 (me * diracSpectralMeasure q⁻¹ * b1) := by
  intro h
  have e := h.pair_eq
  have e1 := mul_left_cancel₀ hme (mul_right_cancel₀ hb1 e)
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hM : 0 < spectralMultiplierM1 q⁻¹ :=
    spectralMultiplierM1_pos hi0.le hi1
      (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (ne_of_gt hi1)))
  unfold diracSpectralMeasure at e1
  have hc : (1 - q⁻¹) * q⁻¹ = q := mul_right_cancel₀ hM.ne' e1
  have : (1 - q⁻¹) * q⁻¹ < 1 := by nlinarith
  linarith

/-- **Which unit would save the prefactor.** With the Dirac law and unit `I₀² = m_e·c`, the class
holds exactly when `c·(q − 1) = q³`, i.e. `c = q³/(q − 1) = q²/ħ_q`. -/
theorem linearSpectralMeasure_dirac_unit_iff {q me b1 c : K} (hq : 1 < q) (hme : me ≠ 0)
    (hb1 : b1 ≠ 0) :
    LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure q⁻¹ * b1) ↔
      c * (q - 1) = q ^ 3 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqn : q ≠ 0 := hq0.ne'
  have hi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hM : 0 < spectralMultiplierM1 q⁻¹ :=
    spectralMultiplierM1_pos hi0.le hi1
      (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (ne_of_gt hi1)))
  have key : me * c * diracSpectralMeasure q⁻¹ * b1 =
      me * (q * spectralMultiplierM1 q⁻¹) * b1 ↔ c * (q - 1) = q ^ 3 := by
    unfold diracSpectralMeasure
    constructor
    · intro h
      have h1 := mul_right_cancel₀ hb1 h
      have h2 : me * (c * (1 - q⁻¹) * q⁻¹ * spectralMultiplierM1 q⁻¹) =
          me * (q * spectralMultiplierM1 q⁻¹) := by rw [← h1]; ring
      have h3 : (c * (1 - q⁻¹) * q⁻¹) * spectralMultiplierM1 q⁻¹ =
          q * spectralMultiplierM1 q⁻¹ := mul_left_cancel₀ hme h2
      have hc' := mul_right_cancel₀ hM.ne' h3
      have e : c * (q - 1) = (c * (1 - q⁻¹) * q⁻¹) * q ^ 2 := by field_simp
      rw [e, hc']; ring
    · intro h
      have hc : c * (1 - q⁻¹) * q⁻¹ = q := by
        field_simp
        linear_combination h
      calc me * c * ((1 - q⁻¹) * q⁻¹ * spectralMultiplierM1 q⁻¹) * b1
          = me * ((c * (1 - q⁻¹) * q⁻¹) * spectralMultiplierM1 q⁻¹) * b1 := by ring
        _ = me * (q * spectralMultiplierM1 q⁻¹) * b1 := by rw [hc]
  exact ⟨fun h => key.mp h.pair_eq, fun h => ⟨key.mpr h⟩⟩

/-- **No corpus unit saves it.** For `q > 1`, the class fails under the Dirac law with each of
the corpus energy units: `m_e` (`c = 1`), the backup `E₀ = m_e/(q(q − 1))` (`c·q(q − 1) = 1`),
and the ruled class unit `U-1 = m_e/f`, `f = q²(q² − 1)/(q⁴ + 1)` (`c·q²(q² − 1) = q⁴ + 1`). -/
theorem dirac_law_fails_for_corpus_units {q me b1 : K} (hq : 1 < q) (hme : me ≠ 0)
    (hb1 : b1 ≠ 0) (c : K)
    (hc : c = 1 ∨ c * (q * (q - 1)) = 1 ∨ c * (q ^ 2 * (q ^ 2 - 1)) = q ^ 4 + 1) :
    ¬ LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure q⁻¹ * b1) := by
  rw [linearSpectralMeasure_dirac_unit_iff hq hme hb1]
  intro h
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : 0 < q - 1 := by linarith
  rcases hc with rfl | hc | hc
  · nlinarith [mul_pos hq0 hq1, mul_pos (mul_pos hq0 hq0) hq1]
  · -- c·q(q−1) = 1 and c(q−1) = q³ give q⁴ = 1
    have : q ^ 4 = 1 := by linear_combination hc - q * h
    nlinarith [pow_lt_pow_left₀ hq zero_le_one (by norm_num : (4 : ℕ) ≠ 0)]
  · -- c q²(q²−1) = q⁴+1 and c(q−1) = q³ give q⁵(q+1) = q⁴+1
    have : q ^ 5 * (q + 1) = q ^ 4 + 1 := by linear_combination hc - q ^ 2 * (q + 1) * h
    have h4 : 1 < q ^ 4 := one_lt_pow₀ hq (by norm_num)
    nlinarith [mul_pos (pow_pos hq0 5) hq0]

end DiracObservationLaw

end QOU.Nuclear.LinearSpectralMeasureReduction
