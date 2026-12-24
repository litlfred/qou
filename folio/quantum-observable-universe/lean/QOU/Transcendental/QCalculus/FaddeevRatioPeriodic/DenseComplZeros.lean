import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.RatioPeriodicBinv

/-!
# `FaddeevRatioPeriodic`, step 5 of 9: `dense_compl_zeros`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 dense_compl_zeros
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- An entire `g` that is nonzero somewhere has a zero set with DENSE COMPLEMENT.

Identity theorem: if the zero set had interior, `g` would vanish on a
neighbourhood, hence identically on the (preconnected) plane. -/
theorem dense_compl_zeros {g : ℂ → ℂ} (hg : Differentiable ℂ g)
    {z₀ : ℂ} (hz₀ : g z₀ ≠ 0) : Dense {z | g z = 0}ᶜ := by
  rw [← interior_eq_empty_iff_dense_compl]
  by_contra hne
  obtain ⟨x, hx⟩ := Set.nonempty_iff_ne_empty.mpr hne
  have hana : AnalyticOnNhd ℂ g Set.univ := fun z _ => hg.analyticAt z
  have hev : g =ᶠ[nhds x] 0 := by
    filter_upwards [isOpen_interior.mem_nhds hx] with y hy
    simpa using interior_subset hy
  have := hana.eqOn_zero_of_preconnected_of_eventuallyEq_zero
    (isPreconnected_univ) (Set.mem_univ x) hev
  exact hz₀ (this (Set.mem_univ z₀))

end QOU.Mathlib.FaddeevRatioPeriodic
