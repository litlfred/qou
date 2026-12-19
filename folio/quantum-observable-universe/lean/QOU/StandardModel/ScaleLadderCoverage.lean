import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# A geometric scale ladder covers every target in its span

Beans `qou-qydm` (neutrino masses) and `qou-b1k4` (m_b, m_t). Preregistration
`docs/preregistrations/2026-12-13-scale-ladder-coverage.md`.

Several conditional Standard-Model comparisons in the corpus read a scale off a discrete
ladder, for example `M^(k) = M_Z (q₀² − 1)^(−k)`. This file proves the covering fact that
limits what such a reading can show: if consecutive rungs differ by at most a factor `W²`,
then every target between the first and the last rung lies within a factor `W` of some
rung. So "some rung lands near the target" is guaranteed and is no evidence for the rung.

Everything is stated without division, over an ordered commutative ring. "`x` is within a
factor `W` of `t`" is `WithinFactor W x t : x ≤ W * t ∧ t ≤ W * x`. No physical value enters.

## Main results

* `withinFactor_of_adjacent`: two adjacent rungs `y ≤ t < x` with `x ≤ W² y` put `t` within a
  factor `W` of `x` or of `y`.
* `ladder_covers`: for a ladder `f : ℕ → R` with `0 ≤ f k ≤ W² f (k+1)` (monotonicity is not needed), every `t` with
  `f (k₀ + n) ≤ t ≤ f k₀` is within a factor `W` of some `f k`, `k₀ ≤ k ≤ k₀ + n`.
* `geometric_ladder_covers`: the special case `f k = a · r^k` with `1 ≤ W² r`, `0 < r`.
-/

namespace QOU.StandardModel.ScaleLadderCoverage

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `x` is within a factor `W` of `t`, without division: `x ≤ W t` and `t ≤ W x`. -/
def WithinFactor (W x t : R) : Prop := x ≤ W * t ∧ t ≤ W * x

/-- A target equal to a rung is within any factor `W ≥ 1` of it. -/
theorem withinFactor_self {W t : R} (hW : 1 ≤ W) (ht : 0 ≤ t) : WithinFactor W t t := by
  constructor <;> nlinarith

/-- Two adjacent rungs `y ≤ t < x` with ratio at most `W²` (`x ≤ W² y`) put the target within
a factor `W` of one of them. -/
theorem withinFactor_of_adjacent {W x y t : R} (hW : 1 ≤ W) (hy : 0 ≤ y)
    (hyt : y ≤ t) (htx : t < x) (hxy : x ≤ W * W * y) :
    WithinFactor W x t ∨ WithinFactor W y t := by
  have ht : 0 ≤ t := le_trans hy hyt
  by_cases h : x ≤ W * t
  · left
    exact ⟨h, by nlinarith⟩
  · right
    push_neg at h
    -- `W t < x ≤ W² y`, so `t < W y` because `W > 0`.
    have hW0 : 0 < W := by linarith
    have h1 : W * t < W * (W * y) := by nlinarith
    have h2 : t < W * y := lt_of_mul_lt_mul_left h1 (le_of_lt hW0)
    exact ⟨by nlinarith, le_of_lt h2⟩

/-- **Ladder covering.** A nonnegative ladder whose consecutive ratio is at most `W²`
covers every target between rung `k₀` and rung `k₀ + n` to within a factor `W`. -/
theorem ladder_covers {W : R} (hW : 1 ≤ W) (f : ℕ → R) (hpos : ∀ k, 0 ≤ f k)
    (hstep : ∀ k, f k ≤ W * W * f (k + 1)) :
    ∀ (n k₀ : ℕ) (t : R), f (k₀ + n) ≤ t → t ≤ f k₀ →
      ∃ k, k₀ ≤ k ∧ k ≤ k₀ + n ∧ WithinFactor W (f k) t := by
  intro n
  induction n with
  | zero =>
    intro k₀ t hlo hhi
    have : t = f k₀ := le_antisymm hhi (by simpa using hlo)
    exact ⟨k₀, le_rfl, by simp, by rw [this]; exact withinFactor_self hW (hpos k₀)⟩
  | succ n ih =>
    intro k₀ t hlo hhi
    by_cases hmid : f (k₀ + n) ≤ t
    · obtain ⟨k, h1, h2, h3⟩ := ih k₀ t hmid hhi
      exact ⟨k, h1, by omega, h3⟩
    · push_neg at hmid
      have hlo' : f (k₀ + n + 1) ≤ t := by simpa [Nat.add_assoc] using hlo
      rcases withinFactor_of_adjacent hW (hpos _) hlo' hmid (hstep (k₀ + n)) with h | h
      · exact ⟨k₀ + n, by omega, by omega, h⟩
      · exact ⟨k₀ + n + 1, by omega, by omega, h⟩

/-- **Geometric ladder.** For `f k = a · r^k` with `0 ≤ a`, `0 < r` and `1 ≤ W² r`, every
target between `a r^(k₀+n)` and `a r^k₀` is within a factor `W` of some rung. -/
theorem geometric_ladder_covers {W a r : R} (hW : 1 ≤ W) (ha : 0 ≤ a) (hr0 : 0 < r)
    (hWr : 1 ≤ W * W * r) (n k₀ : ℕ) (t : R)
    (hlo : a * r ^ (k₀ + n) ≤ t) (hhi : t ≤ a * r ^ k₀) :
    ∃ k, k₀ ≤ k ∧ k ≤ k₀ + n ∧ WithinFactor W (a * r ^ k) t := by
  refine ladder_covers hW (fun k => a * r ^ k) (fun k => by positivity) ?_ n k₀ t hlo hhi
  · intro k
    show a * r ^ k ≤ W * W * (a * r ^ (k + 1))
    have hk : 0 ≤ a * r ^ k := by positivity
    calc a * r ^ k = (a * r ^ k) * 1 := by ring
      _ ≤ (a * r ^ k) * (W * W * r) := mul_le_mul_of_nonneg_left hWr hk
      _ = W * W * (a * r ^ (k + 1)) := by ring

/-- Instance at the boundary of the hypothesis: rungs `25` and `1` have ratio `25 = W²` for
`W = 5`, and the target `5` is within a factor `5` of both. -/
theorem window_five_example :
    WithinFactor (5 : R) 25 5 ∧ WithinFactor (5 : R) 1 5 := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> norm_num

end QOU.StandardModel.ScaleLadderCoverage
