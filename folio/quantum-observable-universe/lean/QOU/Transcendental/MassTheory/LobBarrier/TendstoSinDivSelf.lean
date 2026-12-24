import QOU.Transcendental.MassTheory.LobBarrier.TendstoDerivLobAtTop

/-!
# `LobBarrier`, step 4 of 7: `tendsto_sin_div_self`

Split from `QOU.Transcendental.MassTheory.LobBarrier` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobBarrier.lean`.

Archimedean step: T2 tendsto_sin_div_self
-/

open Filter Topology Real
namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `sin t / t → 1` as `t → 0⁺`. -/
theorem tendsto_sin_div_self :
    Tendsto (fun t : ℝ => Real.sin t / t) (𝓝[>] 0) (𝓝 1) := by
  have h := (Real.hasDerivAt_sin 0).tendsto_slope_zero
  simp only [zero_add, Real.sin_zero, sub_zero, Real.cos_zero, smul_eq_mul] at h
  have h' := h.mono_left (nhdsWithin_mono _ (fun t (ht : (0:ℝ) < t) => ht.ne'))
  refine h'.congr' (Eventually.of_forall fun t => ?_)
  simp [div_eq_inv_mul]

end QOU.Archimedean.LobBarrier
