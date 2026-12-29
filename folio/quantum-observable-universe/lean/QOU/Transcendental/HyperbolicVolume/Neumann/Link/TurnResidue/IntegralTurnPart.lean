import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue.PathDerivAxis

/-!
# `integral_turnPart`

The integral over the angle.

Archimedean step: T1 integral_turnPart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The integral over the angle.** -/
theorem integral_turnPart {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C} {x : ℝ}
    (hb : ∀ i j, DifferentiableAt ℝ (fun q => b q i j) ![x, 0, 0])
    (hkg : ∀ i j, DifferentiableAt ℝ (fun q => (k * g q) i j) ![x, 0, 0]) (hl : logDeriv (fun q => k * g q) ![x, 0, 0] 0 0 = logDeriv g ![x, 0, 0] 0 0) :
    ∫ θ in Ioo (-Real.pi) Real.pi, -turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0] =
      pathResidue ψ (fun x => b ![x, 0, 0]) (fun x => k * g ![x, 0, 0]) x := by
  have h1 : ∀ θ, -turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0] =
      -(Complex.I * (logDeriv b ![x, 0, 0] 0 0 - logDeriv g ![x, 0, 0] 0 0)) - 4 * ((torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
        (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) : ℝ) : ℂ) := fun θ => by
    rw [turnPart, quat_mul_rotation, turnP, turnQ, coe_halfCircle, neg_add, ← sub_eq_add_neg]; rfl
  have hle : -Real.pi ≤ Real.pi := by linarith [Real.pi_pos]
  have hc : Continuous fun θ => torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
      (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) := by
    have h2 := continuous_halfTurn
    simp only [torusForm, tri, tail, pairVec]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  have hc' : Continuous fun θ => ((torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
      (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) : ℝ) : ℂ) :=
    Complex.continuous_ofReal.comp hc
  simp only [h1]
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hle,
    intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _)
      (g := fun θ => 4 * ((torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
        (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) : ℝ) : ℂ))
      ((continuous_const.mul hc').intervalIntegrable _ _), intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_ofReal, pathResidue]
  have e1 : formH (b ![x, 0, 0]) (pathDeriv (fun x => b ![x, 0, 0]) x) = logDeriv b ![x, 0, 0] 0 0 := by
    simp only [formH, pathDeriv_axis hb]; rfl
  have e2 : formH (k * g ![x, 0, 0]) (pathDeriv (fun x => k * g ![x, 0, 0]) x) = logDeriv g ![x, 0, 0] 0 0 := by
    rw [← hl]
    simp only [formH, pathDeriv_axis (β := fun q => k * g q) hkg]; rfl
  rw [e1, e2, pathDeriv_axis (β := fun q => k * g q) hkg, pathDeriv_axis (β := fun q => k * g q) hkg, Complex.real_smul]
  push_cast; ring

end QOU.HyperbolicVolume.Neumann
