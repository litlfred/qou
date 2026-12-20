/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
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

Everything is over a commutative (ordered) ring; `q⁻¹` is `Ring.inverse q` and every
unit is a hypothesis. No measured value enters any proof.
-/

set_option autoImplicit false

namespace QOU.Nuclear.LinearSpectralMeasureReduction

open QOU.MassTheory.MTower.SpectralLoopCurrent QOU.Nuclear.ProductionBindingHypotheses

section Reduction

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- For a unit `q > 1`, `ρ = q⁻¹` satisfies `0 < ρ < 1`. -/
theorem inverse_mem_Ioo {q : K} (hq : 1 < q) (hu : IsUnit q) :
    0 < Ring.inverse q ∧ Ring.inverse q < 1 := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have h0 : 0 < Ring.inverse q := by
    by_contra h; push_neg at h; nlinarith
  exact ⟨h0, by nlinarith⟩

/-- `ℳ₁` is injective on `[0, 1)` (where `1 − x` is a unit). -/
theorem spectralMultiplierM1_injOn {x y : K} (hx0 : 0 ≤ x) (hx1 : x < 1) (hy0 : 0 ≤ y)
    (hy1 : y < 1) (ux : IsUnit (1 - x)) (uy : IsUnit (1 - y))
    (h : spectralMultiplierM1 x = spectralMultiplierM1 y) : x = y := by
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

/-- **T6.** If the pair weight is `m_e·(q·ℳ₁(x))·b₁` with `0 ≤ x < 1`, `q > 1` and `q`, `1 − x`,
`1 − q⁻¹`, `m_e`, `b₁` units, the linear spectral measure holds exactly when `x = q⁻¹`. -/
theorem linearSpectralMeasure_iff_step_weight {q me b1 x pairWeight : K} (hq : 1 < q)
    (hu : IsUnit q) (hx0 : 0 ≤ x) (hx1 : x < 1) (ux : IsUnit (1 - x))
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hpw : pairWeight = me * (q * spectralMultiplierM1 x) * b1) :
    LinearSpectralMeasure K q me b1 pairWeight ↔ x = Ring.inverse q := by
  obtain ⟨hρ0, hρ1⟩ := inverse_mem_Ioo hq hu
  constructor
  · intro h
    have e := h.pair_eq
    rw [hpw] at e
    have e3 : spectralMultiplierM1 x = spectralMultiplierM1 (Ring.inverse q) :=
      (hu.mul_right_inj).mp ((hme.mul_right_inj).mp ((hb1.mul_left_inj).mp e))
    exact spectralMultiplierM1_injOn hx0 hx1 hρ0.le hρ1 ux uρ e3
  · intro hx
    exact ⟨by rw [hpw, hx]⟩

/-- **T6, Rayleigh form.** Under the corpus product shape (`I₀² = m_e`, `R_sep − R_joined = b₁`),
the class for the spectrally scaled binding with measure `q·ℳ₁(x)` holds exactly when
`x = q⁻¹`. -/
theorem linearSpectralMeasure_rayleigh_iff {q me b1 x I0 Rsep Rjoin : K} (hq : 1 < q)
    (hu : IsUnit q) (hx0 : 0 ≤ x) (hx1 : x < 1) (ux : IsUnit (1 - x))
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hI : I0 ^ 2 = me) (hR : Rsep - Rjoin = b1) :
    LinearSpectralMeasure K q me b1
        (spectralScaledBinding I0 (q * spectralMultiplierM1 x) Rsep Rjoin) ↔
      x = Ring.inverse q :=
  linearSpectralMeasure_iff_step_weight hq hu hx0 hx1 ux uρ hme hb1 (pairWeight_of_rayleigh hI hR)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Dirac reading: one first-order step per strand gives the argument.** The corpus Dirac
operator weighs each horizontal step by `q⁻¹` (`QOU.Core.DiracHorizontalVerticalWeights.dirac_split`).
With the stated prefactor, `x = q⁻¹` gives the class. -/
theorem linearSpectralMeasure_of_dirac_step {q me b1 pairWeight : K}
    (hpw : pairWeight = me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1) :
    LinearSpectralMeasure K q me b1 pairWeight :=
  ⟨hpw⟩

