import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine.DHHeightFixingLinearIsom
import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# `HyperbolicIsometryAffine`, step 4 of 5: `dH_dilation`

Split from `QOU.Transcendental.MassTheory.HyperbolicIsometryAffine` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_dilation
-/


namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric


/-- **Dilations preserve the hyperbolic distance.**  DERIVED via the reciprocal
dilation as the mutual inverse: `s⁻¹·(s·x) = x`. -/
theorem dH_dilation {s : ℝ} (hs : 0 < s) (x y : E) :
    dH (s • x) (s • y) = dH x y := by
  have hs' : 0 < s⁻¹ := inv_pos.mpr hs
  refine dH_eq_of_leftInverse (dilationIsom hs) (dilationIsom hs') ?_ x y
  intro p
  show s⁻¹ • (s • p) = p
  rw [smul_smul, inv_mul_cancel₀ (ne_of_gt hs), one_smul]

/-! ### Horizontal translations `p ↦ p + b` (`b_z = 0`) -/

/-- **The conformal height-scaling data of a horizontal translation** `p ↦ p + b`
with `b_z = 0`.  The derivative is the identity (`lam ≡ 1`), and the height is
unchanged: `(p + b)_z = p_z + b_z = p_z`. -/
noncomputable def horizTranslationIsom {b : E} (hb : b 2 = 0) :
    IsDHIsometry (fun p : E => p + b) where
  Dφ := fun _ => ContinuousLinearMap.id ℝ E
  lam := fun _ => (1 : ℝ)
  hderiv := fun p _ => (hasFDerivAt_id p).add_const b
  hlam := fun _ _ => one_pos
  hconf := by
    intro _ _ v
    rw [ContinuousLinearMap.id_apply, one_mul]
  hheight := by
    intro p _
    show (p + b) 2 = 1 * (p 2)
    rw [PiLp.add_apply, hb, add_zero, one_mul]


end QOU.Archimedean
