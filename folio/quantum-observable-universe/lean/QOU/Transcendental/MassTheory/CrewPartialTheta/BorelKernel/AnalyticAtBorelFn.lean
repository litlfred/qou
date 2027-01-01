import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.KernelAnalytic

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `analyticAt_borelFn`

A step of `BorelKernel`.

Archimedean step: T2 analyticAt_borelFn
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The Borel transform is analytic where every term is. -/
theorem analyticAt_borelFn {N b : ℕ} (hN : 0 < N) (hb : 0 < b) (g : ℤ → ℂ) {p : ℂ}
    (hp : ∀ l : ℕ, 0 < l → four N g l ≠ 0 → 1 - p / pole N b l ∈ slitPlane) :
    AnalyticAt ℂ (borelFn N b g) p := by
  rw [borelFn]
  refine analyticAt_kerSum (kerCoeff_zero N g) (by exact_mod_cast (step_pos hN hb).ne')
    (kernel_bound (5 / 2) (by norm_num)) (fun x hx => kernel_analytic _ ?_)
    (summable_kerCoeff N g) fun m hm h0 => kernel_analytic _ ?_
  · exact QOU.MassTheory.McSpiritRolenModularResurgence.one_sub_mem hx
  · have h1 : sq (four N g) m ≠ 0 := fun h => h0 (by simp [kerCoeff, h])
    rw [sq] at h1
    split_ifs at h1 with h2
    · have := hp m.sqrt (Nat.pos_of_ne_zero fun h => hm.ne' (by rw [← h2, h])) h1
      rwa [pole_eq, h2, ofReal_mul, ofReal_natCast] at this
    · exact absurd rfl h1

end MathlibExt.PartialTheta
