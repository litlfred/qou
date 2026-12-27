import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.IteratedFDeriv
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.MedianSum.Ray

/-!
# The binomial series of `(1 - x)^p` and its remainder: `iteratedDeriv_one_sub_cpow`

A step of `Binom`.

Archimedean step: T2 iteratedDeriv_one_sub_cpow
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The coefficients of `(1 - x)^p`. -/
noncomputable def bc (p : ℝ) (n : ℕ) : ℂ := (∏ i ∈ Finset.range n, ((i : ℂ) - p)) / n.factorial

theorem iteratedDeriv_one_sub_cpow (p : ℝ) (n : ℕ) : ∀ x ∈ Metric.ball (0 : ℂ) 1,
    iteratedDeriv n (fun x : ℂ => (1 - x) ^ (p : ℂ)) x =
      (∏ i ∈ Finset.range n, ((i : ℂ) - p)) * (1 - x) ^ ((p : ℂ) - n) := by
  induction n with
  | zero => intro x _; simp
  | succ n ih =>
    intro x hx
    rw [iteratedDeriv_succ]
    have h1 : iteratedDeriv n (fun x : ℂ => (1 - x) ^ (p : ℂ)) =ᶠ[𝓝 x]
        fun x => (∏ i ∈ Finset.range n, ((i : ℂ) - p)) * (1 - x) ^ ((p : ℂ) - n) :=
      (Metric.isOpen_ball.mem_nhds hx |> fun h => Filter.eventually_of_mem h ih)
    have hs : 1 - x ∈ slitPlane := by
      left
      have := (abs_re_le_norm x).trans_lt (mem_ball_zero_iff.1 hx)
      simp only [sub_re, one_re]; linarith [le_abs_self x.re]
    have h2 : HasDerivAt (fun x : ℂ => 1 - x) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub 1
    rw [h1.deriv_eq, ((h2.cpow_const (c := (p : ℂ) - n) hs).const_mul _).deriv,
      Finset.prod_range_succ, show (p : ℂ) - n - 1 = p - (n + 1 : ℕ) by push_cast; ring]
    ring

end MathlibExt.MedianSum
