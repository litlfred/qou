import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.ExistsCutoff

/-!
# Liouville's theorem near a point: `exists_weight`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 exists_weight
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- A positive density extended from a ball to `ℝ³`. -/
lemma exists_weight {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R)) (hq0 : ∀ u ∈ Metric.ball u₀ R, 0 < q u) :
    ∃ w : V3 → ℝ, ContDiff ℝ 1 w ∧ (∀ x, 0 < w x) ∧ ∀ x ∈ Metric.ball u₀ (R / 4), w x = q x := by
  obtain ⟨ψ, hψ', -, hψs, ψ0, ψ1, ψ2⟩ := exists_cutoff u₀ (show 0 < R / 4 by linarith)
    (show R / 4 < R by linarith)
  have hψ : ContDiff ℝ 1 ψ := hψ'.of_le (one_le_two.trans two_le_infty)
  refine ⟨fun x => ψ x • q x + (1 - ψ x), (contDiff_cutoff hψ Metric.isOpen_ball hψs hq).add
    (contDiff_const.sub hψ), fun x => ?_, fun x hx => ?_⟩
  · change 0 < ψ x * q x + (1 - ψ x)
    by_cases hx : x ∈ Metric.ball u₀ R
    · have h1 := hq0 x hx
      rcases (ψ1 x).lt_or_eq with h | h
      · have := mul_nonneg (ψ0 x) h1.le
        linarith
      · rw [h]; linarith
    · rw [image_eq_zero_of_notMem_tsupport fun h => hx (hψs h)]; norm_num
  · simp only [ψ2 x hx, one_smul, sub_self, add_zero]

end MathlibExt.KhesinClosed
