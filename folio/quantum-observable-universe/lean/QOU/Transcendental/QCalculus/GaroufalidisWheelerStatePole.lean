import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.ThetaPrimeS
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.StatePole

/-!
# The pole of the state integral and the constant term of the bilinear combination

-- Ref: [garoufalidis-wheeler-modular] §5.5, eq. (250); [garoufalidis-kashaev-evaluation].

With `z = ζ b` and `τ = b²`, the residue of the state integral at `w = 0` is

`2π N'(0) = κ(b) Λ(z, τ)`, `Λ(z, τ) = (E₁(q) − τ⁻¹ E₁(q̃))/2 − z/τ`,

and `Λ` is also the constant term of the combination `J` of Theorem 1.7(b):
`J = t⁻¹ t̃⁻¹ (Ã B − τ⁻¹ B̃ A + Λ Ã A)`.

*Why.* The logarithmic derivative of `(qx; q)_∞` at `x = 1` is `−Σ qʲ/(1 − qʲ)`, which is `E₁` up to
an affine change; this gives the residue. In `J` the series `E₁` occurs in the same combination, and
the rest is `θ'/θ`, whose `S`-transformation is affine in `z`.

Archimedean step: T1 bilinearJ_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- **The bilinear combination, with its constant term.** -/
theorem bilinearJ_eq {z τ : ℂ} (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    bilinearJ z τ = (e z)⁻¹ * (e (z / τ))⁻¹ *
      (gA (e (-1 / τ)) (e (z / τ))⁻¹ * gB (e τ) (e z)⁻¹ -
        τ⁻¹ * (gB (e (-1 / τ)) (e (z / τ))⁻¹ * gA (e τ) (e z)⁻¹) +
        lam z τ * (gA (e (-1 / τ)) (e (z / τ))⁻¹ * gA (e τ) (e z)⁻¹)) := by
  have hτ' : 0 < (-1 / τ).im := by
    have h0 : τ ≠ 0 := by rintro rfl; simp at hτ
    rw [neg_div, neg_im, one_div, inv_im, neg_div, neg_neg]
    exact div_pos hτ (normSq_pos.2 h0)
  have h := thetaPrime_S hτ hz
  rw [bilinearJ, g00_eq, g00_eq, g01_eq hτ, g01_eq hτ', lam]
  simp only [gL, h]
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
