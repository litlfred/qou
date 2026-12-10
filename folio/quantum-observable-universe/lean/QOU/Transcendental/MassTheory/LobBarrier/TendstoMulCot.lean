import QOU.Transcendental.MassTheory.LobBarrier.TendstoSinDivSelf

/-!
# `LobBarrier`, step 5 of 7: `tendsto_mul_cot`

Split from `QOU.Transcendental.MassTheory.LobBarrier` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobBarrier.lean`.

Archimedean step: T2 tendsto_mul_cot
-/

open Filter Topology Real
namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`t · cot t → 1` as `t → 0⁺`**: the curvature `−Λ″ = cot` is
asymptotic to `1/t`. -/
theorem tendsto_mul_cot :
    Tendsto (fun t : ℝ => t * Real.cot t) (𝓝[>] 0) (𝓝 1) := by
  have hinv : Tendsto (fun t : ℝ => (Real.sin t / t)⁻¹) (𝓝[>] 0) (𝓝 1) := by
    simpa using tendsto_sin_div_self.inv₀ one_ne_zero
  have hcos : Tendsto Real.cos (𝓝[>] (0:ℝ)) (𝓝 1) := by
    simpa using (Real.continuous_cos.tendsto 0).mono_left nhdsWithin_le_nhds
  have := hcos.mul hinv
  simp only [mul_one] at this
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t (ht : (0:ℝ) < t)
  rw [Real.cot_eq_cos_div_sin]
  field_simp

end QOU.Archimedean.LobBarrier
