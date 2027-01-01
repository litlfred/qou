import QOU.Transcendental.Nuclear.IsospinCountLogShapeReal
import QOU.Nuclear.IsospinCountLogShape
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `IsospinCountLogShapeReal`, step 2 of 3: `log_weight_bounds`

Split from `QOU.Transcendental.Nuclear.IsospinCountLogShapeReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_weight_bounds
-/


namespace QOU.Nuclear.IsospinCountLogShape


/-- **Two-sided log bound on the weight count.** For `s ≤ M` and `0 < M`,
`−s²/(M − s + 1) ≤ ln C(2M, M−s) − ln C(2M, M) ≤ −s²/(M + s)`. -/
theorem log_weight_bounds (M s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -((s : ℝ) ^ 2 / (M - s + 1)) ≤
        Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M) ∧
      Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M) ≤
        -((s : ℝ) ^ 2 / (M + s)) := by
  have h := log_like_weight_bounds (K := ℝ)
    (fun n hn => isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hn.ne'))
    Real.log
    (fun _ _ ha hb => Real.log_mul ha.ne' hb.ne')
    (fun _ hr _ => by
      simpa only [Ring.inverse_eq_inv'] using
        ⟨Real.one_sub_inv_le_log_of_pos hr, Real.log_le_sub_one_of_pos hr⟩)
    M s hs hM
  simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using h

/-- **Named hypothesis: a count-to-energy map.** A flavour binding contribution
`E_F(s) = κ_F·(ln C(2M, M−s) − ln C(2M, M))` with `κ_F ≥ 0`. No instance exists in the corpus. -/
class FlavourCountEnergy (M : ℕ) where
  κF : ℝ
  κF_nonneg : 0 ≤ κF
  energy : ℕ → ℝ
  energy_eq : ∀ s, energy s
    = κF * (Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M))


end QOU.Nuclear.IsospinCountLogShape
