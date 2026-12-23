import QOU.Transcendental.MathlibExt.SummatoryContinuation.ContEqLSeries
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.Convex

/-!
# Continuing an identity of Dirichlet series

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 mul_cont_eq
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **Continuing an identity of Dirichlet series.** Let the summatory function of `f` be `O(n^r)`,
and `Z`, `E` holomorphic on `Re s > r`. If `Z(s) ∑ f(n) n^{-s} = E(s)` far to the right, then
`Z(s) F(s) = E(s)` for `Re s > r`, where `F` is the continuation. -/
theorem mul_cont_eq {f : ℕ → ℂ} {r σ : ℝ} {Z E : ℂ → ℂ} (hr : 0 ≤ r)
    (hO : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, f k) =O[atTop] fun n : ℕ => (n : ℝ) ^ r)
    (hZ : DifferentiableOn ℂ Z {s | r < s.re}) (hE : DifferentiableOn ℂ E {s | r < s.re})
    (h : ∀ s : ℂ, σ < s.re → LSeriesSummable f s ∧ Z s * LSeries f s = E s) {s : ℂ}
    (hs : r < s.re) : Z s * cont f s = E s := by
  have hopen : IsOpen {s : ℂ | r < s.re} := isOpen_lt continuous_const continuous_re
  have hF : AnalyticOnNhd ℂ (fun s => Z s * cont f s) {s : ℂ | r < s.re} :=
    (hZ.mul fun s hs => (differentiableAt_cont hO hr hs).differentiableWithinAt).analyticOnNhd
      hopen
  have hz : ((max r σ + 1 : ℝ) : ℂ) ∈ {s : ℂ | r < s.re} := by
    simp only [mem_setOf_eq, ofReal_re]; linarith [le_max_left r σ]
  refine hF.eqOn_of_preconnected_of_eventuallyEq (hE.analyticOnNhd hopen)
    (convex_halfSpace_re_gt r).isPreconnected hz ?_ hs
  have : {s : ℂ | max r σ < s.re} ∈ 𝓝 ((max r σ + 1 : ℝ) : ℂ) :=
    (isOpen_lt continuous_const continuous_re).mem_nhds (by
      simp only [mem_setOf_eq, ofReal_re]; linarith)
  filter_upwards [this] with w hw
  obtain ⟨hS, hw'⟩ := h w ((le_max_right _ _).trans_lt hw)
  rw [cont_eq_LSeries hO hr ((le_max_left _ _).trans_lt hw) hS, hw']

end SummatoryContinuation
