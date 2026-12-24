import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.VermaWeightsHasSum

/-!
# The mass tower in the colour–fidelity chart — Archimedean Evaluation Layer (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/ColourFidelity.lean`
(`def:mass-tower-colour-fidelity` -> `QOU.MTower.ColourFidelity.towerMassS`).

Carries `slotF`, `towerMass`, `towerMassSubtracted`, `colourWeight_hasSum`,
`verma_weights_hasSum`, `slotF_nonneg`, `slotF_le_self`, `towerMass_summable`,
`towerMass_nonneg`, `towerMass_le`, `slotF_summable`, `slotF_mono`, `towerMassD`,
`towerMassD_vacuum`, `towerMassD_bounds`, `towerMassS`, `towerMassS_eq_neg_D`,
`towerMassS_vacuum`, `towerMassS_bounds`. No `sorry`, no axiom.

The earlier steps of this file are a chain of modules under `ColourFidelityReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 `slotF_nonneg`. The remaining 11 statement(s) of this file are one per module in the `ColourFidelityReal/` chain; import `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds` for all of them.

-/

set_option autoImplicit false
namespace QOU.MTower.ColourFidelity

/-- The slot functional `f(x) = h Σ_m ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`. -/
noncomputable def slotF (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹)

/-- **`def:mass-tower-colour-fidelity`** (unsubtracted): `M = Σ_k w_k f(x_k)`. -/
noncomputable def towerMass (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  ∑' k : ℕ, colourWeight q q⁻¹ k * slotF q (x k)

/-- The vacuum-subtracted variant `M − f(1) Σ_k w_k = Σ_k w_k (f(x_k) − f(1))`. -/
noncomputable def towerMassSubtracted (q : ℝ) (x : ℕ → ℝ) : ℝ :=
  towerMass q x - slotF q 1 * (q + q⁻¹) ^ 2

theorem slotF_nonneg {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ slotF q x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 ≤ q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  unfold slotF
  refine mul_nonneg hh (tsum_nonneg fun m => Real.log_nonneg ?_)
  have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := by positivity
  linarith


end QOU.MTower.ColourFidelity
