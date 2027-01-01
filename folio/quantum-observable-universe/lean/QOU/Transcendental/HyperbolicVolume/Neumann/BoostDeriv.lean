import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.HyperbolicVolume.Neumann.OriginDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# The velocities of the two boosts

The base points of `boost₂` and `boost₃` leave the origin in the directions of the two horizontal axes.

Archimedean step: T1 hasDerivAt_boost
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The velocities of the boosts.** -/
theorem hasDerivAt_boost : HasDerivAt (fun t => boost₂ t • origin) (Pi.single 0 1) 0 ∧ HasDerivAt (fun t => boost₃ t • origin) (Pi.single 1 1) 0 := by
  have h0 : HasDerivAt (fun t : ℝ => (t : ℂ) / 2) (1 / 2) 0 := (Complex.ofRealCLM.hasDerivAt (x := (0 : ℝ))).div_const 2 |>.congr_deriv (by simp)
  have hc : HasDerivAt (fun t : ℝ => Complex.cosh ((t : ℂ) / 2)) 0 0 :=
    (HasDerivAt.comp (h₂ := Complex.cosh) (h := fun t : ℝ => (t : ℂ) / 2) (0 : ℝ) (Complex.hasDerivAt_cosh _) h0).congr_deriv (by simp)
  have hs : HasDerivAt (fun t : ℝ => Complex.sinh ((t : ℂ) / 2)) (1 / 2) 0 :=
    (HasDerivAt.comp (h₂ := Complex.sinh) (h := fun t : ℝ => (t : ℂ) / 2) (0 : ℝ) (Complex.hasDerivAt_sinh _) h0).congr_deriv (by simp)
  have e2 := fun t : ℝ => slMk_entries (Complex.cosh ((t : ℂ) / 2)) (Complex.sinh (t / 2)) (Complex.sinh (t / 2)) (Complex.cosh (t / 2)) (by
    linear_combination Complex.cosh_sq_sub_sinh_sq (t / 2 : ℂ))
  have e3 := fun t : ℝ => slMk_entries (Complex.cosh ((t : ℂ) / 2)) (Complex.I * Complex.sinh (t / 2)) (-(Complex.I * Complex.sinh (t / 2)))
    (Complex.cosh (t / 2)) (by linear_combination Complex.cosh_sq_sub_sinh_sq (t / 2 : ℂ) + Complex.sinh (t / 2) ^ 2 * Complex.I_sq)
  have one_entries : ((1 : SL2C) 0 0 = 1 ∧ (1 : SL2C) 0 1 = 0 ∧ (1 : SL2C) 1 0 = 0 ∧ (1 : SL2C) 1 1 = 1) := ⟨rfl, rfl, rfl, rfl⟩
  obtain ⟨o0, o1, o2, o3⟩ := one_entries
  constructor
  · have h1 : boost₂ 0 = 1 := sl_ext fun i j => by
      obtain ⟨a, b, c, d⟩ := e2 0
      fin_cases i <;> fin_cases j
      exacts [a.trans (by simp [o0]), b.trans (by simp [o1]), c.trans (by simp [o2]), d.trans (by simp [o3])]
    refine (hasDerivAt_smul_origin_one (K := boost₂) (K' := ![![0, 1 / 2], ![1 / 2, 0]]) h1 fun i j => ?_).congr_deriv ?_
    · fin_cases i <;> fin_cases j
      exacts [hc.congr_of_eventuallyEq (.of_forall fun t => (e2 t).1), hs.congr_of_eventuallyEq (.of_forall fun t => (e2 t).2.1),
        hs.congr_of_eventuallyEq (.of_forall fun t => (e2 t).2.2.1), hc.congr_of_eventuallyEq (.of_forall fun t => (e2 t).2.2.2)]
    · funext m; fin_cases m <;> (simp; try norm_num)
  · have h1 : boost₃ 0 = 1 := sl_ext fun i j => by
      obtain ⟨a, b, c, d⟩ := e3 0
      fin_cases i <;> fin_cases j
      exacts [a.trans (by simp [o0]), b.trans (by simp [o1]), c.trans (by simp [o2]), d.trans (by simp [o3])]
    refine (hasDerivAt_smul_origin_one (K := boost₃) (K' := ![![0, Complex.I * (1 / 2)], ![-(Complex.I * (1 / 2)), 0]]) h1 fun i j => ?_).congr_deriv ?_
    · fin_cases i <;> fin_cases j
      exacts [hc.congr_of_eventuallyEq (.of_forall fun t => (e3 t).1), (hs.const_mul _).congr_of_eventuallyEq (.of_forall fun t => (e3 t).2.1),
        (hs.const_mul _).neg.congr_of_eventuallyEq (.of_forall fun t => (e3 t).2.2.1), hc.congr_of_eventuallyEq (.of_forall fun t => (e3 t).2.2.2)]
    · funext m; fin_cases m <;> (simp; try norm_num)

end QOU.HyperbolicVolume.Neumann
