import QOU.Transcendental.HyperbolicVolume.ThickThin.DevEq
import QOU.Transcendental.HyperbolicVolume.Cusped.LiftBHypVec
import QOU.Transcendental.HyperbolicVolume.Straightening.HypSmulH

/-!
# The scale of a parabolic element at its ideal point

Archimedean step: T3 dev_of_parScale
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- `k` is the scale at the ideal point `b` of a parabolic element `φ γ`: it is conjugate by `h` to the translation
by `β`, and `h` moves the vector of `∞`, times `|β|`, to `k` times the vector of `b`. -/
def ParScale {Γ : Type*} [Group Γ] (φ : Γ →* SL2) (b : Option ℂ) (γ : Γ) (h : SL2) (β : ℂ) (k : ℝ) : Prop :=
  0 < k ∧ β ≠ 0 ∧ h⁻¹ * φ γ * h = Tm β ∧ k • liftB b = ‖β‖ • hermAct (ent h) (liftB none)

/-- **The deviation of a parabolic element** at `y` is the square of its scale times the product with `y`. -/
theorem dev_of_parScale {Γ : Type*} [Group Γ] {φ : Γ →* SL2} {b : Option ℂ} {γ : Γ} {h : SL2} {β : ℂ} {k : ℝ}
    (H : ParScale φ b γ h β k) (y : H3) : dev (φ γ) y = (k * (2 * Bf (liftB b) (hypVec y))) ^ 2 := by
  obtain ⟨-, -, e, hk⟩ := H
  have hy : y = smulH h (smulH h⁻¹ y) := by rw [← smulH_mul, mul_inv_cancel, smulH_one]
  set x := smulH h⁻¹ y
  have ht := x.pos
  have h1 : dev (φ γ) y = ‖β‖ ^ 2 / x.t ^ 2 := by
    have := dev_smulH h⁻¹ (φ γ) y
    rw [inv_inv, e] at this
    rw [← this, dev_eq]; simp [Tm, ent_mkSL]; rfl
  have h2 : k * (2 * Bf (liftB b) (hypVec y)) = ‖β‖ / x.t := by
    have e1 : k * Bf (liftB b) (hypVec y) = ‖β‖ * Bf (liftB none) (hypVec x) := by
      have := congrArg (fun X => Bf X (hypVec y)) hk
      have s : ∀ (r : ℝ) (X Y : ℝ × ℂ × ℝ), Bf (r • X) Y = r * Bf X Y := fun r X Y => by
        simp only [Bf, Prod.smul_fst, Prod.smul_snd, Complex.smul_re, Complex.smul_im, smul_eq_mul]; ring
      simp only [s] at this
      rw [this, hy, hyp_smulH, Bf_hermAct]
    have e2 := two_mul_Bf_liftB none x
    simp only at e2
    calc _ = 2 * (k * Bf (liftB b) (hypVec y)) := by ring
      _ = ‖β‖ * (2 * Bf (liftB none) (hypVec x)) := by rw [e1]; ring
      _ = _ := by rw [e2, mul_one_div]
  rw [h1, h2, div_pow]

end QOU.HyperbolicVolume
