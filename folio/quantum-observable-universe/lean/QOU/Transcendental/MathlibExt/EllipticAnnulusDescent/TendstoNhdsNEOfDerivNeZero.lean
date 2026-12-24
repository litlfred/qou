import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 2 of 9: `tendsto_nhdsNE_of_deriv_ne_zero`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_nhdsNE_of_deriv_ne_zero
-/

open Filter Topology

namespace EllipticAnnulusDescent

/-- Such a `φ` maps a punctured neighbourhood of `x` into a punctured
neighbourhood of `φ x`. -/
theorem tendsto_nhdsNE_of_deriv_ne_zero {φ : ℂ → ℂ} {x : ℂ}
    (hφ : AnalyticAt ℂ φ x) (hd : deriv φ x ≠ 0) :
    Tendsto φ (𝓝[≠] x) (𝓝[≠] (φ x)) := by
  obtain ⟨h, han, hne, heq⟩ := exists_sub_eq_mul_of_deriv_ne_zero hφ hd
  refine tendsto_nhdsWithin_iff.mpr ⟨hφ.continuousAt.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
  have hev : ∀ᶠ z in 𝓝 x, h z ≠ 0 := han.continuousAt.eventually_ne hne
  filter_upwards [nhdsWithin_le_nhds hev, self_mem_nhdsWithin] with z hz hzx
  have : φ z - φ x ≠ 0 := by
    rw [heq z]; exact mul_ne_zero (sub_ne_zero.mpr hzx) hz
  exact sub_ne_zero.mp this

end EllipticAnnulusDescent
