/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiSurj

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `discHomeo_apply`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `discHomeo_apply`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

/-- The fan coordinates as a homeomorphism from the closed unit disc onto the fan. -/
noncomputable def discHomeo (hm : 3 ≤ m) :
    Metric.closedBall (0 : ℂ) 1 ≃ₜ realization (faces m (by omega)) :=
  haveI : CompactSpace (Metric.closedBall (0 : ℂ) 1) :=
    isCompact_iff_compactSpace.mp (isCompact_closedBall 0 1)
  let f : Metric.closedBall (0 : ℂ) 1 → realization (faces m (by omega)) := fun z =>
    ⟨ψ m z, ψ_mapsTo hm (mem_closedBall_zero_iff.1 z.2)⟩
  have hf : Function.Bijective f := by
    refine ⟨fun z w h => Subtype.ext (ψ_injective hm (congrArg Subtype.val h)), fun x => ?_⟩
    obtain ⟨z, hz, hzx⟩ := ψ_surj hm x.2
    exact ⟨⟨z, by simpa using hz⟩, Subtype.ext hzx⟩
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
    (by
      apply Continuous.subtype_mk
      exact continuous_ψ.comp continuous_subtype_val)

theorem discHomeo_apply (hm : 3 ≤ m) (z : Metric.closedBall (0 : ℂ) 1) :
    (discHomeo hm z : Option (Fin m) → ℝ) = ψ m z := rfl

end Fan

end MathlibExt.Rado
