import QOU.Transcendental.FluidDynamics.HydrodynamicScaling.Defs
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `HydrodynamicScaling`: a partial derivative of a dilated function

One step of `QOU.Transcendental.FluidDynamics.HydrodynamicScaling`; the overview is in that file.

Archimedean step: T3 pd_scale
-/

namespace QOU.FluidDynamics.HydrodynamicScaling

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [Fintype ι] in
/-- Chain rule for `x ↦ a f(c x)`. It needs no differentiability. -/
theorem pd_scale (i : ι) (f : (ι → ℝ) → ℝ) (a c : ℝ) (x : ι → ℝ) :
    pd i (fun x => a * f (c • x)) x = a * c * pd i f (c • x) := by
  set e : ι → ℝ := Pi.single i 1 with he
  have h1 : lineDeriv ℝ (fun x => f (c • x)) x e = lineDeriv ℝ f (c • x) (c • e) := by
    simp only [lineDeriv, smul_add]
    congr 1; ext t; rw [smul_comm c t e]
  have h2 : pd i (fun x => a * f (c • x)) x = a * lineDeriv ℝ (fun x => f (c • x)) x e := by
    simp only [pd, lineDeriv, ← he]
    exact deriv_const_mul_field a
  rw [h2, h1, lineDeriv_smul, pd, smul_eq_mul, mul_assoc]

end QOU.FluidDynamics.HydrodynamicScaling
