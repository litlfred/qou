import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace QOU

/-- Crossing energy `E_×(q) = (q − q⁻¹)/2`, local form for this
statement; to be unified with the climax-volume-mass declaration when
the proof is discharged. -/
noncomputable def crossingEnergyGap (q : ℝ) : ℝ := (q - q⁻¹) / 2

/-- **Physically normalised gap vanishes linearly.**  With
`ℏ_q = (q−1)/q`, the crossing-energy gap bound
`Δ_q = E_×(q)·(q−1)²` satisfies the exact identity
`Δ_q / ℏ_q² = q(q−1)(q+1)/2`: the archimedean normalisation buys
back two of the three vanishing orders at `q = 1`, no more. -/
theorem physical_units_gap_linear (q : ℝ) (h0 : q ≠ 0) (h1 : q ≠ 1) :
    (crossingEnergyGap q * (q - 1) ^ 2) / ((q - 1) / q) ^ 2
      = q * (q - 1) * (q + 1) / 2 := by
  -- Ref: [leitner2026] models-of-qous/physical-units-gap-linear.md
  -- Direct field computation: ((q−q⁻¹)/2·(q−1)²)·q²/(q−1)² = q(q²−1)/2.
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr h1
  unfold crossingEnergyGap
  field_simp
  ring

/-- At the symmetric point the categorical bound vanishes identically. -/
theorem gap_bound_vanishes_at_one :
    crossingEnergyGap 1 * ((1 : ℝ) - 1) ^ 2 = 0 := by
  -- Ref: [leitner2026] models-of-qous/physical-units-gap-linear.md
  -- The `(q−1)²` factor vanishes at q = 1.
  norm_num

open Filter Topology in
/-- **Every item of the statement.** For `q ≠ 0, 1` the identity holds. The normalised gap divided by
`q - 1` tends to `1`, so it vanishes linearly; the bound `Δ_q` divided by `(q - 1)³` tends to `1`, so
it vanishes cubically. Both sides vanish at `q = 1`. -/
theorem physical_units_gap_every_item :
    (∀ q : ℝ, q ≠ 0 → q ≠ 1 → (crossingEnergyGap q * (q - 1) ^ 2) / ((q - 1) / q) ^ 2
      = q * (q - 1) * (q + 1) / 2) ∧
    Tendsto (fun q : ℝ => (crossingEnergyGap q * (q - 1) ^ 2) / ((q - 1) / q) ^ 2 / (q - 1))
      (𝓝[≠] 1) (𝓝 1) ∧
    Tendsto (fun q : ℝ => crossingEnergyGap q * (q - 1) ^ 2 / (q - 1) ^ 3) (𝓝[≠] 1) (𝓝 1) ∧
    (1 : ℝ) * (1 - 1) * (1 + 1) / 2 = 0 ∧ crossingEnergyGap 1 * ((1 : ℝ) - 1) ^ 2 = 0 := by
  have h0 : ∀ᶠ q : ℝ in 𝓝[≠] 1, q ≠ 0 ∧ q ≠ 1 :=
    ((eventually_ne_nhds one_ne_zero).filter_mono nhdsWithin_le_nhds).and self_mem_nhdsWithin
  refine ⟨physical_units_gap_linear, ?_, ?_, by norm_num, gap_bound_vanishes_at_one⟩
  · have h : Tendsto (fun q : ℝ => q * (q + 1) / 2) (𝓝[≠] 1) (𝓝 1) := by
      have c : Continuous fun q : ℝ => q * (q + 1) / 2 := by fun_prop
      have := c.tendsto 1
      norm_num at this
      exact this.mono_left nhdsWithin_le_nhds
    refine h.congr' (h0.mono fun q hq => ?_)
    have h1 := sub_ne_zero.mpr hq.2
    dsimp only
    rw [physical_units_gap_linear q hq.1 hq.2, eq_div_iff h1]
    ring
  · have h : Tendsto (fun q : ℝ => (q + 1) / 2 * q⁻¹) (𝓝[≠] 1) (𝓝 1) := by
      have c : ContinuousAt (fun q : ℝ => (q + 1) / 2 * q⁻¹) 1 :=
        (by fun_prop : Continuous fun q : ℝ => (q + 1) / 2).continuousAt.mul
          (continuousAt_inv₀ one_ne_zero)
      have := c.tendsto
      norm_num at this
      exact this.mono_left nhdsWithin_le_nhds
    refine h.congr' (h0.mono fun q hq => ?_)
    have h1 := sub_ne_zero.mpr hq.2
    have h2 := mul_inv_cancel₀ hq.1
    dsimp only
    rw [eq_div_iff (pow_ne_zero 3 h1), crossingEnergyGap]
    linear_combination ((q - 1) ^ 2 / 2) * q * h2

end QOU
