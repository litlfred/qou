import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff

/-!
# The limit of the 2-form at a curve

Archimedean step: T3 tendsto_turnField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The point `e^{iθ/2}` of the circle. -/
noncomputable def halfCircle (θ : ℝ) : Circle := Circle.exp (θ / 2)

theorem coe_halfCircle (θ : ℝ) : (halfCircle θ : ℂ) = halfTurn θ := Circle.coe_exp _

theorem continuous_halfCircle : Continuous fun θ => (halfCircle θ : ℂ) := by
  simp only [coe_halfCircle]; exact continuous_halfTurn

/-- Polar coordinates around the axis. -/
theorem polar_axis (x : ℝ) {r : ℝ} (hr : 0 < r) (θ : ℝ) : axisSq ![x, r * Real.cos θ, r * Real.sin θ] = r ^ 2 ∧
    (halfCircle θ : ℂ) ^ 2 * ‖axisCoord ![x, r * Real.cos θ, r * Real.sin θ]‖ = axisCoord ![x, r * Real.cos θ, r * Real.sin θ] := by
  have h1 : axisSq ![x, r * Real.cos θ, r * Real.sin θ] = r ^ 2 := by
    show (r * Real.cos θ) ^ 2 + (r * Real.sin θ) ^ 2 = r ^ 2
    linear_combination r ^ 2 * Real.cos_sq_add_sin_sq θ
  refine ⟨h1, ?_⟩
  rw [norm_axisCoord, h1, Real.sqrt_sq hr.le, coe_halfCircle, halfTurn, ← Complex.exp_nat_mul, axisCoord_apply]
  show _ = ((r * Real.cos θ : ℝ) : ℂ) + Complex.I * ((r * Real.sin θ : ℝ) : ℂ)
  rw [show ((2 : ℕ) : ℂ) * (((θ / 2 : ℝ) : ℂ) * Complex.I) = θ * Complex.I by push_cast; ring, Complex.exp_mul_I]
  push_cast; ring

/-- The radial component of the field. -/
theorem radial_turnField (ψ : ℝ → ℝ) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (u : Circle) (x : ℝ) {r : ℝ} (hr : 0 < r) (θ : ℝ) {y : Fin 3 → ℝ}
    (hy : y = ![x, r * Real.cos θ, r * Real.sin θ]) :
    (r : ℂ) * (turnField ψ k b g (angleForm y) u y 1 * Real.cos θ + turnField ψ k b g (angleForm y) u y 2 * Real.sin θ) =
      r * (turnRest ψ k b g u 2 0 y * Real.cos θ + turnRest ψ k b g u 0 1 y * Real.sin θ) - turnPart ψ k b g u 0 y := by
  have h0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have h1 : angleForm y 0 = 0 := rfl
  have h2 : angleForm y 1 = -(Real.sin θ / r) := by
    show -y 2 / axisSq y = _
    rw [hy, (polar_axis x hr θ).1]; show -(r * Real.sin θ) / r ^ 2 = _
    rw [neg_div, pow_two, mul_div_mul_left _ _ hr.ne']
  have h3 : angleForm y 2 = Real.cos θ / r := by
    show y 1 / axisSq y = _
    rw [hy, (polar_axis x hr θ).1]; show (r * Real.cos θ) / r ^ 2 = _
    rw [pow_two, mul_div_mul_left _ _ hr.ne']
  have h4 : (Real.cos θ : ℂ) ^ 2 + (Real.sin θ : ℂ) ^ 2 = 1 := by exact_mod_cast Real.cos_sq_add_sin_sq θ
  have h5 : (r : ℂ) * (r : ℂ)⁻¹ = 1 := mul_inv_cancel₀ h0
  show (r : ℂ) * (turnCoeff ψ k b g (angleForm y) u 2 0 y * _ + turnCoeff ψ k b g (angleForm y) u 0 1 y * _) = _
  simp only [turnCoeff, h1, h2, h3]
  push_cast at h4 ⊢
  simp only [div_eq_mul_inv]
  linear_combination (-(turnPart ψ k b g u 0 y) * (Complex.cos θ ^ 2 + Complex.sin θ ^ 2)) * h5 - turnPart ψ k b g u 0 y * h4

theorem continuousAt_tri {X R : Type*} [TopologicalSpace X] [CommRing R] [TopologicalSpace R] [IsTopologicalRing R] {a b c : X → Fin 3 → R} {x : X}
    (ha : ∀ i, ContinuousAt (fun y => a y i) x) (hb : ∀ i, ContinuousAt (fun y => b y i) x) (hc : ∀ i, ContinuousAt (fun y => c y i) x) :
    ContinuousAt (fun y => tri (a y) (b y) (c y)) x :=
  (((ha 0).mul (((hb 1).mul (hc 2)).sub ((hb 2).mul (hc 1)))).sub ((hb 0).mul (((ha 1).mul (hc 2)).sub ((ha 2).mul (hc 1))))).add
    ((hc 0).mul (((ha 1).mul (hb 2)).sub ((ha 2).mul (hb 1))))

theorem continuousAt_pairVec {X : Type*} [TopologicalSpace X] {a b : X → ℂ} {x : X} (ha : ContinuousAt a x) (hb : ContinuousAt b x) (i : Fin 4) :
    ContinuousAt (fun y => pairVec (a y) (b y) i) x := by
  fin_cases i
  exacts [Complex.continuous_re.continuousAt.comp ha, Complex.continuous_im.continuousAt.comp ha,
    Complex.continuous_re.continuousAt.comp hb, Complex.continuous_im.continuousAt.comp hb]

theorem continuousAt_tail {X : Type*} [TopologicalSpace X] {a : X → Fin 4 → ℝ} {x : X} (ha : ∀ i, ContinuousAt (fun y => a y i) x) (i : Fin 3) :
    ContinuousAt (fun y => tail (a y) i) x := by
  fin_cases i
  exacts [ha 1, ha 2, ha 3]

/-- Both parts are continuous. -/
theorem continuousAt_turn {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C} {y : Fin 3 → ℝ} (θ : ℝ)
    (hb : ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hg : ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) y)
    (hkg : ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y) :
    (∀ m, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => turnPart ψ k b g (halfCircle z.2) m z.1) (y, θ)) ∧
      ∀ m l, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => turnRest ψ k b g (halfCircle z.2) m l z.1) (y, θ) := by
  have f1 : ContinuousAt (Prod.fst : (Fin 3 → ℝ) × ℝ → _) (y, θ) := continuous_fst.continuousAt
  have hc : ∀ {f : (Fin 3 → ℝ) → ℂ}, ContinuousAt f y → ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => f z.1) (y, θ) := fun h =>
    ContinuousAt.comp_of_eq h f1 rfl
  have lb : ∀ m i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => logDeriv b z.1 m i) (y, θ) := fun m i => hc (contDiffAt_logDeriv hb m i).continuousAt
  have lg : ∀ m i, ContinuousAt (fun z : (Fin 3 → ℝ) × ℝ => logDeriv g z.1 m i) (y, θ) := fun m i => hc (contDiffAt_logDeriv hg m i).continuousAt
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

