import QOU.Transcendental.QCalculus.ComplexDilogBridge.CLiTwoReflectionOfReal

/-!
# `ComplexDilogBridge`, step 3 of 4: `tendsto_ofReal_nhdsNE_half`

Split from `QOU.Transcendental.QCalculus.ComplexDilogBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogBridge.lean`.

Archimedean step: T2 tendsto_ofReal_nhdsNE_half
-/

namespace QOU.Archimedean
open _root_.DilogReflection

open Complex QOU.MathlibExt _root_.QPochhammer
open Filter Topology
/-- `ℝ → ℂ` carries the punctured neighbourhood of `½` in ℝ into the punctured
neighbourhood of `½` in ℂ. This is what makes the real segment an accumulation
set for the identity theorem. -/
theorem tendsto_ofReal_nhdsNE_half :
    Filter.Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[≠] (1 / 2 : ℝ)) (𝓝[≠] (1 / 2 : ℂ)) := by
  have hcast : ((1 / 2 : ℝ) : ℂ) = (1 / 2 : ℂ) := by push_cast; ring
  refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
  · have h := (Complex.continuous_ofReal.tendsto (1 / 2 : ℝ)).mono_left
      (nhdsWithin_le_nhds (s := ({(1 / 2 : ℝ)}ᶜ : Set ℝ)))
    rwa [hcast] at h
  · filter_upwards [self_mem_nhdsWithin] with x hx
    simp only [Set.mem_compl_iff, Set.mem_singleton_iff] at hx ⊢
    rw [← hcast]
    exact fun h => hx (Complex.ofReal_inj.mp h)

end QOU.Archimedean
