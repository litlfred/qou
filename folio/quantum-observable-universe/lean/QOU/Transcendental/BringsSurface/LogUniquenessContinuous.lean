import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Uniqueness of the logarithm, continuous form

A function on `(0, ∞)` that turns products into sums and is continuous there is `c · ln`, with
`c = f e`. Part of row 9b (owner's plan of 2026-11-29, rank 1); overview in
`QOU.Transcendental.BringsSurface.LogTraceCharacterisation`.

Archimedean step: T3 eq_mul_log_of_continuousOn
-/

namespace QOU.Brings.LogTrace

open Real Finset

/-- **Uniqueness of the logarithm (continuous form).** -/
theorem eq_mul_log_of_continuousOn (f : ℝ → ℝ)
    (hmul : ∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y)
    (hc : ContinuousOn f (Set.Ioi 0)) :
    ∀ x, 0 < x → f x = f (Real.exp 1) * Real.log x := by
  set g : ℝ → ℝ := fun t => f (Real.exp t)
  have hadd : ∀ s t, g (s + t) = g s + g t := by
    intro s t; simp only [g, Real.exp_add]; exact hmul _ _ (Real.exp_pos s) (Real.exp_pos t)
  have hg : Continuous g :=
    hc.comp_continuous Real.continuous_exp (fun t => Real.exp_pos t)
  -- additive and continuous on `ℝ` means linear
  have hlin : ∀ t, g t = g 1 * t := by
    intro t
    have hc := hg
    let G : ℝ →+ ℝ := { toFun := g, map_zero' := by
                          have := hadd 0 0; simp at this; linarith
                        map_add' := hadd }
    have h := (G.toRealLinearMap hc).map_smul t 1
    simp only [smul_eq_mul, mul_one] at h
    have : G.toRealLinearMap hc t = g t := rfl
    have h1 : G.toRealLinearMap hc 1 = g 1 := rfl
    rw [this, h1] at h
    rw [h, mul_comm]
  intro x hx
  have := hlin (Real.log x)
  simp only [g, Real.exp_log hx] at this
  exact this

end QOU.Brings.LogTrace
