import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.D1k
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import BraidKnotOctonion.KZLocalMonodromyAlgebraOf

/-!
# Local monodromy for any residues, step 1: the coefficients near the collision

`QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` proves the local monodromy of the KZ
holonomy at the collision `z₀ = z₁` for the permutation residues `ρ(s_ab) − c`. This chain
restates it for any residue family `Ω` with the 4T relations, permuted by a representation `P`
(`kzBraidRepOf`). The steps that do not see the residues (the half-turn chart, `aSp`, the
geometric series) are used from that chain unchanged.

Along the half-turn the KZ coefficient is `iπ M(u)` with
`M(u) = 2κ Ω₀₁ + 2κ Σ_k (u/(u + a_k) Ω₀ₖ + u/(u − a_k) Ω₁ₖ)`, a power series `Σ Mₙ uⁿ` on
`|u| < 3` with `‖Mₙ‖ ≤ C 3⁻ⁿ` (`norm_Mc_le`) and `M₀ = 2κ Ω₀₁`.

Archimedean step: T2 Cb_nonneg
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

/-- The power-series coefficients of `M(u)`, `McGenOf` at `b k = a_k⁻¹`. -/
noncomputable def Mc : ℕ → A := McGenOf Ω κ (fun k => (aSp k)⁻¹)

/-- The coefficient as a function. -/
noncomputable def Xf (u : ℂ) : A :=
  (2 * κ) • Ω 0 1 + ∑ k : Fin m, (2 * κ) •
    ((u / (u + aSp k)) • Ω 0 (spec k) + (u / (u - aSp k)) • Ω 1 (spec k))

/-- The constant `C` of the geometric bound. -/
noncomputable def Cb : ℝ :=
  ∑ k : Fin m, ‖2 * κ‖ * (‖Ω 0 (spec k)‖ + ‖Ω 1 (spec k)‖)

lemma Cb_nonneg : 0 ≤ Cb Ω κ := by unfold Cb; positivity

/-- The normalised formal solution `H(u) = Σ Hₖ uᵏ`, `H₀ = 1`, of `u H' + H M₀ = M H`. -/
noncomputable def Hc (hNR : NonResonant (Mc Ω κ 0)) : ℕ → A := formalSol (Mc Ω κ) hNR

end KZHolonomy.LocalMonodromyOf
