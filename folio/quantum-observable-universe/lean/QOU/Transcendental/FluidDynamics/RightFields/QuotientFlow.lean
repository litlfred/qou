import QOU.Core.Sl2FrameCalculus
import QOU.Transcendental.FluidDynamics.RightFields.RightField
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The fibre-rotation flow on the quotient `Γ\\PSL₂(ℝ)`

Let `X, Y, V` be elements of a normed `ℝ`-algebra `𝔸` with `[X, Y] = V`, `[X, V] = Y`, `[Y, V] = −X`
(for `𝔸 = M₂(ℝ)`: `QOU.FluidDynamics.BeltramiSteadyEuler.sl2_brackets`). They give a frame on the
smooth `Γ`-invariant functions (`quotientFrame`), so the whole calculus of
`QOU.Core.Sl2FrameCalculus` holds on the quotient: the vector fields are `L3 (smoothInv h)`, and
connection, curvature, curl, divergence, Hodge Laplacian and deformation operator are operators on
all of them. `quotient_flow` is item 3 of `prop:reeb-beltrami-regular-flow` on the quotient.

Archimedean step: T3 quotient_flow   the exponential solves `a' = κ a`
-/

namespace QOU.FluidDynamics.RightFields

open QOU.FluidDynamics.BeltramiSteadyEuler QOU.FluidDynamics.BeltramiSteadyEuler.L3

noncomputable section

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] {U Γ : Set 𝔸}

/-- The left-invariant fields `X, Y, V` as a frame on the functions of the quotient. -/
def quotientFrame (h : IsActionDomain U Γ) {X Y V : 𝔸} (hXY : X * Y - Y * X = V)
    (hXV : X * V - V * X = Y) (hYV : Y * V - V * Y = -X) : Sl2Frame (smoothInv h) where
  X := (rightField h X).restrictScalars ℤ
  Y := (rightField h Y).restrictScalars ℤ
  V := (rightField h V).restrictScalars ℤ
  XY f := (rightField_comm h X Y f).trans (by rw [hXY]; rfl)
  XV f := (rightField_comm h X V f).trans (by rw [hXV]; rfl)
  YV f := (rightField_comm h Y V f).trans (Subtype.ext <| funext fun m => by
    rw [hYV]
    change fderiv ℝ (ext0 f.1) m (m * -X) = -fderiv ℝ (ext0 f.1) m (m * X)
    rw [mul_neg, map_neg])

/-- The three rates `0`, `−s²`, `−s²/2`. -/
def rate (s : ℝ) : Fin 3 → ℝ
  | 0 => 0
  | 1 => -s ^ 2
  | 2 => -(s ^ 2 / 2)

/-- **The flow on the quotient.** For `s ≠ 0`, `ν`, `a₀`, a constant pressure `p` and each of the three
viscous operators, `u(t) = a₀ e^{ν κ t} V` is divergence-free on the quotient and solves the
Navier–Stokes equations, where `κ` is the rate of the operator. -/
theorem quotient_flow (h : IsActionDomain U Γ) {X Y V : 𝔸} (hXY : X * Y - Y * X = V)
    (hXV : X * V - V * X = Y) (hYV : Y * V - V * Y = -X) {s : ℝ} (hs : s ≠ 0) (ν a₀ p t : ℝ)
    (i : Fin 3) :
    let F := quotientFrame h hXY hXV hYV
    let c := algebraMap ℝ (smoothInv h)
    let a := fun τ : ℝ => a₀ * Real.exp (ν * rate s i * τ)
    F.divF (c s) (smul (c (a t)) eV) = 0 ∧
      F.nsResidual (c s) (c ν) (F.viscous (c s) i) (smul (c (a t)) eV) (smul (c (deriv a t)) eV)
        (c p) = ⟨0, 0, 0⟩ := by
  intro F c a
  have hc : ∀ r, F.IsConst (c r) := fun r =>
    ⟨(rightField h X).map_algebraMap r, (rightField h Y).map_algebraMap r,
      (rightField h V).map_algebraMap r⟩
  have hsu : IsUnit (c s) := (isUnit_iff_ne_zero.2 hs).map c
  have h2 : IsUnit (2 : smoothInv h) := by
    have := (isUnit_iff_ne_zero.2 (two_ne_zero (α := ℝ))).map c
    rwa [map_ofNat] at this
  have ha : deriv a t = ν * rate s i * a t := by
    have hd := ((hasDerivAt_id t).const_mul (ν * rate s i)).exp.const_mul a₀
    simp only [id, mul_one] at hd
    exact hd.deriv.trans (by ring)
  have hr : c (rate s i) = Sl2Frame.viscousRate (c s) i := by
    match i with
    | 0 => exact RingHom.map_zero c
    | 1 => exact (RingHom.map_neg c _).trans (congrArg Neg.neg (RingHom.map_pow c s 2))
    | 2 =>
      refine (RingHom.map_neg c _).trans (congrArg Neg.neg (h2.mul_right_cancel ?_))
      rw [mul_assoc, Ring.inverse_mul_cancel _ h2, mul_one, ← RingHom.map_pow]
      have e2 : c 2 = 2 := map_ofNat c 2
      rw [← e2, ← RingHom.map_mul, div_mul_cancel₀ _ (two_ne_zero (α := ℝ))]
  refine F.nsResidual_V (hc s) hsu h2 i (hc _) (hc p) ?_
  rw [ha, map_mul, map_mul, hr]

end

end QOU.FluidDynamics.RightFields
