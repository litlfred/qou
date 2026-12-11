/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import QOU.BraidsAndKnots.KnotRegistry
import QOU.MassTheory.MassDerivation

set_option autoImplicit false

/-!
# QOU.Calculations — Skein-Deformed Residue Proofs and Rational-Square Substrate Bounds

Formalizes the chain from the Knot Registry's Alexander–Briggs-indexed volume for `4₁`
through to the rational interval bounds on the substrate parameter `q ≈ 1.1097`, without
`Real.sqrt` (`bean qou-dk7p`; the explicit `Real.sqrt` witness lives in
`QOU.Transcendental.Observations.CODATAChainReal`).

## Data Sources

- Vol(4₁): SnapPy census, Bloch–Wigner dilogarithm, `2·Cl₂(π/3) = 6·Λ(π/3)` (OEIS A091518)
  Ref: [turaev2010] https://doi.org/10.1515/9783110221831
- m_μ/m_e: NIST CODATA 2022 recommended value `206.7682827(46)`
  Ref: [codata2022] https://physics.nist.gov/cgi-bin/cuu/Value?mmusme
- q derivation: Manuscript §4, Conjecture 4.25
-/

open QOU.KnotRegistry QOU.MassDerivation

namespace QOU.Calculations

/-! ## Section 1: Registry-to-MassDerivation Bridge -/

/-- The figure-eight knot's registry volume equals `MassDerivation.vol_figure_eight`. -/
theorem registry_volume_eq_mass_derivation :
    figureEightEntry.volume.value = MassDerivation.vol_figure_eight :=
  rfl

/-- The registry entry for the Higgs field is the figure-eight knot. -/
-- Ref: [leitner2026] Chapter 4, KnotRegistry definition
theorem higgs_is_figure_eight :
    (lookupByIdentity .higgsField) = some figureEightEntry :=
  rfl

/-- The registry entry for the electron is the trefoil. -/
-- Ref: [leitner2026] Chapter 4, KnotRegistry definition
theorem electron_is_trefoil :
    (lookupByIdentity .electron) = some trefoilEntry :=
  rfl

/-- The registry entry for the neutrino is the unknot. -/
-- Ref: [leitner2026] Chapter 4, KnotRegistry definition
theorem neutrino_is_unknot :
    (lookupByIdentity .neutrino) = some unknotEntry :=
  rfl

/-! ## Section 2: Skein-Deformed Mass Residue -/

/-- The skein-deformed mass residue formula connecting `MassDerivation` and `KnotRegistry`. -/
-- Ref: [leitner2026] Conjecture 4.25
theorem skein_mass_residue (q : ℝ) (_hq : q > 1) :
    let h_q := quantum_planck q
    h_q ≠ 0 →
    experimental_mu_e_ratio = vol_figure_eight / h_q ^ 2 →
    experimental_mu_e_ratio = figureEightEntry.volume.value / h_q ^ 2 := by
  intro _ _ h_eq
  rw [registry_volume_eq_mass_derivation]
  exact h_eq

/-! ## Section 3: Rational-Square Substrate Parameter Derivation (Zero `Real.sqrt`) -/

/-- The squared quantum Planck constant `ℏ_q² = Vol(4₁) / (m_μ/m_e) ≈ 0.009817`. -/
noncomputable def h_q_squared : ℝ :=
  vol_figure_eight / experimental_mu_e_ratio

/-- `h_q² > 0` since both `Vol(4₁)` and `m_μ/m_e` are positive. -/
-- Ref: [codata2022] https://physics.nist.gov/cgi-bin/cuu/Value?mmusme
theorem h_q_squared_pos : h_q_squared > 0 := by
  unfold h_q_squared
  apply div_pos
  · unfold vol_figure_eight; positivity
  · unfold experimental_mu_e_ratio; positivity

/-- Rational square sandwich `(99/1000)² < h_q_squared < (996/10000)²`. -/
theorem h_q_squared_sandwich :
    ((99 : ℝ) / 1000) ^ 2 < h_q_squared ∧ h_q_squared < ((996 : ℝ) / 10000) ^ 2 := by
  unfold h_q_squared vol_figure_eight experimental_mu_e_ratio
  constructor <;> norm_num

