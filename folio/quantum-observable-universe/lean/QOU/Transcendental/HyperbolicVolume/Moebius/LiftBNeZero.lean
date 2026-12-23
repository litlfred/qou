import QOU.Transcendental.HyperbolicVolume.Moebius.SmulHOne

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `liftB_ne_zero`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `liftB_ne_zero`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- **`g · b`** on the sphere at infinity. -/
noncomputable def smulB (g : SL2) (b : Option ℂ) : Option ℂ :=
  if (hermAct (ent g) (liftB b)).2.2 = 0 then none
  else some ((hermAct (ent g) (liftB b)).2.1 / (hermAct (ent g) (liftB b)).2.2)

theorem liftB_ne_zero (b : Option ℂ) : liftB b ≠ 0 := by
  cases b with
  | none => intro h; have := congrArg Prod.fst h; simp [liftB] at this
  | some z => intro h; have := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) h; simp [liftB] at this

end QOU.HyperbolicVolume
