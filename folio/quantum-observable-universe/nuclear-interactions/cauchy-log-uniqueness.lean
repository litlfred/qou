import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# `QOU.Interactions.CauchyLog.continuous_mul_to_add_eq_log`

Cauchy's functional equation on the positive reals: a function `F : ℝ → ℝ` that is continuous on
`(0, ∞)` and turns products into sums there, `F (x * y) = F x + F y`, is `c * Real.log x` on `(0, ∞)`
with `c = F (Real.exp 1)`. Route: `G t = F (exp t)` is a continuous additive map `ℝ → ℝ`, hence
`ℝ`-linear (`AddMonoidHom.toRealLinearMap`), so `G t = t * G 1`; then `F x = G (log x)`.

Proved here, no `sorry`, no axiom beyond Mathlib's.
-/

namespace QOU.Interactions.CauchyLog

open Real

theorem continuous_mul_to_add_eq_log (F : ℝ → ℝ) (hc : ContinuousOn F (Set.Ioi 0))
    (hF : ∀ x y : ℝ, 0 < x → 0 < y → F (x * y) = F x + F y) :
    ∀ x : ℝ, 0 < x → F x = F (exp 1) * log x := by
  let G : ℝ →+ ℝ :=
    { toFun := fun t => F (exp t)
      map_zero' := by
        have h := hF 1 1 one_pos one_pos
        simp only [mul_one] at h
        simp [Real.exp_zero]; linarith
      map_add' := fun s t => by
        simp only [Real.exp_add]
        exact hF _ _ (exp_pos s) (exp_pos t) }
  have hGc : Continuous G := by
    show Continuous fun t => F (exp t)
    exact hc.comp_continuous continuous_exp (fun t => exp_pos t)
  have hlin : ∀ t : ℝ, G t = t * G 1 := by
    intro t
    have := (AddMonoidHom.toRealLinearMap G hGc).map_smul t 1
    simpa [smul_eq_mul] using this
  intro x hx
  have h1 : F x = G (log x) := by
    show F x = F (exp (log x))
    rw [exp_log hx]
  rw [h1, hlin]
  show log x * F (exp 1) = F (exp 1) * log x
  ring

end QOU.Interactions.CauchyLog