/-- **Laplacian reading: one second-order step per strand refutes the class.** In `𝒟²` the
horizontal weight squares to `q⁻²` (`squared_weights`); with `x = q⁻²` the class fails for every
`q > 1`. -/
theorem not_linearSpectralMeasure_of_laplacian_step {q me b1 pairWeight : K} (hq : 1 < q)
    (hu : IsUnit q) (ux : IsUnit (1 - Ring.inverse q ^ 2)) (uρ : IsUnit (1 - Ring.inverse q))
    (hme : IsUnit me) (hb1 : IsUnit b1)
    (hpw : pairWeight = me * (q * spectralMultiplierM1 (Ring.inverse q ^ 2)) * b1) :
    ¬ LinearSpectralMeasure K q me b1 pairWeight := by
  obtain ⟨hρ0, hρ1⟩ := inverse_mem_Ioo hq hu
  have hs0 : 0 ≤ Ring.inverse q ^ 2 := by positivity
  have hs1 : Ring.inverse q ^ 2 < 1 := by nlinarith
  rw [linearSpectralMeasure_iff_step_weight hq hu hs0 hs1 ux uρ hme hb1 hpw]
  intro h
  have : Ring.inverse q ^ 2 < Ring.inverse q := by nlinarith
  exact this.ne h

end Reduction

section Haar

open QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [CommRing K] [IsDomain K] (q : Kˣ)

/-- **T7.** The Haar moments `h((βγ)^k) = (−q)^k/[k+1]_{q²}` are not a geometric sequence:
`h(ζ)² ≠ h(1)·h(ζ²)` whenever `[2]_{q²}` and `[3]_{q²}` are units. -/
theorem haarMoment_not_geometric (h1 : IsUnit (qSqNum q 1 : K)) (h2 : IsUnit (qSqNum q 2 : K)) :
    haarMoment q 1 ^ 2 ≠ haarMoment q 0 * haarMoment q 2 := by
  have e1 : qSqNum q 1 = (1 + (q : K) ^ 2 : K) := by
    simp [qSqNum, Finset.sum_range_succ]
  have e2 : qSqNum q 2 = (1 + (q : K) ^ 2 + (q : K) ^ 4 : K) := by
    simp [qSqNum, Finset.sum_range_succ]
  have e0 : qSqNum q 0 = (1 : K) := by simp [qSqNum]
  have i1 := Ring.mul_inverse_cancel _ h1
  have i2 := Ring.mul_inverse_cancel _ h2
  rw [e1] at h1 i1; rw [e2] at h2 i2
  simp only [haarMoment, e0, e1, e2, Ring.inverse_one, pow_zero, one_mul, mul_one]
  intro h
  set a := Ring.inverse (1 + (q : K) ^ 2)
  set b := Ring.inverse (1 + (q : K) ^ 2 + (q : K) ^ 4)
  have : (q : K) ^ 4 = 0 := by
    linear_combination -((1 + (q : K) ^ 2) ^ 2 * (1 + (q : K) ^ 2 + (q : K) ^ 4)) * h +
      (q : K) ^ 2 * (1 + (q : K) ^ 2 + (q : K) ^ 4) * ((1 + (q : K) ^ 2) * a + 1) * i1 -
      (q : K) ^ 2 * (1 + (q : K) ^ 2) ^ 2 * i2
  exact (q.isUnit.pow 4).ne_zero this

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
  (`not_linearSpectralMeasure_of_dirac_law`), and with any unit `I₀² = m_e·c` it holds iff
  `c(q − 1) = q³` (`linearSpectralMeasure_dirac_unit_iff`); no corpus unit does
  (`dirac_law_fails_for_corpus_units`).
-/

variable {K : Type*} [CommRing K]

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
theorem production_eq_dirac_mul {q : K} (hu : IsUnit q) :
    (1 - Ring.inverse q) * (q * spectralMultiplierM1 (Ring.inverse q)) =
      q ^ 2 * diracSpectralMeasure (Ring.inverse q) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  unfold diracSpectralMeasure
  linear_combination (-(1 - Ring.inverse q) * q * spectralMultiplierM1 (Ring.inverse q)) * e

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **Which unit would save the prefactor.** With the Dirac law and unit `I₀² = m_e·c`, the class
holds exactly when `c·(q − 1) = q³`, i.e. `c = q²/ħ_q`. -/
theorem linearSpectralMeasure_dirac_unit_iff {q me b1 c : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1) :
    LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ↔
      c * (q - 1) = q ^ 3 := by
  obtain ⟨hρ0, hρ1⟩ := inverse_mem_Ioo hq hu
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  have hM : 0 < spectralMultiplierM1 (Ring.inverse q) :=
    spectralMultiplierM1_pos hρ0.le hρ1 uρ
  have key : me * c * diracSpectralMeasure (Ring.inverse q) * b1 =
      me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1 ↔ c * (q - 1) = q ^ 3 := by
    unfold diracSpectralMeasure
    constructor
    · intro h
      have h1 := (hb1.mul_left_inj).mp h
      have h2 : me * ((c * (1 - Ring.inverse q) * Ring.inverse q) *
          spectralMultiplierM1 (Ring.inverse q)) =
          me * (q * spectralMultiplierM1 (Ring.inverse q)) := by rw [← h1]; ring
      have hc' := mul_right_cancel₀ hM.ne' ((hme.mul_right_inj).mp h2)
      linear_combination q ^ 2 * hc' + c * (q * Ring.inverse q + 1 - q) * e
    · intro h
      have hc : c * (1 - Ring.inverse q) * Ring.inverse q = q := by
        linear_combination Ring.inverse q ^ 2 * h + (q * (q * Ring.inverse q + 1) - c * Ring.inverse q) * e
      calc me * c * ((1 - Ring.inverse q) * Ring.inverse q * spectralMultiplierM1 (Ring.inverse q)) * b1
          = me * ((c * (1 - Ring.inverse q) * Ring.inverse q) *
              spectralMultiplierM1 (Ring.inverse q)) * b1 := by ring
        _ = me * (q * spectralMultiplierM1 (Ring.inverse q)) * b1 := by rw [hc]
  exact ⟨fun h => key.mp h.pair_eq, fun h => ⟨key.mpr h⟩⟩

