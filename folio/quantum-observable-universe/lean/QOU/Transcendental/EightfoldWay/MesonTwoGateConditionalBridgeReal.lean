/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.EightfoldWay.MesonKaonPionSchwingerBridge
import QOU.Transcendental.EightfoldWay.MesonKaonPionSchwingerBridge.MesonRatioSqGtStrongGtTwelve
import QOU.EightfoldWay.MesonH4StrandPairAndUvGate

/-!
# Factored Two-Gate `§3b-cond` Selection Surface for `m_K / m_π` (`qou-mkdv`)

Archimedean (`ℝ`) companion inside `QOU/Transcendental/` factoring `MesonKaonPionGMOREmBridgeClass`
into the exact two independent unforced selection gates identified by `MesonH4StrandPairAndUvGate`
(why `m_{K^\pm} / m_{\pi^\pm}` honestly remains `Selected` in `ACCURACY.md` Table 3.1a):

1. **`KaonPionStrongCoreChannelGate (q R_strong : ℝ)`:**
   Selects `R_strong = [3]_q [4]_q` (`= dim_q(V₂ ⊗ Sym²_q W₃*) = [4]_q! / [2]_q!` normalized at
   unit pion baseline `1`, given that `no_schur3_v4_over_v3_eq_3x4` excludes all 3-row `V₄ / V₃`
   Schur ratios and `clasp_reading_pion_eq_kaon` excludes bare `H₃` clasp trace ratios).
