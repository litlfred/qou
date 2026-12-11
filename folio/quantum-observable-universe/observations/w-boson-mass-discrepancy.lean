import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Real.Pi.Bounds


/-!
# QOU.Observations.WBoson — Electroweak boson vertex δq

Applies the local substrate proposition (prop:local-aether-q) to
electroweak boson mass measurements, deriving a zero-free-parameter
formula for the vertex substrate perturbation δq at each collider.

The formula is:

  δq(vertex) = (q₀ - 1) · α/(2π) · 1/|χ(Σ₄)|

where:
  q₀ = 1.10998        — CODATA muon-electron mass ratio
  α                    — coupling constant at vertex (α_s or α_W)
  |χ(Σ₄)| = 6         — Euler characteristic of Bring surface (genus 4)

LaTeX label: `rem:w-boson-mass-discrepancy`

## References

- [leitner2026] Ch. 7, §Physical Observations
- [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
- CDF II: https://doi.org/10.1126/science.abk1781
- ATLAS: https://doi.org/10.1140/epjc/s10052-024-12632-6

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Observations.WBoson

/-! ## CODATA and topological constants -/

/- No decimal `q₀` here (owner card 2026-12-11, "Restate symbolic, retire windows"): the substrate parameter is an argument `q₀`
   of every definition that uses it. The former `def q₀ : ℝ := 1.10998`, `q₀_minus_one_val`,
   `q₀_sq_bounds`, `sensitivity_range` and the measured comparison `forward_backward_agreement`
   are archived in fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`; their evaluations at the substrate are prose. -/

/-- The displacement from classicality: q₀ - 1. -/
noncomputable def q₀_minus_one (q₀ : ℝ) : ℝ := q₀ - 1

theorem q₀_minus_one_pos {q₀ : ℝ} (hq : 1 < q₀) : (0 : ℝ) < q₀_minus_one q₀ := by
  unfold q₀_minus_one; linarith

/-- Euler characteristic of the Bring surface Σ₄ (genus g = 4).
    χ = 2 - 2g = 2 - 8 = -6. -/
def chi_bring : ℤ := -6

theorem chi_bring_val : chi_bring = -6 := rfl

/-- |χ(Σ₄)| = 6. -/
theorem abs_chi_bring : Int.natAbs chi_bring = 6 := by
  unfold chi_bring; rfl

/-! ## Geometric projection factor (derived, not fitted) -/

/-- The geometric projection factor κ = 1/|χ(Σ₄)| = 1/6.

    Derivation: The S₅ automorphism group of the Bring surface forces
    constant Webster curvature. Gauss-Bonnet fixes the total curvature
    budget at |χ| = 6 units. A single production vertex couples to one
    color tube, projecting onto 1/|χ| of the total. -/
noncomputable def kappa : ℝ := 1 / (Int.natAbs chi_bring : ℝ)

theorem kappa_val : kappa = 1 / 6 := by
  unfold kappa; rw [abs_chi_bring]; norm_num

theorem kappa_pos : (0 : ℝ) < kappa := by
  rw [kappa_val]; norm_num

/-! ## Coupling constants -/

/-- QCD coupling constant at the Higgs mass scale. -/
noncomputable def α_s : ℝ := 0.118

/-- Weak coupling constant: α_W = g_W²/(4π) ≈ 0.034. -/
noncomputable def α_W : ℝ := 0.034

theorem α_s_pos : (0 : ℝ) < α_s := by unfold α_s; norm_num
theorem α_W_pos : (0 : ℝ) < α_W := by unfold α_W; norm_num

/-! ## The vertex δq formula -/

/-- Forward-predicted vertex δq with no free parameters.

    δq(vertex) = (q₀ - 1) × α/(2π) × 1/|χ(Σ₄)|

    All three factors are determined:
    - (q₀ - 1), the displacement of the substrate parameter from 1
    - α/(2π) = topological charge at vertex
    - 1/|χ| = 1/6 from Gauss-Bonnet on Bring surface -/
noncomputable def delta_q (q₀ alpha : ℝ) : ℝ :=
  q₀_minus_one q₀ * (alpha / (2 * Real.pi)) * kappa

/-- δq is positive for positive coupling. -/
theorem delta_q_pos {q₀ alpha : ℝ} (hq : 1 < q₀) (hα : 0 < alpha) :
    0 < delta_q q₀ alpha := by
  unfold delta_q
  apply mul_pos
  · apply mul_pos
    · exact q₀_minus_one_pos hq
    · apply div_pos hα
      apply mul_pos (by norm_num : (0:ℝ) < 2) Real.pi_pos
  · exact kappa_pos

/-! ## Specific predictions -/

/-- Predicted δq for CDF W boson (qq̄→W, electroweak vertex). -/
noncomputable def delta_q_W_CDF (q₀ : ℝ) : ℝ := delta_q q₀ α_W

/-- Predicted δq for Higgs (gg→H, QCD vertex via top loop). -/
noncomputable def delta_q_H (q₀ : ℝ) : ℝ := delta_q q₀ α_s

/-! ## Mass sensitivity -/

/-- Logarithmic sensitivity: ∂ ln m / ∂ ln q = (q² + 1)/(q² - 1).
    Derived from the crossing energy E_× = ½(q - q⁻¹). -/
noncomputable def sensitivity (q : ℝ) : ℝ :=
  (q ^ 2 + 1) / (q ^ 2 - 1)

/-- The predicted CDF W mass shift in MeV.
    δm = δq/q₀ × sensitivity × m_W. -/
noncomputable def delta_m_W_predicted (q₀ : ℝ) : ℝ :=
  delta_q_W_CDF q₀ / q₀ * sensitivity q₀ * 80357

/-- The observed CDF W mass shift in MeV. -/
noncomputable def delta_m_W_observed : ℝ := 80433.5 - 80357

/-! ## Markov trace for W/Z mass ratio -/

/-- Quantum integer [2]_q = q + q⁻¹. -/
noncomputable def qi2 (q : ℝ) : ℝ := q + q⁻¹

/-- Markov trace of T₁ⁿ in H₂(q).
    Hecke generator T₁ has eigenvalues q (symmetric, dim [2]_q)
    and -q⁻¹ (antisymmetric, dim 1). -/
noncomputable def markov_trace (n : ℕ) (q : ℝ) : ℝ :=
  (qi2 q * q ^ n + (-q⁻¹) ^ n) / (qi2 q + 1)

/-- W/Z mass ratio from Markov traces: tr_M(T₁⁴)/tr_M(T₁⁶). -/
noncomputable def w_z_ratio (q₀ : ℝ) : ℝ :=
  markov_trace 4 q₀ / markov_trace 6 q₀

/-! ## Key theorems -/

/-- The Higgs/W δq ratio equals α_s/α_W exactly — no free parameters.
    This is because δq ∝ α; the factors (q₀-1) and 1/|χ| cancel. -/
-- Ref: [leitner2026] Ch. 7, §Vertex δq formula
theorem higgs_w_ratio_exact {q₀ : ℝ} (hq : 1 < q₀) :
    delta_q_H q₀ / delta_q_W_CDF q₀ = α_s / α_W := by
  unfold delta_q_H delta_q_W_CDF delta_q
  have hqm : q₀_minus_one q₀ ≠ 0 := ne_of_gt (q₀_minus_one_pos hq)
  have hk : kappa ≠ 0 := ne_of_gt kappa_pos
  have hW : α_W ≠ 0 := ne_of_gt α_W_pos
  field_simp

/- The comparison of the predicted CDF shift with the observed `76.5 MeV` (within a
   factor of two at the substrate) is prose: it uses measured couplings and masses, so
   it is not a Lean statement (owner card 2026-12-11, "Restate symbolic, retire windows"). -/

/-- The W/Z mass ratio from Markov traces is positive for `q₀ > 0`: both traces are.
    Its size at the substrate is prose (the decimal bounds `0 < · < 1` at `q₀ = 1.10998`
    are archived in fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`). -/
