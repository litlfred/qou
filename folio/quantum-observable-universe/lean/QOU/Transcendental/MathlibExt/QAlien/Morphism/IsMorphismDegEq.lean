import QOU.Transcendental.MathlibExt.QAlien.Morphism.WDegRect

/-!
# Morphisms respect the filtration by the slopes: `IsMorphism.deg_eq`

A step of `Morphism`.

Archimedean step: T1 IsMorphism.deg_eq
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- If `f` raises the slope by at most `-δ`, then the part of the morphism equation which lowers
the slope by `δ` contains only the graded modules. -/
theorem IsMorphism.deg_eq {q : ℂ} {f : ℂ → A.E →L[ℂ] B.E} (hf : IsMorphism q A B f) (hq : q ≠ 0)
    {δ : ℤ} (hup : ∀ z, z ≠ 0 → Up A.σ B.σ δ (f z)) {z : ℂ} (hz : z ≠ 0) :
    z ^ δ • (deg A.σ B.σ δ (f (q * z))).comp A.G.1 = B.G.1.comp (deg A.σ B.σ δ (f z)) := by
  have h1 : (deg A.σ B.σ δ (f (q * z))).comp (A.gr z) =
      (B.gr z).comp (deg A.σ B.σ δ (f z)) := by
    have e1 := deg_comp (σ := A.σ) (τ := B.σ) (b := ContinuousLinearMap.id ℂ _)
      (gr_apply_P (A := A) z)
      (fun (_ : ℤ) (_ : B.E) => rfl) δ (f (q * z))
    have e2 := deg_comp (σ := A.σ) (τ := B.σ) (a := ContinuousLinearMap.id ℂ _)
      (fun (_ : ℤ) (_ : A.E) => rfl)
      (gr_apply_P (A := B) z) δ (f z)
    refine e1.symm.trans (Eq.trans ?_ e2)
    refine ext_blk A.σ B.σ fun μ ν x => ?_
    rw [blk_deg, blk_deg]
    split_ifs with h
    · have h2 := congrArg (B.σ.P μ) (DFunLike.congr_fun (hf.intertwine z hz) (A.σ.P ν x))
      have h3 := ((hup _ (mul_ne_zero hq hz)).comp (A.U_up z)) μ ν (by linarith) x
      have h4 := ((B.U_up z).comp (hup z hz)) μ ν (by linarith) x
      simp only [mat, ContinuousLinearMap.comp_apply, ContinuousLinearMap.add_apply, map_add]
        at h2 h3 h4
      rw [h3, h4, add_zero, add_zero] at h2
      exact h2
    · rfl
  have h5 : z ^ δ • (B.σ.w z).comp ((deg A.σ B.σ δ (f (q * z))).comp A.G.1) =
      (B.σ.w z).comp (B.G.1.comp (deg A.σ B.σ δ (f z))) := by
    have h6 := w_deg_rect z hz δ (f (q * z))
    have h7 := congrArg (fun X => X.comp A.G.1) h6
    exact h7.symm.trans h1
  ext x
  have h8 := congrArg (B.σ.w z⁻¹) (DFunLike.congr_fun h5 x)
  simpa only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply, map_smul,
    dg_dg _ (inv_zpow_mul_zpow hz)] using h8

end QModule

end MathlibExt.QAlien
