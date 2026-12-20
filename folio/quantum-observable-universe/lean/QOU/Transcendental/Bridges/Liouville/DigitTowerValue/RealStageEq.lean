import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 1 of 14: `realStage_eq`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 realStage_eq
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue

open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- The ratio `1/10`. -/
abbrev r : ℚ := 1 / 10

/-! The factorial exponent-gap, monotonicity, tail-rate and integer-clearing lemmas live in
`QOU.Core.DigitTower` (over any commutative / strictly ordered commutative ring) and are
re-exported here under their original names. -/
export QOU.Core.DigitTower
  (r_pos r_le_one stage_mono factorial_succ_lt stage_sub_le stage_mul_pow_int exponent_gap)

/-- **The archimedean step.** The digit tower at `t = 1/10`, realised in `ℚ`
with tail rate `2 · 10^{-(n+1)!}`. -/
def liouvilleStep (d : ℕ → Bool) : AdelicStep ℚ ℚ where
  tower := tower r d
  real := RingHom.id ℚ
  rate n := 2 * r ^ (n + 1).factorial
  tail n m hnm := by
    show |stage r d m - stage r d n| ≤ 2 * r ^ (n + 1).factorial
    rw [abs_le]
    have hr0 : (0 : ℚ) ≤ r := (r_pos (b := (10 : ℚ)) (by norm_num) (by norm_num)).le
    have h1 := stage_sub_le hr0 (by norm_num : 2 * r ≤ 1) d n m hnm
    have h2 := stage_mono hr0 d hnm
    have h3 : 0 ≤ r ^ (m + 1).factorial := pow_nonneg hr0 _
    have h4 : 0 ≤ r ^ (n + 1).factorial := pow_nonneg hr0 _
    constructor <;> linarith
  rate_small ε hε := by
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : r < 1)
    refine ⟨k, ?_⟩
    have hr0 : (0 : ℚ) ≤ r := (r_pos (b := (10 : ℚ)) (by norm_num) (by norm_num)).le
    have hr1 : r ≤ 1 := r_le_one (b := (10 : ℚ)) (by norm_num) (by norm_num)
    have : r ^ (k + 1).factorial ≤ r ^ k :=
      pow_le_pow_of_le_one hr0 hr1
        ((Nat.self_le_factorial (k + 1)).trans' (Nat.le_succ k))
    linarith

/-- The real number `Σ_{n : d n} 10^{-n!}`. -/
noncomputable def liouvilleValue (d : ℕ → Bool) : ℝ := value (liouvilleStep d)

theorem realStage_eq (d : ℕ → Bool) (n : ℕ) :
    (liouvilleStep d).realStage n = stage r d n := rfl
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
