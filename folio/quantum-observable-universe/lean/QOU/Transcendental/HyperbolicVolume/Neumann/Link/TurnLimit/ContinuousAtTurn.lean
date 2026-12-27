import QOU.Transcendental.HyperbolicVolume.Neumann.LiftOfContDiff
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.ContinuousAtTail

/-!
# `continuousAt_turn`

Both parts are continuous.

Archimedean step: T1 continuousAt_turn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- Both parts are continuous. -/
theorem continuousAt_turn {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C} {y : Fin 3 → ℝ} (θ : ℝ)
    (hb : ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hg : ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) y)
    (hkg : ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y) :
    (∀ m, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => turnPart ψ k b g (halfCircle z.2) m z.1) (y, θ)) ∧
      ∀ m l, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => turnRest ψ k b g (halfCircle z.2) m l z.1) (y, θ) := by
  have f1 : ContinuousAt (Prod.fst : (Fin 3 → ℝ) × ℝ → _) (y, θ) := continuous_fst.continuousAt
  have hc : ∀ {f : (Fin 3 → ℝ) → ℂ}, ContinuousAt f y → ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => f z.1) (y, θ) := fun h =>
    ContinuousAt.comp_of_eq h f1 rfl
  have lb : ∀ m i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => logDeriv b z.1 m i) (y, θ) := fun m i => hc ((IsLift.of_contDiffAt hb).contDiffAt_logDeriv m i).continuousAt
  have lg : ∀ m i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => logDeriv g z.1 m i) (y, θ) := fun m i => hc ((IsLift.of_contDiffAt hg).contDiffAt_logDeriv m i).continuousAt
  have hu : ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => (halfCircle z.2 : ℂ)) (y, θ) := (continuous_halfCircle.comp continuous_snd).continuousAt
  have hu' : ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => star (halfCircle z.2 : ℂ)) (y, θ) := continuous_star.continuousAt.comp hu
  have ge : ∀ i j, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => (k * g z.1) i j) (y, θ) := fun i j => hc (hkg i j).continuousAt
  have gd : ∀ m i j, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => partialDeriv (fun q => k * g q) z.1 m i j) (y, θ) := fun m i j =>
    hc (((ContinuousLinearMap.apply ℝ ℂ (Pi.single m (1 : ℝ) : Fin 3 → ℝ)).continuous.continuousAt).comp
      ((hkg i j).fderiv_right (m := 1) (by norm_num)).continuousAt)
  have hX : ∀ i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => quat (k * g z.1 * rotation (halfCircle z.2)) i) (y, θ) := fun i => by
    simp only [quat_mul_rotation]
    exact continuousAt_pairVec ((ge 0 0).mul hu) ((ge 0 1).mul hu') i
  have hP : ∀ m i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => turnP (fun q => k * g q) z.1 (halfCircle z.2) m i) (y, θ) := fun m i =>
    continuousAt_pairVec ((gd m 0 0).mul hu) ((gd m 0 1).mul hu') i
  have hQ : ∀ i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => turnQ (k * g z.1) (halfCircle z.2) i) (y, θ) := fun i =>
    continuousAt_pairVec (continuousAt_const.mul ((ge 0 0).mul hu)) (continuousAt_const.mul ((ge 0 1).mul hu')) i
  have hψX := hψ.continuousAt.comp (hX 0)
  have ho : ∀ {f : (Fin 3 → ℝ) × ℝ → ℝ}, ContinuousAt f (y, θ) → ContinuousAt (fun z => (f z : ℂ)) (y, θ) := fun h =>
    Complex.continuous_ofReal.continuousAt.comp h
  constructor
  · intro m
    exact (continuousAt_const.mul ((lb m 0).sub (lg m 0))).add (continuousAt_const.mul (ho (hψX.mul
      (continuousAt_tri (continuousAt_tail hX) (continuousAt_tail (hP m)) (continuousAt_tail hQ)))))
  · intro m l
    have h : ∀ m l, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => tr (logDeriv b z.1 m) (logDeriv g z.1 l)) (y, θ) := fun m l =>
      ((continuousAt_const.mul ((lb m 0).mul (lg l 0))).add ((lb m 1).mul (lg l 2))).add ((lb m 2).mul (lg l 1))
    exact ((h m l).sub (h l m)).add (continuousAt_const.mul (ho (hψX.mul
      (continuousAt_tri (continuousAt_tail hX) (continuousAt_tail (hP m)) (continuousAt_tail (hP l))))))

end QOU.HyperbolicVolume.Neumann
