import QOU.Transcendental.MathlibExt.QAlien.Theta.EventuallyNe

/-!
# The theta function as a function of the variable and the direction: `eventually_offSpiral`

A step of `Theta`.

Archimedean step: T1 eventually_offSpiral
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

theorem eventually_offSpiral {c x : ℂ} (hc : c ≠ 0) (hx : x ≠ 0) :
    ∀ᶠ z in 𝓝[≠] x, OffSpiral q c z := by
  have h1 : Tendsto (fun z : ℂ => z / c) (𝓝[≠] x) (𝓝[≠] (x / c)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      ((continuous_id.div_const c).continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
      (eventually_mem_nhdsWithin.mono fun z hz h2 => hz ((div_left_inj' hc).1 h2))
  have h2 : ∀ᶠ z in 𝓝[≠] x, z ≠ 0 :=
    (continuousAt_id.eventually_ne hx).filter_mono nhdsWithin_le_nhds
  exact (h1.eventually (h.eventually_ne (div_ne_zero hx hc))).mp
    (h2.mono fun z hz h3 => (h.ne_iff hc hz).1 h3)

end IsTheta

end MathlibExt.QAlien
