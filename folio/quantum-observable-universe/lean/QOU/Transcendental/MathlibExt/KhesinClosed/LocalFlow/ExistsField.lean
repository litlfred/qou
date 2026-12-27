import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.ExistsWeight

/-!
# Liouville's theorem near a point: `exists_field`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 exists_field
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- The field `q X = curl a` extended from a ball to a field on `ℝ³` without divergence. -/
lemma exists_field {X a : V3 → V3} {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hX : ContDiffOn ℝ 1 X (Metric.ball u₀ R)) (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R))
    (ha : ContDiffOn ℝ 1 a (Metric.ball u₀ R))
    (hcurl : ∀ u ∈ Metric.ball u₀ R, curlE a u = q u • X u) :
    ∃ V : V3 → V3, ContDiff ℝ 1 V ∧ HasCompactSupport V ∧ (∀ x, divE V x = 0) ∧
      ∀ x ∈ Metric.ball u₀ (R / 4), V x = q x • X x := by
  obtain ⟨χ, hχ, hχc, hχs, -, -, χ1⟩ := exists_cutoff u₀ (show 0 < R / 4 by linarith)
    (show R / 4 < R by linarith)
  have hc : ContDiffOn ℝ 1 (curlE a) (Metric.ball u₀ R) := (hq.smul hX).congr hcurl
  have hA := contDiff_cutoff (hχ.of_le (one_le_two.trans two_le_infty)) Metric.isOpen_ball hχs ha
  have hV := contDiff_curlE_cutoff hχ Metric.isOpen_ball hχs ha hc
  refine ⟨_, hV, HasCompactSupport.intro hχc fun x hx => ?_, divE_curlE hA hV, fun x hx => ?_⟩
  · have h1 : (fun x => χ x • a x) =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds hx] with y hy
      rw [image_eq_zero_of_notMem_tsupport hy, zero_smul]
    rw [curlE_congr h1]
    ext i
    fin_cases i <;> simp [curlE, pd]
  · have h1 : (fun x => χ x • a x) =ᶠ[𝓝 x] a := by
      filter_upwards [Metric.isOpen_ball.mem_nhds hx] with y hy
      rw [χ1 y hy, one_smul]
    exact (curlE_congr h1).trans (hcurl x (Metric.ball_subset_ball (by linarith) hx))

end MathlibExt.KhesinClosed
