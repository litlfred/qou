import QOU.Transcendental.MathlibExt.MedianSum.Ray.ContinuousIntg

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `integrable_intg`

A step of `Ray`.

Archimedean step: T2 integrable_intg
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem integrable_intg {G : ℂ → ℂ} (hG : RayDecay G) (a p : ℝ) {β : ℝ} (hβ : 0 < Real.sin β)
    {w : ℂ} (hw : -(w * exp (-(β * I))) ∈ slitPlane) :
    Integrable fun x : ℝ => intg G a p w (x + β * I) := by
  obtain ⟨c, hc, hc1, h⟩ := factor_lower hw
  obtain ⟨K, -, hK⟩ := intg_bound hG a p hβ hc hc1 ‖w‖
  refine (integrable_bracket.const_mul K).mono' (continuous_intg hG a p hβ hw).aestronglyMeasurable
    (.of_forall fun x => ?_)
  have := hK w (x + β * I) le_rfl (by simp) (h.self_of_nhds x)
  rwa [show ((x : ℂ) + β * I).re = x by simp] at this

end MathlibExt.MedianSum
