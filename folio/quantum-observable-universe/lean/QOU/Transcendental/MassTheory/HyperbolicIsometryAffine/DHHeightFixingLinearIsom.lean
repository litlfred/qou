import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine.HeightFixingSymm
import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# `HyperbolicIsometryAffine`, step 3 of 5: `dH_heightFixingLinearIsom`

Split from `QOU.Transcendental.MassTheory.HyperbolicIsometryAffine` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_heightFixingLinearIsom
-/


namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric


/-- **Horizontal rotations preserve the hyperbolic distance.**  A height-fixing
linear isometry `L` (a horizontal rotation, or the vertical reflection) is a
`dH`-isometry, and `L.symm` is a height-fixing linear isometry inverse to it, so
`dH (L x) (L y) = dH x y`. -/
theorem dH_heightFixingLinearIsom (L : E ≃ₗᵢ[ℝ] E) (hL : ∀ p : E, (L p) 2 = p 2)
    (x y : E) : dH (L x) (L y) = dH x y :=
  dH_eq_of_leftInverse (heightFixingLinearIsom L hL)
    (heightFixingLinearIsom L.symm (heightFixing_symm L hL))
    (fun p => L.symm_apply_apply p) x y

/-! ### Dilations `p ↦ s·p` (`s > 0`) -/

/-- **The conformal height-scaling data of a dilation** `p ↦ s·p` (`s > 0`).  The
derivative is the scalar map `v ↦ s·v`, scaling every norm by `s`; and the height
scales by the SAME `s`: `(s·p)_z = s·p_z`. -/
noncomputable def dilationIsom {s : ℝ} (hs : 0 < s) :
    IsDHIsometry (fun p : E => s • p) where
  Dφ := fun _ => s • ContinuousLinearMap.id ℝ E
  lam := fun _ => s
  hderiv := fun p _ => (hasFDerivAt_id p).const_smul s
  hlam := fun _ _ => hs
  hconf := by
    intro _ _ v
    rw [ContinuousLinearMap.smul_apply, ContinuousLinearMap.id_apply, norm_smul,
      Real.norm_eq_abs, abs_of_pos hs]
  hheight := by
    intro p _
    show (s • p) 2 = s * (p 2)
    rw [PiLp.smul_apply, smul_eq_mul]


end QOU.Archimedean