/-- **No-go for the stated prefactor.** With the Dirac law and the unit `I₀² = m_e`, the class
fails for every `q > 1`. -/
theorem not_linearSpectralMeasure_of_dirac_law {q me b1 : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1) :
    ¬ LinearSpectralMeasure K q me b1 (me * 1 * diracSpectralMeasure (Ring.inverse q) * b1) := by
  rw [linearSpectralMeasure_dirac_unit_iff hq hu uρ hme hb1]
  intro h
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  nlinarith [mul_pos hq0 hq0, mul_pos (mul_pos hq0 hq0) (sub_pos.mpr hq)]

/-- **No corpus unit saves it.** For `q > 1`, the class fails under the Dirac law with each of
the corpus energy units: `m_e` (`c = 1`), the backup `E₀ = m_e/(q(q − 1))` (`c·q(q − 1) = 1`),
and the ruled class unit `U-1 = m_e/f`, `f = q²(q² − 1)/(q⁴ + 1)` (`c·q²(q² − 1) = q⁴ + 1`). -/
theorem dirac_law_fails_for_corpus_units {q me b1 : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1) (c : K)
    (hc : c = 1 ∨ c * (q * (q - 1)) = 1 ∨ c * (q ^ 2 * (q ^ 2 - 1)) = q ^ 4 + 1) :
    ¬ LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) := by
  rw [linearSpectralMeasure_dirac_unit_iff hq hu uρ hme hb1]
  intro h
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : 0 < q - 1 := by linarith
  rcases hc with rfl | hc | hc
  · nlinarith [mul_pos hq0 hq1, mul_pos (mul_pos hq0 hq0) hq1]
  · have : q ^ 4 = 1 := by linear_combination hc - q * h
    nlinarith [pow_lt_pow_left₀ hq zero_le_one (by norm_num : (4 : ℕ) ≠ 0)]
  · have : q ^ 5 * (q + 1) = q ^ 4 + 1 := by linear_combination hc - q ^ 2 * (q + 1) * h
    have h4 : 1 < q ^ 4 := one_lt_pow₀ hq (by norm_num)
    nlinarith [mul_pos (pow_pos hq0 5) hq0]

end DiracObservationLaw

section PairCurrentUnit

/-! ### Where the unit enters: the ladder and the backup unit

`prop:spectral-loop-current-scale-bridge` (item 2) writes the activated spectral sum on a linear
ladder `λ_k = λ_0 + kΔ` at uniform pole offset `Γ₀` as `(Δ²/Γ₀)·S₂`. With the Dirac mode weights
`ħρᵏ` in place of `x^{k−1}` the same computation gives `(Δ²/Γ₀)·ħρ·S₂(ρ)`
(`dirac_activated_resolvent`), so the pair weight carries the scalar `I₀²·Δ²/Γ₀` and nothing else
is free. Under the Dirac law the class is then one equation in that scalar:

* in the backup unit `E₀` (stated without division, `E₀·q(q − 1) = m_e`), the class holds iff
  `I₀²·Δ²/Γ₀ = q⁴E₀` (`linearSpectralMeasure_dirac_iff_q4E0`);
* with `I₀² = m_e`, it holds iff `Δ²(q − 1) = q³Γ₀` (`linearSpectralMeasure_dirac_ladder_iff`), and at
  the pole offset `Γ₀ = ħ_q` iff `Δ² = q²` (`linearSpectralMeasure_dirac_ladder_hbar_iff`).

No result of the corpus fixes `Δ` or `Γ₀`; these theorems say exactly what would have to.
-/