-- Ref: [jones1985] Jones, "A polynomial invariant for knots via von Neumann algebras," Bull. AMS 12 (1985)
theorem w_z_ratio_bounds {q₀ : ℝ} (hq : 0 < q₀) : 0 < w_z_ratio q₀ := by
  have hi : 0 < q₀⁻¹ := inv_pos.mpr hq
  have h2 : 0 < qi2 q₀ := by unfold qi2; positivity
  have ht : ∀ n : ℕ, Even n → 0 < markov_trace n q₀ := by
    intro n hn
    unfold markov_trace
    have : 0 ≤ (-q₀⁻¹) ^ n := hn.pow_nonneg _
    apply div_pos _ (by linarith)
    have : 0 < qi2 q₀ * q₀ ^ n := by positivity
    linarith
  unfold w_z_ratio
  exact div_pos (ht 4 (by decide)) (ht 6 (by decide))

/-- The sensitivity `∂ ln m / ∂ ln q = (q² + 1)/(q² − 1)` exceeds `1` for every `q > 1`.
    Its value near `10` at the substrate is prose. -/
-- Ref: [leitner2026] Ch. 7, §Mass predictions and CODATA Comparison
theorem sensitivity_gt_one {q : ℝ} (hq : 1 < q) : 1 < sensitivity q := by
  unfold sensitivity
  have hden : (0 : ℝ) < q ^ 2 - 1 := by nlinarith
  rw [lt_div_iff₀ hden]
  linarith

/-- The geometric factor κ is exactly 1/6, derived from the Euler
    characteristic of the Bring surface via Gauss-Bonnet. -/
-- Ref: [leitner2026] Ch. 2, §Bring surface geometry
theorem kappa_is_inv_chi : kappa = 1 / (6 : ℝ) := kappa_val

end QOU.Observations.WBoson
