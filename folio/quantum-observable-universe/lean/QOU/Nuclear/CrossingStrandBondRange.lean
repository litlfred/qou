import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Tactic

/-!
# Bond range: each crossing strand decays with a fixed range (named hypothesis)

Owner ruling 2026-12-04 (card "Add a Lean hypothesis that each crossing strand's bond decays
as e^(−r/λ̄_π)?", choice *"Yes, as a named hypothesis class"*). Bean `qou-jn4w`; probe D9 in
`computations/probes/shell_coulomb_attribution/folded_yukawa_probe.py` (PR #11336).

**Premise (not derived).** A bond carried by one crossing strand has an amplitude `amp r`
at separation `r ≥ 0` that is multiplicative under adding separations, starts at `1`, stays
positive, and has dropped below `1` at the range `lam > 0`. Over `ℝ` the only continuous such
maps are `r ↦ exp(−r/λ)`, and with `lam = λ̄_π` this is the classical one-pion (Yukawa) range;
that identification, and every `exp`, lives in
`QOU/Transcendental/Nuclear/CrossingStrandBondRangeReal.lean`. Here everything is over a
generic linearly ordered field `F`; no `ℝ`.

Any compute row that uses this premise (a folded-Yukawa surface, a finite-range bond sum)
may be wired only as **Conditional** on `CrossingStrandBondRangeHypothesis`, never Derived.

**Proved from the premise (`§3b-cond`, no `sorry`):**
* `amp_nsmul`: `amp (n • r) = (amp r)^n` — `n` range steps compose multiplicatively;
* `amp_range_pow_lt_one`: `amp (n • lam) < 1` for `n ≥ 1`;
* `amp_strictAnti_range`: `amp (n • lam)` strictly decreases in `n`;
* `strands_compose`: `k` crossing strands at separation `r` carry `amp (k • r) = (amp r)^k`,
  so a bond's range shrinks by the number of strands crossing (range `lam / k`).
-/

namespace QOU.Nuclear.CrossingStrandBondRange

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **Named hypothesis (owner ruling 2026-12-04).** Each crossing strand's bond amplitude
decays multiplicatively with separation, with range `lam`. -/
class CrossingStrandBondRangeHypothesis (F : Type*) [Field F] [LinearOrder F]
    [IsStrictOrderedRing F] (lam : F) where
  /-- Bond amplitude of one crossing strand at separation `r`. -/
  amp : F → F
  /-- The range is positive. -/
  lam_pos : 0 < lam
  /-- No decay at zero separation. -/
  amp_zero : amp 0 = 1
  /-- Separations compose multiplicatively (the exponential law). -/
  amp_add : ∀ r s, 0 ≤ r → 0 ≤ s → amp (r + s) = amp r * amp s
  /-- The amplitude stays positive. -/
  amp_pos : ∀ r, 0 ≤ r → 0 < amp r
  /-- By the range the amplitude has decayed. -/
  amp_lam_lt_one : amp lam < 1

variable {lam : F} [h : CrossingStrandBondRangeHypothesis F lam]

theorem amp_nsmul (r : F) (hr : 0 ≤ r) (n : ℕ) : h.amp (n • r) = (h.amp r) ^ n := by
  induction n with
  | zero => simp [h.amp_zero]
  | succ n ih =>
    rw [succ_nsmul, h.amp_add _ _ (nsmul_nonneg hr n) hr, ih, pow_succ]

theorem amp_range_pow_lt_one (n : ℕ) (hn : 1 ≤ n) : h.amp (n • lam) < 1 := by
  rw [amp_nsmul lam h.lam_pos.le n]
  exact pow_lt_one₀ (h.amp_pos lam h.lam_pos.le).le h.amp_lam_lt_one (by omega)

theorem amp_strictAnti_range : StrictAnti (fun n : ℕ => h.amp (n • lam)) := by
  intro m n hmn
  simp only [amp_nsmul lam h.lam_pos.le]
  exact pow_lt_pow_right_of_lt_one₀ (h.amp_pos lam h.lam_pos.le) h.amp_lam_lt_one hmn

/-- `k` crossing strands at separation `r` carry the `k`-th power of one strand's amplitude. -/
theorem strands_compose (r : F) (hr : 0 ≤ r) (k : ℕ) :
    (h.amp r) ^ k = h.amp (k • r) := (amp_nsmul r hr k).symm

end QOU.Nuclear.CrossingStrandBondRange
