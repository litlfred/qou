/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.CisInjOn
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# From a cell structure to a triangulation: `ι_injective`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `ι_injective`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

theorem ι_injective (f : C.F) : Function.Injective (C.ι f) := by
  have hm : 0 < C.m f := by linarith [C.three_le f]
  have h0 : (0 : ℂ) ∈ closedBall 0 1 := mem_closedBall_self zero_le_one
  have hc : ∀ θ, cis θ ∈ closedBall (0 : ℂ) 1 := fun θ => by
    rw [mem_closedBall, dist_zero_right, norm_cis]
  rintro (_ | i) (_ | j) h
  · rfl
  · have := C.Φ_inj f h0 (hc _) h
    have h1 := norm_cis (((j : ℕ) : ℝ) * Fan.α (C.m f))
    rw [← this, norm_zero] at h1; exact absurd h1 zero_ne_one
  · have := C.Φ_inj f (hc _) h0 h
    have h1 := norm_cis (((i : ℕ) : ℝ) * Fan.α (C.m f))
    rw [this, norm_zero] at h1; exact absurd h1 zero_ne_one
  · exact congrArg some (cis_injOn hm (mem_univ i) (mem_univ j) (C.Φ_inj f (hc _) (hc _) h))

end CellStructure

end MathlibExt.Rado
