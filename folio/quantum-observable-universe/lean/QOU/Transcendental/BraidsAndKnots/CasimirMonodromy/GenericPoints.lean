import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpSquareMul
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.NotRootOfIm
import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit
import QOU.Transcendental.MathlibExt.ConvergentSeries.Exp

/-!
# The points where `q = e^{4πih}` is not a root of unity

`exists_generic_ne`: a convergent power series `f ≠ 0` has a nonzero value at some `h` in the disc with `q = e^{4πih}` not a root of unity.

The power series `s = e^{2πih}` and `s⁻¹ = e^{−2πih}` are `sS`, `siS`.

Archimedean step: T3 `exists_generic_ne`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries Filter Topology KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl

theorem exists_generic_ne {r : ℝ} (hr : 0 < r) (f : Conv r hr.le) (hf : f ≠ 0) :
    ∃ z : {κ : ℂ // ‖κ‖ ≤ r ∧ GenericParameter.NotRootOfUnity (qC (2 * κ))}, ev hr.le z.2.1 f ≠ 0 := by
  by_contra hno
  push_neg at hno
  refine hf (eq_zero_of_frequently hr f ?_)
  have h1 : Tendsto (fun t : ℝ => (t : ℂ) * Complex.I) (𝓝[>] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun t : ℝ => (t : ℂ) * Complex.I := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      simpa using (ne_of_gt ht)
  refine h1.frequently (Eventually.frequently ?_)
  filter_upwards [self_mem_nhdsWithin] with t ht hκ
  exact hno ⟨_, hκ, notRoot_of_im (by simpa using (ne_of_gt ht))⟩

end ConvergentSeries
