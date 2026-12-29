import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeRectReg
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.RectEq

/-!
# The degree integral of a map of a torus is a homotopy invariant: `degInt_eq_pull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `degInt_eq_pull`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']

section Homotopy

variable {a b : ℝ} {x : ℝ → E} {y : ℝ → E'} {Φ : ℝ × E × E' → E3} (hx : TorusLoop a x) (hy : TorusLoop b y) (hΦ : ContDiff ℝ 2 Φ)

include hx hy

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ E'] in
include hΦ in
/-- The degree integral of `Φ(τ, x(s), y(t))` as an integral of the pulled back form. -/
lemma degInt_eq_pull (τ : ℝ) : degInt a b (fun s t => Φ (τ, x s, y t)) =
    ∫ c, pull Φ (τ, x c.1, y c.2) (inU (deriv x c.1)) (inV (deriv y c.2)) ∂rectMeas a b := by
  rw [degInt, rect_eq]
  obtain ⟨B, hB⟩ := ae_rect_reg hx hy
  refine integral_congr_ae ?_
  filter_upwards [hB] with c hc
  have hd := (hΦ.differentiable two_ne_zero (τ, x c.1, y c.2)).hasFDerivAt
  have h1 : HasDerivAt (fun s => Φ (τ, x s, y c.2)) (fderiv ℝ Φ (τ, x c.1, y c.2) (inU (deriv x c.1))) c.1 :=
    HasFDerivAt.comp_hasDerivAt (l := Φ) (f := fun s => (τ, x s, y c.2)) c.1 hd
      ((hasDerivAt_const _ _).prodMk (hc.1.1.prodMk (hasDerivAt_const _ _)))
  have h2 : HasDerivAt (fun t => Φ (τ, x c.1, y t)) (fderiv ℝ Φ (τ, x c.1, y c.2) (inV (deriv y c.2))) c.2 :=
    HasFDerivAt.comp_hasDerivAt (l := Φ) (f := fun t => (τ, x c.1, y t)) c.2 hd
      ((hasDerivAt_const _ _).prodMk ((hasDerivAt_const _ _).prodMk hc.1.2))
  simp only [pull, h1.deriv, h2.deriv]

end Homotopy

end QOU.TripleLinking
