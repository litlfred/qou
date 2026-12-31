import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# The only continuous extensive readout of a multiplicative invariant is a multiple of `log`

Aczél's step, in the form used for the log-of-coloured-traces binding cost. Let `f` be continuous
on the positive reals and turn products into sums, `f (x * y) = f x + f y`. Then
`f x = f (exp 1) * log x`. Applied to the modulus of a link invariant that is multiplicative under
connected sum and equal to `1` on the unknot, it says that a continuous readout which adds over
connected sums is `λ · log |·|` with `λ = f (exp 1)`. The hypothesis is extensivity on all of
`(0, ∞)`; a readout required to add only on the values a given invariant actually takes is not
covered (see `ExtensiveSlotFunctional` for what that weaker hypothesis does give).

No `sorry`.
-/

namespace QOU.MassTheory.MultiplicativeToAdditive

theorem eq_mul_log (f : ℝ → ℝ) (hc : ContinuousOn f (Set.Ioi 0))
    (hm : ∀ x y : ℝ, 0 < x → 0 < y → f (x * y) = f x + f y) :
    ∀ x : ℝ, 0 < x → f x = f (Real.exp 1) * Real.log x := by
  have h1 : f 1 = 0 := by
    have := hm 1 1 one_pos one_pos
    rw [one_mul] at this
    linarith
  let g : ℝ →+ ℝ :=
    { toFun := fun t => f (Real.exp t)
      map_zero' := by simp [h1]
      map_add' := by
        intro s t
        simp only [Real.exp_add]
        exact hm _ _ (Real.exp_pos s) (Real.exp_pos t) }
  have hg : Continuous g :=
    hc.comp_continuous Real.continuous_exp (fun t => Real.exp_pos t)
  intro x hx
  have key : g (Real.log x) = Real.log x * g 1 := by
    have := map_real_smul g hg (Real.log x) 1
    simpa [smul_eq_mul] using this
  have hgx : g (Real.log x) = f x := by
    show f (Real.exp (Real.log x)) = f x
    rw [Real.exp_log hx]
  have hg1 : g 1 = f (Real.exp 1) := rfl
  rw [← hgx, key, hg1, mul_comm]

end QOU.MassTheory.MultiplicativeToAdditive
