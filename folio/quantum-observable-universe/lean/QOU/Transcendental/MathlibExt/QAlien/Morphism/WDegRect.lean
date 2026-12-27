import QOU.Transcendental.MathlibExt.QAlien.Morphism.RaisingEqZero

/-!
# Morphisms respect the filtration by the slopes: `w_deg_rect`

A step of `Morphism`.

Archimedean step: T1 w_deg_rect
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- The part which lowers the slope by `δ` commutes with `c^μ` up to `c^δ`. -/
theorem w_deg_rect (c : ℂ) (hc : c ≠ 0) (δ : ℤ) (X : A.E →L[ℂ] B.E) :
    (deg A.σ B.σ δ X).comp (A.σ.w c) = c ^ δ • (B.σ.w c).comp (deg A.σ B.σ δ X) := by
  refine ext_blk A.σ B.σ fun μ ν x => ?_
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.smul_apply, map_smul, P_dg, dg_P,
    blk_deg]
  split_ifs with h
  · rw [h, smul_smul, add_comm μ, zpow_add₀ hc]
  · simp

end QModule

end MathlibExt.QAlien
