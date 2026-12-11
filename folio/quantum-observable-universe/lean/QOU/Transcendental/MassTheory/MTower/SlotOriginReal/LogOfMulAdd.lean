import QOU.Transcendental.MassTheory.MTower.SlotOriginReal
import QOU.MassTheory.MTower.SlotOrigin
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# `SlotOriginReal`, step 2 of 2: `log_of_mul_add`

Split from `QOU.Transcendental.MassTheory.MTower.SlotOriginReal` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SlotOriginReal.lean`, which holds step 1.

Archimedean step: T2 log_of_mul_add
-/

set_option autoImplicit false
namespace QOU.MTower.SlotOrigin
open Real

/-- **S3.** Continuous `F` with `F(e^{t+s}) = F(e^t) + F(e^s)` is `c · log` on `(0, ∞)`. -/
theorem log_of_mul_add (F : ℝ → ℝ) (hF : Continuous fun t => F (exp t))
    (hadd : ∀ t s : ℝ, F (exp (t + s)) = F (exp t) + F (exp s)) :
    ∃ c : ℝ, ∀ x : ℝ, 0 < x → F x = c * log x := by
  let G : ℝ →+ ℝ :=
    { toFun := fun t => F (exp t)
      map_zero' := by
        have := hadd 0 0
        simp only [add_zero] at this
        linarith
      map_add' := hadd }
  have hG : Continuous G := hF
  refine ⟨G 1, fun x hx => ?_⟩
  have key : G (log x) = log x * G 1 := by
    have := map_real_smul G hG (log x) 1
    simpa [smul_eq_mul, mul_one] using this
  have : F x = G (log x) := by simp [G, exp_log hx]
  rw [this, key, mul_comm]

end QOU.MTower.SlotOrigin
