import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.ExistsField

/-!
# Liouville's theorem near a point: `exists_local_flow_of_pos`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 exists_local_flow_of_pos
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- The case of a positive density. -/
lemma exists_local_flow_of_pos {X a : V3 → V3} {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hX : ContDiffOn ℝ 1 X (Metric.ball u₀ R)) (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R))
    (hq0 : ∀ u ∈ Metric.ball u₀ R, 0 < q u) (ha : ContDiffOn ℝ 1 a (Metric.ball u₀ R))
    (hcurl : ∀ u ∈ Metric.ball u₀ R, curlE a u = q u • X u) :
    ∃ r Y K Ξ G w, 0 < r ∧ r < R ∧ IsLocalFlow X q u₀ r Y K Ξ G w := by
  obtain ⟨w, hwc, hw0, hw1⟩ := exists_weight hR hq hq0
  obtain ⟨V, hV, hVs, hdiv, hV1⟩ := exists_field hR hX hq ha hcurl
  have hwY : (fun x => w x • (w x)⁻¹ • V x) = V := funext fun x => by
    rw [smul_smul, mul_inv_cancel₀ (hw0 x).ne', one_smul]
  have hY : ContDiff ℝ 1 fun x => (w x)⁻¹ • V x := (hwc.inv fun x => (hw0 x).ne').smul hV
  have hYs : HasCompactSupport fun x => (w x)⁻¹ • V x :=
    HasCompactSupport.intro hVs fun x hx => by
      rw [image_eq_zero_of_notMem_tsupport hx, smul_zero]
  obtain ⟨K, hK⟩ := hY.lipschitzWith_of_hasCompactSupport hYs one_ne_zero
  obtain ⟨Ξ, hΞ⟩ := hYs.exists_bound_of_continuous hY.continuous
  obtain ⟨G, h0, hd⟩ := exists_flow hK hΞ
  have hin : Metric.ball u₀ (R / 4) ⊆ Metric.ball u₀ R := Metric.ball_subset_ball (by linarith)
  refine ⟨R / 4, _, K, Ξ, G, w, by linarith, by linarith,
    { lipschitz := hK
      bound := hΞ
      eqOn := fun x hx => ?_
      zero := h0
      deriv := hd
      continuous := hwc.continuous
      density := fun x hx => ?_
      pres := pres_of_weight hK hYs hwc.continuous (fun x => (hw0 x).le) (by rw [hwY]; exact hV)
        (by rw [hwY]; exact hdiv) h0 hd }⟩
  · simp only [hV1 x hx, hw1 x hx, smul_smul, inv_mul_cancel₀ (hq0 x (hin hx)).ne', one_smul]
  · simp only [hw1 x hx, abs_of_pos (hq0 x (hin hx))]

end MathlibExt.KhesinClosed
