import QOU.Transcendental.MathlibExt.QAlien.Theta.EventuallyOffSpiralDir

/-!
# The theta function as a function of the variable and the direction

`θ_c(z) = Θ(z / c)` has simple zeros on the spiral `[-c; q]`, and no other zeros.

Archimedean step: T1 eq_zero_of_offSpiral
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

/-- A function which is continuous on `ℂ \ {0}` and vanishes off the spiral vanishes. -/
theorem eq_zero_of_offSpiral {E : Type*} [NormedAddCommGroup E] {c : ℂ} (hc : c ≠ 0)
    {f : ℂ → E} (hf : ContinuousOn f {0}ᶜ) (h0 : ∀ z, z ≠ 0 → OffSpiral q c z → f z = 0) {z : ℂ}
    (hz : z ≠ 0) : f z = 0 := by
  have h1 : Tendsto f (𝓝[≠] z) (𝓝 (f z)) :=
    (hf.continuousAt (isOpen_compl_singleton.mem_nhds hz)).tendsto.mono_left nhdsWithin_le_nhds
  have h2 : ∀ᶠ w in 𝓝[≠] z, w ≠ 0 :=
    (continuousAt_id.eventually_ne hz).filter_mono nhdsWithin_le_nhds
  refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr' ?_)
  exact ((h.eventually_offSpiral hc hz).and h2).mono fun w hw => (h0 w hw.2 hw.1).symm

end IsTheta

end MathlibExt.QAlien
