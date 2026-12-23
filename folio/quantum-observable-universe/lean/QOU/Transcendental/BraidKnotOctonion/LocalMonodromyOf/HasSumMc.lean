import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.BoundedOnHc

/-!
# Local monodromy for any residues, step 2: `M(u) = Σ Mₙ uⁿ` for `|u| < 3`

Archimedean step: T2 hasSum_Mc
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

open KZHolonomy.LocalMonodromy (hasSum_geom_plus hasSum_geom_minus) in
lemma hasSum_Mc (u : ℂ) (hu : ‖u‖ < 3) :
    HasSum (fun n => u ^ n • Mc Ω κ n) (Xf Ω κ u) := by
  rw [← hasSum_nat_add_iff' 1]
  simp only [Finset.range_one, Finset.sum_singleton, pow_zero, one_smul, Mc, McGenOf, Xf,
    add_sub_cancel_left]
  simp only [Finset.smul_sum]
  refine hasSum_sum fun k _ => ?_
  have hua : ‖u * (aSp k)⁻¹‖ < 1 := by
    rw [norm_mul]
    calc ‖u‖ * ‖(aSp k)⁻¹‖ ≤ ‖u‖ * (1 / 3) := by gcongr; exact norm_inv_aSp_le k
      _ < 1 := by linarith
  have h1 := (hasSum_geom_plus (aSp k) u (aSp_ne_zero k) hua).smul_const (Ω 0 (spec k))
  have h2 := (hasSum_geom_minus (aSp k) u (aSp_ne_zero k) hua).smul_const (Ω 1 (spec k))
  convert (h1.add h2).const_smul (2 * κ) using 1
  funext n
  simp only [smul_sub, smul_smul, smul_add]
  match_scalars <;> ring

end KZHolonomy.LocalMonodromyOf
