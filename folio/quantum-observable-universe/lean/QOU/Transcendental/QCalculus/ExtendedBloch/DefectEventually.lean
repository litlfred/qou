import QOU.Transcendental.QCalculus.ExtendedBloch.ContinuousDefect

/-!
# Analytic continuation of the lifted five-term sum: `defect_eventually`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The defects are locally constant on the lifts of five-term configurations. -/
theorem defect_eventually {W₀ : Fin 5 → ℂ × ℂ × ℂ} (h₀ : OverFT W₀) :
    ∀ᶠ W in 𝓝 W₀, OverFT W → defect W = defect W₀ := by
  have h : ∀ j, ∀ᶠ W in 𝓝 W₀, ‖defect W j - defect W₀ j‖ < 2 := fun j => by
    have hc : ContinuousAt (fun W => ‖defect W j - defect W₀ j‖) W₀ :=
      (((continuous_defect j).sub continuous_const).norm).continuousAt
    exact hc.eventually_lt continuousAt_const (by simp)
  filter_upwards [eventually_all.mpr h] with W hW hO
  funext j
  exact eq_of_close ((exp_two_defect hO j).trans (exp_two_defect h₀ j).symm) (hW j)

end ExtendedBloch
