import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Module.LinearMap
import QOU.Core.ArnoldFormLinear

/-!
# Bridge: bundled Arnold sums are the Core Arnold-class forms

The KZ form `kzForm` (`KZForm`), the `n`-body form `nbodyForm` (`BridgeAStokesNBody`) and the
colour ⊗ flavour form (`BridgeAColourSplit`) are bundled as continuous `ℝ`-linear maps
`(Fin n → ℂ) →L[ℝ] A`, because the derivative API of flat transport needs them. Each is a sum
`Σ_{a,b} c_ab • P_ab.smulRight M_ab` where `P_ab` is the form `u ↦ u_a - u_b`.

This module holds the one bridge between that bundling and the algebra:
`coe_arnoldSum` says the underlying `ℝ`-linear map of such a sum is
`QOU.Core.ArnoldFormLinear.form c M`, the Arnold-class form defined over a commutative ring in
Core. Every identity about these forms (evaluation, the P3 → KZ rescaling, the colour ⊗ flavour
split, the real/imaginary decomposition) is proved in Core; the bundled statements are this
bridge followed by a Core lemma.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KZHolonomy

variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **Bridge** (bundled ↔ algebraic). If each `P_ab` is, as a linear map, `u ↦ u_a - u_b`, then
the underlying `ℝ`-linear map of the bundled sum `Σ_{a,b} c_ab • P_ab.smulRight M_ab` is the
Core Arnold-class form `form c M`. -/
theorem coe_arnoldSum (P : Fin n → Fin n → (Fin n → ℂ) →L[ℝ] ℂ)
    (hP : ∀ a b, (P a b : (Fin n → ℂ) →ₗ[ℝ] ℂ) = QOU.Core.ArnoldFormLinear.pairDiff a b)
    (c : Fin n → Fin n → ℂ) (M : Fin n → Fin n → A) :
    ((∑ a, ∑ b, c a b • (P a b).smulRight (M a b) : (Fin n → ℂ) →L[ℝ] A) :
      (Fin n → ℂ) →ₗ[ℝ] A) = QOU.Core.ArnoldFormLinear.form c M := by
  refine LinearMap.ext fun u => ?_
  rw [QOU.Core.ArnoldFormLinear.form_apply]
  simp only [ContinuousLinearMap.coe_coe, ContinuousLinearMap.coe_sum', Finset.sum_apply,
    ContinuousLinearMap.coe_smul', Pi.smul_apply, ContinuousLinearMap.smulRight_apply, smul_smul]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [← ContinuousLinearMap.coe_coe (P a b), hP, QOU.Core.ArnoldFormLinear.pairDiff_apply]

end QOU.Mass.KZHolonomy
