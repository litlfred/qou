import QOU.Transcendental.MathlibExt.QAlien.Theta.EventuallyOffSpiral

/-!
# The theta function as a function of the variable and the direction: `eventually_offSpiral_dir`

A step of `Theta`.

Archimedean step: T1 eventually_offSpiral_dir
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

theorem eventually_offSpiral_dir {c a : ℂ} (hc : c ≠ 0) (ha : a ≠ 0) :
    ∀ᶠ d in 𝓝[≠] c, OffSpiral q d a := by
  have h2 : ∀ᶠ d in 𝓝[≠] c, d ≠ 0 :=
    (continuousAt_id.eventually_ne hc).filter_mono nhdsWithin_le_nhds
  have h1 : Tendsto (fun d : ℂ => a / d) (𝓝[≠] c) (𝓝[≠] (a / c)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      ((continuousAt_const.div continuousAt_id hc).tendsto.mono_left nhdsWithin_le_nhds)
      ((eventually_mem_nhdsWithin.and h2).mono fun d hd h3 => hd.1 (by
        rw [Set.mem_singleton_iff, div_eq_div_iff hd.2 hc] at h3
        exact (mul_left_cancel₀ ha h3).symm))
  exact (h1.eventually (h.eventually_ne (div_ne_zero ha hc))).mp
    (h2.mono fun d hd h3 => (h.ne_iff hd ha).1 h3)

end IsTheta

end MathlibExt.QAlien
