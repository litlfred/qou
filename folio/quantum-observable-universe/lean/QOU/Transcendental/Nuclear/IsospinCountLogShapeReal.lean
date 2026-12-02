import QOU.Nuclear.IsospinCountLogShape
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` wrapper for `IsospinCountLogShape`

Specialises `IsospinCountLogShape.log_like_step` and `IsospinCountLogShape.log_like_weight_bounds`
to `Real.log`, and records `FlavourCountEnergy` and `flavourEnergy_bounds`.
-/

namespace QOU.Nuclear.IsospinCountLogShape

/-- One step of the log ratio: `ln C(2M, M−s−1) = ln C(2M, M−s) + ln((M−s)/(M+s+1))`. -/
theorem log_step (M s : ℕ) (hs : s < M) :
    Real.log ((2 * M).choose (M - (s + 1))) =
      Real.log ((2 * M).choose (M - s)) + Real.log (((M : ℝ) - s) / (M + s + 1)) :=
  log_like_step Real.log (fun _ _ ha hb => Real.log_mul ha.ne' hb.ne') M s hs

/-- **Two-sided log bound on the weight count.** For `s ≤ M` and `0 < M`,
`−s²/(M − s + 1) ≤ ln C(2M, M−s) − ln C(2M, M) ≤ −s²/(M + s)`. -/
theorem log_weight_bounds (M s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -((s : ℝ) ^ 2 / (M - s + 1)) ≤
        Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M) ∧
      Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M) ≤
        -((s : ℝ) ^ 2 / (M + s)) :=
  log_like_weight_bounds Real.log
    (fun _ _ ha hb => Real.log_mul ha.ne' hb.ne')
    (fun _ hr => ⟨Real.one_sub_inv_le_log_of_pos hr, Real.log_le_sub_one_of_pos hr⟩)
    M s hs hM

/-- **Named hypothesis: a count-to-energy map.** A flavour binding contribution
`E_F(s) = κ_F·(ln C(2M, M−s) − ln C(2M, M))` with `κ_F ≥ 0`. No instance exists in the corpus. -/
class FlavourCountEnergy (M : ℕ) where
  κF : ℝ
  κF_nonneg : 0 ≤ κF
  energy : ℕ → ℝ
  energy_eq : ∀ s, energy s
    = κF * (Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M))

/-- What such a map would give: `−κ_F s²/(M−s+1) ≤ E_F(s) ≤ −κ_F s²/(M+s)`. -/
theorem flavourEnergy_bounds (M : ℕ) [F : FlavourCountEnergy M] (s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -(F.κF * ((s : ℝ) ^ 2 / (M - s + 1))) ≤ F.energy s ∧
      F.energy s ≤ -(F.κF * ((s : ℝ) ^ 2 / (M + s))) := by
  obtain ⟨hl, hu⟩ := log_weight_bounds M s hs hM
  rw [F.energy_eq]
  constructor <;> nlinarith [F.κF_nonneg]

end QOU.Nuclear.IsospinCountLogShape
