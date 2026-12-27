import QOU.Transcendental.MathlibExt.StokesLie.Pure.SolvesBackNormLe

/-!
# Solutions of a pure equation on a sector: `Solves.norm_le_back`

A step of `Pure`.

Archimedean step: T2 Solves.norm_le_back
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem Solves.norm_le_back {q : ℂˣ} {U : Set ℂˣ} (hU : Inv q U) {d : ℤ} {B : E ≃L[ℂ] E}
    {X : ℂˣ → E} (h : Solves q U d B.toLinearEquiv X) {z : ℂˣ} (hz : z ∈ U) (m : ℕ) :
    ‖X z‖ * spiralProd q z m ^ d ≤ ‖(B : E →L[ℂ] E)‖ ^ m * ‖X (back q m z)‖ := by
  induction m with
  | zero => simp [back_zero, spiralProd]
  | succ m ih =>
    have h1 := h (back q (m + 1) z) (hU.back hz _) (by rw [back_succ]; exact hU.back hz _)
    rw [back_succ] at h1
    set w := back q (m + 1) z
    have hw : 0 < ‖(w : ℂ)‖ := norm_pos_iff.2 w.ne_zero
    have h2 : ‖X (back q m z)‖ * ‖(w : ℂ)‖ ^ d ≤ ‖(B : E →L[ℂ] E)‖ * ‖X w‖ := by
      rw [h1, norm_smul, Units.val_zpow_eq_zpow_val, norm_zpow, mul_right_comm, ← zpow_add₀ hw.ne',
        neg_add_cancel, zpow_zero, one_mul]
      exact ContinuousLinearMap.le_opNorm (B : E →L[ℂ] E) _
    calc ‖X z‖ * spiralProd q z (m + 1) ^ d
        = (‖X z‖ * spiralProd q z m ^ d) * ‖(w : ℂ)‖ ^ d := by
          rw [spiralProd_succ, mul_zpow]; ring
      _ ≤ (‖(B : E →L[ℂ] E)‖ ^ m * ‖X (back q m z)‖) * ‖(w : ℂ)‖ ^ d := by gcongr
      _ = ‖(B : E →L[ℂ] E)‖ ^ m * (‖X (back q m z)‖ * ‖(w : ℂ)‖ ^ d) := by ring
      _ ≤ ‖(B : E →L[ℂ] E)‖ ^ m * (‖(B : E →L[ℂ] E)‖ * ‖X w‖) := by gcongr
      _ = _ := by ring

end MathlibExt.StokesLie
