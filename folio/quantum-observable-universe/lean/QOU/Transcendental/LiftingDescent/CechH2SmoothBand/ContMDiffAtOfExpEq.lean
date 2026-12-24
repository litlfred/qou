import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-!
# A continuous logarithm of a `Cⁿ` function is `Cⁿ`

If `exp ∘ L = f` near `x`, with `L` continuous at `x` and `f` of class `Cⁿ` there, then `L` is `Cⁿ`
at `x`: near `x` the difference `L - L x` is small, so it is the principal logarithm of `f / f x`.

Archimedean step: T3 contMDiffAt_of_exp_eq

## References
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open Filter Topology
open scoped Manifold

namespace QOU.Transcendental.LiftingDescent

/-- A continuous logarithm of a `Cⁿ` function is `Cⁿ`, over `ℝ` and over `ℂ`. -/
theorem contMDiffAt_of_exp_eq {𝕜 F H M : Type*} [NontriviallyNormedField 𝕜]
    [NormedAlgebra 𝕜 ℂ] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace H] {I : ModelWithCorners 𝕜 F H} [TopologicalSpace M] [ChartedSpace H M]
    {n : WithTop ℕ∞} {L f : M → ℂ} {x : M} (hL : ContinuousAt L x)
    (hf : ContMDiffAt I 𝓘(𝕜, ℂ) n f x) (h : ∀ᶠ y in 𝓝 x, Complex.exp (L y) = f y) :
    ContMDiffAt I 𝓘(𝕜, ℂ) n L x := by
  have hx : Complex.exp (L x) = f x := h.self_of_nhds
  have h0 : f x ≠ 0 := hx ▸ Complex.exp_ne_zero _
  have hlog : ContDiffAt 𝕜 n (fun z : ℂ => L x + Complex.log (z / f x)) (f x) := by
    refine contDiffAt_const.add (ContDiffAt.comp (𝕜 := 𝕜) (f x)
      (g := Complex.log) (f := fun z => z / f x) ?_ (contDiffAt_id.div_const _))
    rw [show (fun z : ℂ => z / f x) (f x) = 1 from div_self h0]
    exact (Complex.contDiffAt_log Complex.one_mem_slitPlane).restrict_scalars 𝕜
  refine (hlog.contMDiffAt.comp x hf).congr_of_eventuallyEq ?_
  have him : ∀ᶠ y in 𝓝 x, |(L y - L x).im| < Real.pi := by
    have hc : ContinuousAt (fun y => |(L y - L x).im|) x :=
      (Complex.continuous_im.continuousAt.comp (hL.sub continuousAt_const)).abs
    exact hc.eventually_lt continuousAt_const (by simpa using Real.pi_pos)
  filter_upwards [h, him] with y hy hy'
  have := abs_lt.1 hy'
  change L y = L x + Complex.log (f y / f x)
  rw [← hy, ← hx, ← Complex.exp_sub, Complex.log_exp this.1 this.2.le]
  ring

end QOU.Transcendental.LiftingDescent
