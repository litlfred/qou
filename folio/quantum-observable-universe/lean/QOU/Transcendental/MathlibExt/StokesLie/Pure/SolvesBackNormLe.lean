import QOU.Transcendental.MathlibExt.StokesLie.Pure.TendstoPowMulSpiralProd

/-!
# Solutions of a pure equation on a sector: `Solves.back_norm_le`

A step of `Pure`.

Archimedean step: T2 Solves.back_norm_le
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem Solves.back_norm_le {q : ℂˣ} {U : Set ℂˣ} (hU : Inv q U) {d : ℤ} {B : E ≃L[ℂ] E}
    {X : ℂˣ → E} (h : Solves q U d B.toLinearEquiv X) {z : ℂˣ} (hz : z ∈ U) (m : ℕ) :
    ‖X (back q m z)‖ ≤ ‖(B.symm : E →L[ℂ] E)‖ ^ m * spiralProd q z m ^ d * ‖X z‖ := by
  induction m with
  | zero => simp [back_zero, spiralProd]
  | succ m ih =>
    have h1 := h (back q (m + 1) z) (hU.back hz _) (by rw [back_succ]; exact hU.back hz _)
    rw [back_succ] at h1
    set w := back q (m + 1) z
    have hw : 0 < ‖(w : ℂ)‖ := norm_pos_iff.2 w.ne_zero
    have h2 : X w = ((w ^ d : ℂˣ) : ℂ) • B.symm (X (back q m z)) := by
      rw [h1, map_smul, show B.symm (B.toLinearEquiv (X w)) = X w from B.symm_apply_apply _,
        smul_smul, ← Units.val_mul, ← zpow_add]
      simp
    calc ‖X w‖ = ‖(w : ℂ)‖ ^ d * ‖(B.symm : E →L[ℂ] E) (X (back q m z))‖ := by
          rw [h2, norm_smul, Units.val_zpow_eq_zpow_val, norm_zpow]; rfl
      _ ≤ ‖(w : ℂ)‖ ^ d * (‖(B.symm : E →L[ℂ] E)‖ *
            (‖(B.symm : E →L[ℂ] E)‖ ^ m * spiralProd q z m ^ d * ‖X z‖)) := by
          gcongr
          exact (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr)
      _ = _ := by rw [spiralProd_succ, mul_zpow]; ring

end MathlibExt.StokesLie