/-- Any non-negative root `hq` of `hq ^ 2 = h_q_squared` lies strictly in `(0, 1)`. -/
-- Ref: [leitner2026] ħ_q = 1 − 1/q
theorem h_q_root_in_unit_interval {hq : ℝ} (hq_nn : 0 ≤ hq) (hsq : hq ^ 2 = h_q_squared) :
    0 < hq ∧ hq < 1 := by
  have hpos2 := h_q_squared_pos
  have ⟨_, hub2⟩ := h_q_squared_sandwich
  constructor
  · by_contra hle
    have h0 : hq = 0 := le_antisymm (not_lt.mp hle) hq_nn
    rw [h0] at hsq
    linarith
  · nlinarith

/-- **Square-root-free substrate error bound:** for any non-negative `hq : ℝ` satisfying
`hq ^ 2 = h_q_squared`, the substrate parameter `q = 1 / (1 - hq)` satisfies
`|q - 1.1097| < 0.001` and `1 < q`. -/
-- Ref: [codata2022] https://physics.nist.gov/cgi-bin/cuu/Value?mmusme
-- Ref: [turaev2010] https://doi.org/10.1515/9783110221831
theorem substrate_error_bound_of_sq {hq : ℝ} (hq_nn : 0 ≤ hq) (hsq : hq ^ 2 = h_q_squared) :
    |1 / (1 - hq) - substrate_q| < 0.001 ∧ 1 / (1 - hq) > 1 := by
  have ⟨hq_pos, hq_lt1⟩ := h_q_root_in_unit_interval hq_nn hsq
  have ⟨hlb2, hub2⟩ := h_q_squared_sandwich
  have hv_lb : (99 : ℝ) / 1000 < hq := by nlinarith
  have hv_ub : hq < (996 : ℝ) / 10000 := by nlinarith
  have h_denom_pos : (0 : ℝ) < 1 - hq := by linarith
  have h_ne : (1 : ℝ) - hq ≠ 0 := ne_of_gt h_denom_pos
  have h_lb : (11087 : ℝ) / 10000 < 1 / (1 - hq) := by
    rw [lt_div_iff₀ h_denom_pos]
    nlinarith
  have h_ub : 1 / (1 - hq) < (11107 : ℝ) / 10000 := by
    rw [div_lt_iff₀ h_denom_pos]
    nlinarith
  have h_gt1 : 1 < 1 / (1 - hq) := by
    rw [lt_div_iff₀ h_denom_pos]
    linarith
  refine ⟨?_, h_gt1⟩
  unfold substrate_q
  rw [abs_lt]
  constructor <;> linarith

/-- **Full algebraic derivation chain (zero `Real.sqrt`):** any `q > 1` satisfying the
skein mass equation `experimental_mu_e_ratio = figureEightEntry.volume.value / (quantum_planck q)^2`
is pinned within `0.001` of `substrate_q = 1.1097`. -/
-- Ref: [leitner2026] Conjecture 4.25
theorem full_derivation_chain_of_mass_eq (q : ℝ) (hq : q > 1)
    (heq : experimental_mu_e_ratio = figureEightEntry.volume.value / (quantum_planck q) ^ 2) :
    |q - substrate_q| < 0.001 := by
  set h_q := quantum_planck q
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  have h_inv_lt : 1 / q < 1 := by
    rw [div_lt_one hq_pos]; exact hq
  have hh_nn : 0 ≤ h_q := by
    change 0 ≤ 1 - 1 / q; linarith
  have hh_pos : 0 < h_q := by
    change 0 < 1 - 1 / q; linarith
  have hh_sq_ne : h_q ^ 2 ≠ 0 := pow_ne_zero 2 (ne_of_gt hh_pos)
  have hratio_ne : experimental_mu_e_ratio ≠ 0 := by
    unfold experimental_mu_e_ratio; norm_num
  have hsq : h_q ^ 2 = h_q_squared := by
    unfold h_q_squared
    rw [← registry_volume_eq_mass_derivation]
    rw [eq_div_iff hratio_ne, mul_comm, heq, div_mul_cancel₀ _ hh_sq_ne]
  have hrec : 1 / (1 - h_q) = q := by
    change 1 / (1 - (1 - 1 / q)) = q
    field_simp [hq_ne]
    ring
  have ⟨hb, _⟩ := substrate_error_bound_of_sq hh_nn hsq
  rwa [hrec] at hb

end QOU.Calculations
