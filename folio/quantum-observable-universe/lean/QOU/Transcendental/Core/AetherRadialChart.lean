import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Topology.Algebra.Order.Field

/-!
# The aether parameter as the radial coordinate of the contact affine chart

Backs `prop:aether-radial-coordinate`. On the contact affine chart `U_ξ` a state has
coordinate `Z = α_H / ι_ξ α`, the ratio of its horizontal part to its Reeb component. The
bundled theorem `aether_radial_chart` proves, over any normed field:

1. `Z = 0` iff `α_H = 0` (when `ι_ξ α ≠ 0`, i.e. the state is in the chart);
2. along any family with `ι_ξ α → 0` and `‖α_H‖ ≥ c > 0`, `‖Z‖ → ∞`;
3. the conditional limit `q → ∞`: if `α_H → 0` and `‖ι_ξ α‖ ≥ c > 0`, then `Z → 0`;
4. the conditional limit `q → 1⁺`: if `ι_ξ α → 0` (and is nonzero) while `‖α_H‖ ≥ c > 0`,
   then `‖Z‖ → ∞`;
5. `ℏ_q = 1 - q⁻¹ → 0` as `q → 1`, so the rotation law `𝓛_ξ Z = J ℏ_q Z`, a hypothesis of
   the statement, has generator tending to zero at the classical boundary.

The dependence of `α_H` and `ι_ξ α` on `q` is a hypothesis of the statement and enters as
the hypotheses of items 3 and 4.

Archimedean step: T3 aether_radial_chart (limits of a ratio of two chart components in a
normed field; the algebraic content, item 1, is `div_eq_zero_iff`).

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/substrate-radial-coordinate.md
-/

set_option autoImplicit false

namespace QOU

open Filter Topology

/-- **The aether parameter as the radial coordinate** (`prop:aether-radial-coordinate`).
Items as in the module docstring: the zero of `Z = h / ι`, its blow-up as `ι → 0`, the two
conditional `q`-limits, and `1 - q⁻¹ → 0` as `q → 1`. -/
theorem aether_radial_chart {𝕜 : Type*} [NormedField 𝕜] :
    (∀ h ι : 𝕜, ι ≠ 0 → (h / ι = 0 ↔ h = 0)) ∧
    (∀ {α : Type} (l : Filter α) (h ι : α → 𝕜) (c : ℝ), 0 < c →
      Tendsto ι l (𝓝 0) → (∀ᶠ x in l, ι x ≠ 0) → (∀ᶠ x in l, c ≤ ‖h x‖) →
      Tendsto (fun x => ‖h x / ι x‖) l atTop) ∧
    (∀ (h ι : ℝ → 𝕜) (c : ℝ), 0 < c →
      Tendsto h atTop (𝓝 0) → (∀ᶠ q in atTop, c ≤ ‖ι q‖) →
      Tendsto (fun q => h q / ι q) atTop (𝓝 0)) ∧
    (∀ (h ι : ℝ → 𝕜) (c : ℝ), 0 < c →
      Tendsto ι (𝓝[>] 1) (𝓝 0) → (∀ᶠ q in 𝓝[>] 1, ι q ≠ 0) →
      (∀ᶠ q in 𝓝[>] 1, c ≤ ‖h q‖) →
      Tendsto (fun q => ‖h q / ι q‖) (𝓝[>] 1) atTop) ∧
    Tendsto (fun q : ℝ => 1 - q⁻¹) (𝓝 1) (𝓝 0) := by
  -- Item 2, used again for item 4.
  have blowup : ∀ {α : Type} (l : Filter α) (h ι : α → 𝕜) (c : ℝ), 0 < c →
      Tendsto ι l (𝓝 0) → (∀ᶠ x in l, ι x ≠ 0) → (∀ᶠ x in l, c ≤ ‖h x‖) →
      Tendsto (fun x => ‖h x / ι x‖) l atTop := by
    intro α l h ι c hc hι hne hh
    have hn : Tendsto (fun x => ‖ι x‖) l (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · simpa using hι.norm
      · filter_upwards [hne] with x hx using norm_pos_iff.2 hx
    have hinv : Tendsto (fun x => c * ‖ι x‖⁻¹) l atTop :=
      (tendsto_inv_nhdsGT_zero.comp hn).const_mul_atTop hc
    refine tendsto_atTop_mono' l ?_ hinv
    filter_upwards [hh] with x hx
    rw [norm_div, div_eq_mul_inv]
    exact mul_le_mul_of_nonneg_right hx (inv_nonneg.2 (norm_nonneg _))
  refine ⟨fun h ι hι => by simp [div_eq_zero_iff, hι], blowup, ?_, ?_, ?_⟩
  · intro h ι c hc hh hι
    have ha : Tendsto (fun q => ‖h q‖ / c) atTop (𝓝 0) := by
      simpa using hh.norm.div_const c
    refine squeeze_zero_norm' ?_ ha
    filter_upwards [hι] with q hq
    rw [norm_div]
    exact div_le_div_of_nonneg_left (norm_nonneg _) hc hq
  · intro h ι c hc hι hne hh
    exact blowup _ h ι c hc hι hne hh
  · have : Tendsto (fun q : ℝ => 1 - q⁻¹) (𝓝 1) (𝓝 (1 - (1 : ℝ)⁻¹)) :=
      tendsto_const_nhds.sub ((continuousAt_inv₀ one_ne_zero).tendsto)
    simpa using this

end QOU
