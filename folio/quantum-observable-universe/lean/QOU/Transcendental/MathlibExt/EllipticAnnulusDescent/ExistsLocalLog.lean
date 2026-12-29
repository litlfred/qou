import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.MeromorphicOrderAtCompOfDerivNeZero
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 4 of 9: `exists_local_log`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_local_log
-/

open Filter Topology

namespace EllipticAnnulusDescent

open Complex Real

/-- **A local logarithm at every nonzero point.** For `w₀ ≠ 0` there is `ℓ`,
analytic at `w₀` with `ℓ' w₀ = w₀⁻¹`, such that `exp (ℓ w) = w` near `w₀`.
On the slit plane `ℓ = log`; otherwise `ℓ w = log (-w) + π i`. -/
theorem exists_local_log {w₀ : ℂ} (hw₀ : w₀ ≠ 0) :
    ∃ ℓ : ℂ → ℂ, AnalyticAt ℂ ℓ w₀ ∧ HasDerivAt ℓ w₀⁻¹ w₀ ∧
      ∀ᶠ w in 𝓝 w₀, exp (ℓ w) = w := by
  have hev : ∀ᶠ w in 𝓝 w₀, w ≠ 0 := isOpen_ne.mem_nhds hw₀
  rcases mem_slitPlane_or_neg_mem_slitPlane hw₀ with h | h
  · refine ⟨log, analyticAt_clog h, hasDerivAt_log h, ?_⟩
    filter_upwards [hev] with w hw using exp_log hw
  · refine ⟨fun w => log (-w) + π * I, ?_, ?_, ?_⟩
    · exact ((analyticAt_clog h).comp_of_eq analyticAt_id.neg rfl).add analyticAt_const
    · have h1 : HasDerivAt (fun w : ℂ => -w) (-1) w₀ := (hasDerivAt_id w₀).neg
      have h2 := ((hasDerivAt_log h).comp w₀ h1).add_const (π * I : ℂ)
      convert h2 using 1
      · rfl
      field_simp
    · filter_upwards [hev] with w hw
      rw [Complex.exp_add, exp_log (neg_ne_zero.mpr hw), exp_pi_mul_I]; ring

end EllipticAnnulusDescent
