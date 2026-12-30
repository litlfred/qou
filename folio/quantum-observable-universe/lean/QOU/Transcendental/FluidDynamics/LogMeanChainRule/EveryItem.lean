import QOU.Transcendental.FluidDynamics.LogMeanChainRule.ChainRuleDiv

/-!
# The logarithmic mean on the edges of a mesh

The chain rule for the logarithmic mean of two positive reals, and its form on the edges of an
oriented graph.

Archimedean step: T3 `chain_rule_every_item`.
-/

namespace QOU.Transcendental.FluidDynamics.LogMean

/-- **Every item of the page on the logarithmic mean.** For distinct positive reals the logarithmic
mean `L x y` is `(y − x) / (log y − log x)`, and `L x y * (log y − log x) = y − x`. For a positive
function `ρ` on the vertices of an oriented graph, and every edge `e` from `src e` to `tgt e`, the
value `L (ρ (src e)) (ρ (tgt e))` times the difference of `log ρ` along `e` is the difference of `ρ`
along `e`; this includes the edges on which `ρ` is constant, with `L x x = x`. -/
theorem chain_rule_every_item :
    (∀ x y : ℝ, 0 < x → 0 < y → x ≠ y →
      logMean x y = (y - x) / (Real.log y - Real.log x) ∧
      (y - x) / (Real.log y - Real.log x) * (Real.log y - Real.log x) = y - x) ∧
    (∀ x : ℝ, logMean x x = x) ∧
    ∀ {V E : Type*} (src tgt : E → V) (ρ : V → ℝ), (∀ v, 0 < ρ v) → ∀ e,
      logMean (ρ (src e)) (ρ (tgt e)) * (Real.log (ρ (tgt e)) - Real.log (ρ (src e)))
        = ρ (tgt e) - ρ (src e) ∧
      edgeWeight src tgt ρ e * incidence src tgt (fun v => Real.log (ρ v)) e
        = incidence src tgt ρ e := by
  refine ⟨fun x y hx hy h => ?_, fun x => if_pos rfl, fun src tgt ρ hρ e =>
    ⟨logMean_mul_log_sub (hρ _) (hρ _), chain_rule_edge src tgt ρ hρ e⟩⟩
  have e : logMean x y = (y - x) / (Real.log y - Real.log x) := if_neg h
  exact ⟨e, e ▸ logMean_mul_log_sub hx hy⟩

end QOU.Transcendental.FluidDynamics.LogMean
