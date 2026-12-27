import QOU.Transcendental.MathlibExt.BostConnes.Existence
import QOU.Core.CutLimit
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `smoothSum` as a located cut

The unnormalised sum `smoothSum β N h = Σ n^(-β) h(n)` over the `N`-smooth numbers is the point of the
located cut of its partial sums over the `N`-smooth numbers below `M`, read through any real-linear
functional on `ℂ` (the real and imaginary parts, for instance). This routes the series through the cut
layer of `QOU.Core.CutLimit` (owner ruling 2026-11-30, "push coev").

Archimedean step: T3 smoothSum_convergesTo
-/

set_option autoImplicit false

namespace BostConnes

/-- **`smoothSum` is a located cut.** For `β > 0`, the partial sums of `n^(-β) h(n)` over the
`N`-smooth numbers `n < M` converge, as a located cut, to `smoothSum β N h`, after any real-linear
functional `φ : ℂ → ℝ`. -/
theorem smoothSum_convergesTo {β : ℝ} (hβ : 0 < β) (N : ℕ) (h : Per) (φ : ℂ →ₗ[ℝ] ℝ) :
    QOU.Core.CutLimit.ConvergesTo
      (fun M => φ (∑ m ∈ Finset.range M,
        (Nat.smoothNumbers N).indicator (fun m => (pw β m : ℂ) * h (m : ℕ)) m))
      (φ (smoothSum β N h)) := by
  have hs : Summable ((Nat.smoothNumbers N).indicator fun m : ℕ => (pw β m : ℂ) * h (m : ℕ)) :=
    (summable_subtype_iff_indicator).1
      (summable_pw_mul (g := fun m : Nat.smoothNumbers N => (m : ℕ)) (summable_pw_smooth hβ N) h
        fun m => ((m : ℕ) : ℤ))
  have he : smoothSum β N h = ∑' m, (Nat.smoothNumbers N).indicator
      (fun m : ℕ => (pw β m : ℂ) * h (m : ℕ)) m := by
    rw [smoothSum, ← tsum_subtype]
  have ht := ((LinearMap.continuous_of_finiteDimensional φ).tendsto _).comp
    hs.hasSum.tendsto_sum_nat
  rw [he]
  refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.1 ht ε hε
  exact ⟨M, fun n hn => by simpa [Real.dist_eq] using hM n hn⟩

end BostConnes