/-- **The limit.** -/
theorem tendsto_turnField {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C} {x : ℝ} (θ : ℝ)
    (hb : ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) ![x, 0, 0]) (hg : ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) ![x, 0, 0])
    (hkg : ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) ![x, 0, 0]) :
    Tendsto (fun r : ℝ => (r : ℂ) * (turnField ψ k b g (angleForm ![x, r * Real.cos θ, r * Real.sin θ]) (halfCircle θ)
      ![x, r * Real.cos θ, r * Real.sin θ] 1 * Real.cos θ + turnField ψ k b g (angleForm ![x, r * Real.cos θ, r * Real.sin θ]) (halfCircle θ)
        ![x, r * Real.cos θ, r * Real.sin θ] 2 * Real.sin θ)) (𝓝[>] 0) (𝓝 (-turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0])) := by
  obtain ⟨h1, h2⟩ := continuousAt_turn hψ k θ hb hg hkg
  have h3 : Tendsto (fun r : ℝ => ((![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ), θ)) (𝓝[>] 0) (𝓝 (![x, 0, 0], θ)) := by
    have h4 : Continuous fun r : ℝ => ((![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ), θ) :=
      (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop).prodMk continuous_const
    have h5 := h4.tendsto 0
    simp only [zero_mul] at h5
    exact h5.mono_left nhdsWithin_le_nhds
  have h4 : Tendsto (fun r : ℝ => (r : ℂ)) (𝓝[>] 0) (𝓝 0) := by
    have := Complex.continuous_ofReal.tendsto 0
    rw [Complex.ofReal_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h6 := (h4.mul ((((h2 2 0).tendsto.comp h3).mul_const (Real.cos θ : ℂ)).add (((h2 0 1).tendsto.comp h3).mul_const (Real.sin θ : ℂ)))).sub
    ((h1 0).tendsto.comp h3)
  rw [zero_mul, zero_sub] at h6
  refine h6.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with r hr
  exact (radial_turnField ψ k b g (halfCircle θ) x hr θ rfl).symm

end QOU.HyperbolicVolume.Neumann