2. **`KaonPionPlanckWorldlineUvGate (q α mK_sq mpi_sq R_strong : ℝ)`:**
   Selects the unit pion-scale additive Schwinger worldline correction `(α / π) (1 + log(1 + ℏ_q))`
   with Planck UV cutoff `1 + ℏ_q = 2 - q⁻¹` (rather than the multiplicative Reeb UV cutoff `q`
   separated by `-log(1 - ℏ_q²) > 0`, or an `R_strong`-multiplicative radiative correction
   separated by `(R_strong - 1) (α / π) F_EM > 0`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.EightfoldWay
namespace MesonTwoGateConditionalBridgeReal

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (hbarQ hHecke IsUnifiedBringFixedPoint)
open QOU.EightfoldWay.MesonKaonPionSchwingerBridge
  (mesonEmProperTimeFactor meson_em_schwinger_proper_time_decomp
   MesonKaonPionGMOREmBridgeClass trivialModel)

/-- **Gate 1 (`§3b-cond`, zero global instances):** Strong-core channel identification
`R_strong = [3]_q [4]_q` (`V₂ ⊗ Sym²_q W₃*` / `H₄` Stiefel 2-frame index against unit pion baseline). -/
class KaonPionStrongCoreChannelGate (q R_strong : ℝ) : Prop where
  /-- Substrate parameter lies in `1 < q`. -/
  one_lt_q : 1 < q
  /-- Strong mass-squared ratio equals `[3]_q [4]_q`. -/
  strong_core_eq_3x4 : R_strong = qIntBal q 3 * qIntBal q 4

/-- **Gate 2 (`§3b-cond`, zero global instances):** 1-bit worldline UV & pion-scale gate fixing
`mK_sq / mpi_sq = R_strong + (α / π) * (1 + log(1 + ℏ_q))` (unit pion scale + additive Planck UV
cutoff `1 + ℏ_q` rather than Reeb `q` or `R_strong`-multiplicative scale). -/
class KaonPionPlanckWorldlineUvGate (q α mK_sq mpi_sq R_strong : ℝ) : Prop where
  /-- Electromagnetic coupling `α` is positive and satisfies the 4-topology Form-B fixed point. -/
  alpha_pos : 0 < α
  alpha_formB_self_consistent :
    IsUnifiedBringFixedPoint 1 (q * qIntBal q 9 * qIntBal q 10) 4 q ((hHecke q) ^ 2) α
  /-- Charged pion mass-squared scale is positive. -/
  mpi_sq_pos : 0 < mpi_sq
  /-- Unit pion-scale additive Planck-UV proper-time closure. -/
  worldline_planck_closure :
    mK_sq / mpi_sq = R_strong + (α / Real.pi) * mesonEmProperTimeFactor q

/-- **Exact Separation Between Unit Pion-Scale Additive vs `R_strong`-Multiplicative Radiative Scale:**
For `1 < R_strong`, `0 < α`, and `1 < q`, multiplying `R_strong` by `1 + (α / π) F_EM` exceeds the
additive pion-scale formula `R_strong + (α / π) F_EM` by `(R_strong - 1) (α / π) F_EM > 0`
(`~ +1,117,000 ppb` on `m_K / m_π` at `q₀`). -/
theorem multiplicative_vs_pion_scale_em_gap (q α R_strong : ℝ)
    (hq : 1 < q) (hα : 0 < α) (hR : 1 < R_strong) :
    R_strong * (1 + (α / Real.pi) * mesonEmProperTimeFactor q) -
        (R_strong + (α / Real.pi) * mesonEmProperTimeFactor q) =
      (R_strong - 1) * ((α / Real.pi) * mesonEmProperTimeFactor q) ∧
    0 < R_strong * (1 + (α / Real.pi) * mesonEmProperTimeFactor q) -
        (R_strong + (α / Real.pi) * mesonEmProperTimeFactor q) := by
  have hid :
      R_strong * (1 + (α / Real.pi) * mesonEmProperTimeFactor q) -
          (R_strong + (α / Real.pi) * mesonEmProperTimeFactor q) =
        (R_strong - 1) * ((α / Real.pi) * mesonEmProperTimeFactor q) := by ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hhb_pos : 0 < hbarQ q := by
    have : hbarQ q = (q - 1) / q := by unfold hbarQ; field_simp
    rw [this]; exact div_pos (by linarith) hq_pos
  have hlog_pos : 0 < Real.log (1 + hbarQ q) := Real.log_pos (by linarith)
  have hfac_pos : 0 < mesonEmProperTimeFactor q := by
    unfold mesonEmProperTimeFactor; linarith
  exact mul_pos (by linarith) (mul_pos (div_pos hα Real.pi_pos) hfac_pos)

/-- **Two-Gate Composition Theorem:** `KaonPionStrongCoreChannelGate` +
`KaonPionPlanckWorldlineUvGate` ↔ `MesonKaonPionGMOREmBridgeClass` (`0 sorry`). -/
theorem twoGates_iff_mesonBridgeClass (q α mK_sq mpi_sq : ℝ) :
    (∃ R_strong : ℝ,
      KaonPionStrongCoreChannelGate q R_strong ∧
      KaonPionPlanckWorldlineUvGate q α mK_sq mpi_sq R_strong) ↔
    MesonKaonPionGMOREmBridgeClass q α mK_sq mpi_sq := by
  constructor
  · rintro ⟨R_strong, h1, h2⟩
    refine
      { one_lt_q := h1.one_lt_q
        alpha_pos := h2.alpha_pos
        mpi_sq_pos := h2.mpi_sq_pos
        alpha_formB_self_consistent := h2.alpha_formB_self_consistent
        meson_ratio_sq_closure := ?_ }
    rw [h2.worldline_planck_closure, h1.strong_core_eq_3x4]
  · intro inst
    refine ⟨qIntBal q 3 * qIntBal q 4,
      { one_lt_q := inst.one_lt_q, strong_core_eq_3x4 := rfl },
      { alpha_pos := inst.alpha_pos
        alpha_formB_self_consistent := inst.alpha_formB_self_consistent
        mpi_sq_pos := inst.mpi_sq_pos
        worldline_planck_closure := inst.meson_ratio_sq_closure }⟩

/-- **Non-vacuity / consistency witness (`def`, NEVER `instance` — `lean-generation` §5):** -/
noncomputable def trivialModelTwoGates :
    ∃ (q α mK_sq mpi_sq R_strong : ℝ),
      KaonPionStrongCoreChannelGate q R_strong ∧
      KaonPionPlanckWorldlineUvGate q α mK_sq mpi_sq R_strong := by
  obtain ⟨q, α, mK_sq, mpi_sq, hinst⟩ := trivialModel
  obtain ⟨R_strong, h1, h2⟩ := (twoGates_iff_mesonBridgeClass q α mK_sq mpi_sq).mpr hinst
  exact ⟨q, α, mK_sq, mpi_sq, R_strong, h1, h2⟩

end MesonTwoGateConditionalBridgeReal
end QOU.Transcendental.EightfoldWay
