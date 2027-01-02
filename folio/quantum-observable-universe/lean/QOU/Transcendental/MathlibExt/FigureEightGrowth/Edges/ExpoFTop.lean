import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.ExpoFReal

/-!
# Three edges are negligible: `expoF_top`

A step of `Edges`.

Archimedean step: T3 expoF_top
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem expoF_top (u v : ℝ) : (expoF u (v + 2 * Real.pi * I) * conj (xiOf u)).re =
    u * realExpo u v + 4 * Real.pi ^ 2 * u := by
  have e : expoF u (v + 2 * Real.pi * I) = expoF u v + u * (2 * Real.pi * I) := by
    unfold expoF
    have a1 : exp (-(v + 2 * Real.pi * I) - u) = exp (-(v : ℂ) - u) := by
      rw [show (-(v + 2 * Real.pi * I) - u : ℂ) = (-(v : ℂ) - u) - 2 * Real.pi * I by ring,
        Complex.exp_periodic.sub_eq]
    have a2 : exp (v + 2 * Real.pi * I - u) = exp ((v : ℂ) - u) := by
      rw [show (v + 2 * Real.pi * I - u : ℂ) = ((v : ℂ) - u) + 2 * Real.pi * I by ring,
        Complex.exp_periodic]
    rw [a1, a2]; ring
  rw [e, add_mul, Complex.add_re, expoF_real]
  simp [xiOf]; ring

end MathlibExt.FigureEightGrowth
