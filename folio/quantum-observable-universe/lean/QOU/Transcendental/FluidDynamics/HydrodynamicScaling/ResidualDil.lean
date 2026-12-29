import QOU.Transcendental.FluidDynamics.HydrodynamicScaling.PdScale
import Mathlib.Analysis.Calculus.Deriv.CompMul

/-!
# `HydrodynamicScaling`: the residual of the dilated fields

One step of `QOU.Transcendental.FluidDynamics.HydrodynamicScaling`; the overview is in that file.

Archimedean step: T3 nsResidual_dil
-/

namespace QOU.FluidDynamics.HydrodynamicScaling

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The scaling identity behind the hydrodynamic limit** ([bredberg2011], §3, eq. (4)): dilating by
`ε` multiplies the residual by `ε³`, at the same viscosity. So a solution gives a family of
solutions. -/
theorem nsResidual_dil (ν ε : ℝ) (v : ℝ → (ι → ℝ) → ι → ℝ) (P : ℝ → (ι → ℝ) → ℝ)
    (t : ℝ) (x : ι → ℝ) (i : ι) :
    nsResidual ν (dilV ε v) (dilP ε P) t x i = ε ^ 3 * nsResidual ν v P (ε ^ 2 * t) (ε • x) i := by
  have ht : deriv (fun s => dilV ε v s x i) t = ε ^ 3 * deriv (fun s => v s (ε • x) i) (ε ^ 2 * t) := by
    simp only [dilV]
    rw [deriv_const_mul_field, deriv_comp_mul_left (ε ^ 2) (fun s => v s (ε • x) i) t, smul_eq_mul]
    ring
  have h1 : ∀ j, pd j (fun y => dilV ε v t y i) = fun y => ε * ε * pd j (fun y => v (ε ^ 2 * t) y i) (ε • y) :=
    fun j => funext fun y => pd_scale j (fun y => v (ε ^ 2 * t) y i) ε ε y
  have h2 : ∀ j, pd j (pd j fun y => dilV ε v t y i) x
      = ε ^ 3 * pd j (pd j fun y => v (ε ^ 2 * t) y i) (ε • x) := by
    intro j; rw [h1, pd_scale]; ring
  have h3 : pd i (dilP ε P t) x = ε ^ 3 * pd i (P (ε ^ 2 * t)) (ε • x) := by
    unfold dilP; rw [pd_scale]; ring
  have h4 : ∀ j, dilV ε v t x j * pd j (fun y => dilV ε v t y i) x
      = ε ^ 3 * (v (ε ^ 2 * t) (ε • x) j * pd j (fun y => v (ε ^ 2 * t) y i) (ε • x)) := by
    intro j; rw [h1]; simp only [dilV]; ring
  simp only [nsResidual, ht, h2, h3, h4, ← Finset.mul_sum]
  ring

end QOU.FluidDynamics.HydrodynamicScaling
