import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Nuclear.IsospinWeightMultiplicity

/-!
# QOU.Nuclear.IsospinCountLogShape — the log of the weight count is `−s²/M` to leading order

Route F of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`).
`IsospinWeightMultiplicity.weight_le` bounds the weight count `C(2M, M − s)` from above. Here
its logarithm is pinned from both sides:

  `−s²/(M − s + 1) ≤ ln C(2M, M−s) − ln C(2M, M) ≤ −s²/(M + s)`   (`log_weight_bounds`, `s ≤ M`).

With `2M = 3A` quark strands and `n_d = Z + 2N` down quarks, `s = |N − Z|/2`, so
`s²/M = (N − Z)²/(6A)`: the count has the shape `−(N − Z)²/(6A)·(1 + O(|N−Z|/A))` exactly.

**The energy map is not derived.** `FlavourCountEnergy` names it as a hypothesis: a binding
contribution `κ_F·ln(count/count_max)` with a coefficient `κ_F ≥ 0`. The corpus log law
(Σ ln|eigenvalue|) does not produce `ln dim`, so this class has no instance in the corpus; the
theorem `flavourEnergy_bounds` only says what such a map would give. [S] whether any trace
functional realises it.
-/

namespace QOU.Nuclear.IsospinCountLogShape

open Real QOU.Nuclear.IsospinWeightMultiplicity

/-- One step of the log ratio: `ln C(2M, M−s−1) = ln C(2M, M−s) + ln((M−s)/(M+s+1))`. -/
theorem log_step (M s : ℕ) (hs : s < M) :
    Real.log ((2 * M).choose (M - (s + 1)))
      = Real.log ((2 * M).choose (M - s)) + Real.log (((M : ℝ) - s) / (M + s + 1)) := by
  have hstep := weight_step M s hs
  have hR : ((2 * M).choose (M - (s + 1)) : ℝ) * (M + s + 1)
      = ((2 * M).choose (M - s) : ℝ) * ((M : ℝ) - s) := by
    have := congrArg (fun x : ℕ => (x : ℝ)) hstep
    push_cast [Nat.cast_sub hs.le] at this
    exact this
  have hpos : (0 : ℝ) < M + s + 1 := by positivity
  have hc : (0 : ℝ) < (2 * M).choose (M - s) := by
    exact_mod_cast Nat.choose_pos (by omega)
  have hMs : (0 : ℝ) < (M : ℝ) - s := by
    have : (s : ℝ) < M := by exact_mod_cast hs
    linarith
  have : ((2 * M).choose (M - (s + 1)) : ℝ) = (2 * M).choose (M - s) * (((M : ℝ) - s) / (M + s + 1)) := by
    rw [mul_div_assoc', eq_div_iff hpos.ne', hR]
  rw [this, Real.log_mul hc.ne' (by positivity)]

/-- **Two-sided log bound on the weight count.** For `s ≤ M`,
`−s²/(M − s + 1) ≤ ln C(2M, M−s) − ln C(2M, M) ≤ −s²/(M + s)` (the upper bound needs `M + s > 0`). -/
theorem log_weight_bounds (M s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -((s : ℝ) ^ 2 / (M - s + 1)) ≤
        Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M) ∧
      Real.log ((2 * M).choose (M - s)) - Real.log ((2 * M).choose M)
        ≤ -((s : ℝ) ^ 2 / (M + s)) := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hs' : s < M := by omega
    obtain ⟨ihl, ihu⟩ := ih hs'.le
    rw [log_step M s hs']
    have hMs : (0 : ℝ) < (M : ℝ) - s := by
      have : (s : ℝ) < M := by exact_mod_cast hs'
      linarith
    have hs1 : (s : ℝ) + 1 ≤ M := by exact_mod_cast hs'
    have hp : (0 : ℝ) < M + s + 1 := by positivity
    have hp0 : (0 : ℝ) < M + s := by positivity
    set r := ((M : ℝ) - s) / (M + s + 1) with hr
    have hrpos : 0 < r := by positivity
    -- ln r ≤ r − 1 = −(2s+1)/(M+s+1)
    have hup : Real.log r ≤ -((2 * (s : ℝ) + 1) / (M + s + 1)) := by
      have := Real.log_le_sub_one_of_pos hrpos
      have e : r - 1 = -((2 * (s : ℝ) + 1) / (M + s + 1)) := by
        rw [hr]; field_simp; ring
      linarith
    -- ln r ≥ 1 − 1/r = −(2s+1)/(M−s)
    have hlo : -((2 * (s : ℝ) + 1) / (M - s)) ≤ Real.log r := by
      have := Real.one_sub_inv_le_log_of_pos hrpos
      have e : 1 - r⁻¹ = -((2 * (s : ℝ) + 1) / (M - s)) := by
        rw [hr, inv_div]; field_simp; ring
      linarith
    push_cast
    constructor
    · -- −s²/(M−s+1) − (2s+1)/(M−s) ≥ −(s+1)²/(M−s)
      have h1 : (s : ℝ) ^ 2 / (M - s + 1) ≤ (s : ℝ) ^ 2 / (M - s) :=
        div_le_div_of_nonneg_left (by positivity) hMs (by linarith)
      have e : ((s : ℝ) + 1) ^ 2 / (M - (s + 1) + 1)
          = (s : ℝ) ^ 2 / (M - s) + (2 * s + 1) / (M - s) := by
        rw [show (M : ℝ) - (s + 1) + 1 = M - s by ring]; field_simp; ring
      rw [e]; linarith
    · have h1 : (s : ℝ) ^ 2 / (M + s + 1) ≤ (s : ℝ) ^ 2 / (M + s) :=
        div_le_div_of_nonneg_left (by positivity) hp0 (by linarith)
      have e : ((s : ℝ) + 1) ^ 2 / (M + (s + 1))
          = (s : ℝ) ^ 2 / (M + s + 1) + (2 * s + 1) / (M + s + 1) := by
        rw [show (M : ℝ) + (s + 1) = M + s + 1 by ring]; field_simp; ring
      rw [e]; linarith

/-- With `2M = 3A` and `s = (N − Z)/2` the scale is `s²/M = (N − Z)²/(6A)`. -/
theorem scale_eq (A M s NZ : ℝ) (hM : 2 * M = 3 * A) (hs : 2 * s = NZ) (hA : A ≠ 0) :
    s ^ 2 / M = NZ ^ 2 / (6 * A) := by
  have hM' : M = 3 * A / 2 := by linarith
  have hs' : s = NZ / 2 := by linarith
  rw [hM', hs']
  field_simp
  ring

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
