import QOU.Transcendental.MathlibExt.KhesinClosed.RandomRung.RandomRungPoint

/-!
# A curve and a random segment

The mean, over the end point `m` of a segment that starts at `q`, of the bound `rungU` for Gauss's
density of a curve and the segment. It is at most a constant times the integral `turnJ` over the
curve of `|E × v| / |E|² + |v| |E|^(-1/2)`, where `E` points from `q` to the curve
(`random_rung`).

Archimedean step: T3 random_rung
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

noncomputable section

/-- **The mean over the segments, for a curve.** -/
theorem random_rung {r : ℝ} (hr : 1 ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ {S : Type*} [MeasurableSpace S]
    (σ : Measure S) [SFinite σ] (E v : S → E3), Measurable E → Measurable v →
      (∀ᵐ s ∂σ, E s ≠ 0) → ∀ q : E3, ‖q‖ ≤ r → ∫⁻ m in Metric.closedBall (0 : E3) r,
        ∫⁻ s, (∫⁻ t in Icc (0 : ℝ) 1, rungU (E s) (v s) (m - q) t) ∂σ ≤
          C * ∫⁻ s, turnJ (E s) (v s) ∂σ := by
  obtain ⟨C, hC, h⟩ := random_rung_point hr
  refine ⟨C, hC, fun {S} _ σ _ E v hE hv h0 q hq => ?_⟩
  have hU : Measurable fun p : (E3 × S) × ℝ => rungU (E p.1.2) (v p.1.2) (p.1.1 - q) p.2 :=
    measurable_rungU (hE.comp (measurable_snd.comp measurable_fst))
      (hv.comp (measurable_snd.comp measurable_fst))
        ((measurable_fst.comp measurable_fst).sub_const q) measurable_snd
  have hG : Measurable fun p : E3 × S =>
      ∫⁻ t in Icc (0 : ℝ) 1, rungU (E p.2) (v p.2) (p.1 - q) t := hU.lintegral_prod_right'
  rw [lintegral_lintegral_swap hG.aemeasurable, ← lintegral_const_mul' _ _ hC]
  exact lintegral_mono_ae (h0.mono fun s hs => h (E s) (v s) q hs hq)

end

end MathlibExt.KhesinClosed
