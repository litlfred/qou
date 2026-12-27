/-
# The A-dependent DAMPING route is walled: the required correction is NON-monotone in A

`QOU.MassTheory.JetFiltrationTwoAnchorNoGo` (#4300) proved the single-knob
`q`-scaled coinvariant graded dimension `[A]_q!` cannot land both light-nucleus
anchors, and read §4 of the jet-filtration audit as calling for a **damped**
graded dimension (grow slower than `[A]_q!`).  Both routes the follow-up proposed
are *dampings* — a factor `D(A) ≤ 1` applied to `ρ_grad(A) = [A]_q!/[2]_q!`:

* route (a) an A-locked **parabolic/skew quotient** of `[A]_q!` (a quotient of a
  positively-graded coinvariant algebra has graded dimension `≤` the full one);
* route (b) a **Demazure sub-crystal** (a Bruhat-prefix *sub-sum* of `[A]_q!`,
  `≤` the full sum — already `demazure_A3_family_le_full` in
  `DemazureSubcrystalGradedDim.lean`).

This file proves that **no damping `D(A) ≤ 1` can close the A=3 anchor when `[3]_q` lies below it**.
This extends the Demazure-only A=3 obstruction to the whole damping class. If in addition
`[3]_q·[4]_q` lies above the A=4 anchor, the required factor is greater than `1` at A=3 and less
than `1` at A=4 (`damping_route_walled`). The theorems hold for every `q ≥ 0` and all targets
`ρ₃`, `ρ₄`.

## Evaluation at the input `q₀` (no Lean)

At `q₀` the ratio `[3]_q` is about 3.34 and `[3]_q·[4]_q` is about 15.7. The comparison targets
(isospin/Coulomb-corrected AME, #3986/#3990) are 3.8128 at A=3 and 13.0316 at A=4; the raw ratios
are 3.814 and 12.72. Both hypotheses of `damping_route_walled` hold for either pair. No `q` and no
`d` is solved from these values, and nothing is wired.

Companion probe: `computations/deltalambda/deltalambda_damping_nonmonotone_wall_probe.py`.
-/
import Mathlib.Tactic

namespace QOU.MassTheory

/-- `ρ_grad(3) = W_3/W_2 = [3]_q = 1 + q + q²`. -/
def dampGradRatio3 (q : ℝ) : ℝ := 1 + q + q ^ 2

/-- `[4]_q = 1 + q + q² + q³`, the A=3→A=4 graded step (`ρ_grad(4) = [3]_q·[4]_q`). -/
def dampGradStep4 (q : ℝ) : ℝ := 1 + q + q ^ 2 + q ^ 3

/-- `[3]_q > 0` for `q ≥ 0`. -/
theorem dampGradRatio3_pos (q : ℝ) (hq : 0 ≤ q) : 0 < dampGradRatio3 q := by
  unfold dampGradRatio3; positivity

/-- `[4]_q > 0` for `q ≥ 0`. -/
theorem dampGradStep4_pos (q : ℝ) (hq : 0 ≤ q) : 0 < dampGradStep4 q := by
  unfold dampGradStep4; positivity

/-- **(U) A=3 damping wall.** A damping `d ≤ 1` never raises `[3]_q`. So if `[3]_q` lies below a
target `ρ₃`, every damped value does too. -/
theorem damping_cannot_close_A3 (q ρ₃ : ℝ) (hq : 0 ≤ q) (hU : dampGradRatio3 q < ρ₃)
    (d : ℝ) (hd1 : d ≤ 1) : d * dampGradRatio3 q < ρ₃ :=
  lt_of_le_of_lt (mul_le_of_le_one_left (dampGradRatio3_pos q hq).le hd1) hU

/-- **The damping route is walled: the required factor crosses `1`.** Suppose the graded ratio lies
below its target at `A = 3` and above it at `A = 4`. Then a factor that reaches the `A = 3` target
is greater than `1`, and a factor that reaches the `A = 4` target is less than `1`. No sequence of
dampings `D(A) ≤ 1` does both. -/
theorem damping_route_walled (q ρ₃ ρ₄ : ℝ) (hq : 0 ≤ q) (hU : dampGradRatio3 q < ρ₃)
    (hO : ρ₄ < dampGradRatio3 q * dampGradStep4 q) (d₃ d₄ : ℝ)
    (h₃ : d₃ * dampGradRatio3 q = ρ₃) (h₄ : d₄ * (dampGradRatio3 q * dampGradStep4 q) = ρ₄) :
    1 < d₃ ∧ d₄ < 1 := by
  have p₃ := dampGradRatio3_pos q hq
  have p₄ := mul_pos p₃ (dampGradStep4_pos q hq)
  constructor
  · by_contra h
    exact absurd (damping_cannot_close_A3 q ρ₃ hq hU d₃ (not_lt.mp h)) (by rw [h₃]; exact lt_irrefl _)
  · refine lt_of_mul_lt_mul_right ?_ p₄.le
    rw [h₄, one_mul]; exact hO

end QOU.MassTheory
