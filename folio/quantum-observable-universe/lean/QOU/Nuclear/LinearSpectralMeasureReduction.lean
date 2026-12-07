/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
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

end QOU.Nuclear.LinearSpectralMeasureReduction