variable {K : Type*} [CommRing K]

/-- **The bridge ladder with Dirac weights.** On `λ_k = λ_0 + kΔ` at uniform pole offset `Γ₀`,
the activated sum with the Dirac mode weights `ħρᵏ` is `(Δ²Γ₀⁻¹)·ħρ·S₂(ρ, N)`. -/
theorem dirac_activated_resolvent (ρ lam0 Δ Γ0 : K) (N : ℕ) :
    ∑ k ∈ Finset.Icc 1 N,
        diracModeWeight ρ k * ((lam0 + (k : K) * Δ) - lam0) ^ 2 * Ring.inverse Γ0 =
      (Δ ^ 2 * Ring.inverse Γ0) * ((1 - ρ) * ρ * casimirGeneratingTrunc ρ N) := by
  unfold casimirGeneratingTrunc diracModeWeight
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by have := (Finset.mem_Icc.1 hk).1; omega⟩
  simp only [Nat.add_sub_cancel, pow_succ]
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The unit the class needs is `q⁴E₀`.** Under the Dirac law with unit `I₀² = m_e·c` and the
backup unit `E₀` (`E₀·q(q − 1) = m_e`), the class holds iff `m_e·c = q⁴E₀`. -/
theorem linearSpectralMeasure_dirac_iff_q4E0 {q me b1 c E0 : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1)
    (hE : E0 * (q * (q - 1)) = me) :
    LinearSpectralMeasure K q me b1 (me * c * diracSpectralMeasure (Ring.inverse q) * b1) ↔
      me * c = q ^ 4 * E0 := by
  rw [linearSpectralMeasure_dirac_unit_iff hq hu uρ hme hb1]
  have hE0 : IsUnit E0 := isUnit_of_mul_isUnit_left (hE ▸ hme)
  constructor
  · intro h
    linear_combination (E0 * q) * h - c * hE
  · intro h
    have key : (E0 * q) * (c * (q - 1)) = (E0 * q) * q ^ 3 := by
      linear_combination h + c * hE
    exact ((hE0.mul hu).mul_right_inj).mp key

/-- **The ladder data the class needs.** Under the Dirac law with `I₀² = m_e`, the bridge pair
weight `m_e·(Δ²Γ₀⁻¹)·ħρℳ₁(ρ)·b₁` satisfies the class iff `Δ²(q − 1) = q³Γ₀`. -/
theorem linearSpectralMeasure_dirac_ladder_iff {q me b1 Δ Γ0 : K} (hq : 1 < q) (hu : IsUnit q)
    (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1) (uΓ : IsUnit Γ0) :
    LinearSpectralMeasure K q me b1
        (me * (Δ ^ 2 * Ring.inverse Γ0) * diracSpectralMeasure (Ring.inverse q) * b1) ↔
      Δ ^ 2 * (q - 1) = q ^ 3 * Γ0 := by
  rw [linearSpectralMeasure_dirac_unit_iff hq hu uρ hme hb1]
  have e : Γ0 * Ring.inverse Γ0 = 1 := Ring.mul_inverse_cancel Γ0 uΓ
  constructor
  · intro h
    linear_combination Γ0 * h - Δ ^ 2 * (q - 1) * e
  · intro h
    linear_combination Ring.inverse Γ0 * h + q ^ 3 * e

/-- **At pole offset `ħ_q`, the spacing must be `±q`.** With `I₀² = m_e` and `Γ₀ = ħ_q = 1 − q⁻¹`,
the class holds under the Dirac law iff `Δ² = q²`. -/
theorem linearSpectralMeasure_dirac_ladder_hbar_iff {q me b1 Δ : K} (hq : 1 < q)
    (hu : IsUnit q) (uρ : IsUnit (1 - Ring.inverse q)) (hme : IsUnit me) (hb1 : IsUnit b1) :
    LinearSpectralMeasure K q me b1
        (me * (Δ ^ 2 * Ring.inverse (1 - Ring.inverse q)) *
          diracSpectralMeasure (Ring.inverse q) * b1) ↔
      Δ ^ 2 = q ^ 2 := by
  rw [linearSpectralMeasure_dirac_ladder_iff hq hu uρ hme hb1 uρ]
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  have hq1 : q - 1 ≠ 0 := (sub_pos.mpr hq).ne'
  constructor
  · intro h
    have h2 : (q - 1) * (Δ ^ 2 - q ^ 2) = 0 := by linear_combination h - q ^ 2 * e
    exact sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left hq1)
  · intro h
    linear_combination (q - 1) * h + q ^ 2 * e

end PairCurrentUnit

end QOU.Nuclear.LinearSpectralMeasureReduction
