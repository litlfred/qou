/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTriangle

/-!
# QOU.Core.CuspLinkTurn — the turn of a link triangle at a corner

For four vertex vectors `w_m, w_a, w_b, w_c ∈ ℂ²` of an ideal tetrahedron, say that the link
of `m` *turns by `K` at `a`* when the brackets satisfy

  `[w_c, w_a] [w_m, w_b] = K · [w_b, w_a] [w_m, w_c]`   (`Turn K m a b c`).

* `Turn.shadow_sub`: then, with `w_m` sent to `∞` by any `g`, the link triangle satisfies
  `s_c − s_a = K (s_b − s_a)`: the side to `c` is the side to `b` multiplied by `K`. With
  `K = ρ e^{iθ}`, `ρ > 0`, the corner angle is `θ`.
* `Turn.swap_ma`, `Turn.swap_mb`: the turn is unchanged by the double transpositions
  `(m a)(b c)` and `(m b)(a c)`. So the link of `a` turns at `m` as the link of `m` turns at
  `a` (the same edge `{m, a}`), and the link of `b` turns at `c` as the link of `m` turns at
  `a` (the opposite edge `{b, c}`, which has the same dihedral angle).
* `Turn.smul`: rescaling the four vectors by nonzero scalars keeps the turn.
* `Turn.linSL`: so does moving them by `SL(2, ℂ)`.

Ring identities in `ℂ`.

-- Ref: [thurston1978] Ch. 4 (shape parameters at the edges of an ideal tetrahedron)
-/

namespace QOU.Core.CuspLinkTurn

open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.CuspLinkShadow
open QOU.Core.CuspLinkTriangle

/-- The link of `m` turns by `K` at `a`, towards `c` from `b`. -/
def Turn (K : ℂ) (wm wa wb wc : ℂ × ℂ) : Prop :=
  vdet wc wa * vdet wm wb = K * (vdet wb wa * vdet wm wc)

theorem vdet_swap (u v : ℂ × ℂ) : vdet u v = -vdet v u := by
  simp only [vdet]; ring

/-- **The turn of the link triangle.** -/
theorem Turn.shadow_sub {K : ℂ} {wm wa wb wc : ℂ × ℂ} (hT : Turn K wm wa wb wc) {g : SL2C} {μ : ℂ}
    (hm : linSL g wm = (μ, 0)) (ha : vdet wm wa ≠ 0) (hb : vdet wm wb ≠ 0)
    (hc : vdet wm wc ≠ 0) (hba : vdet wb wa ≠ 0) :
    shadow (linSL g wc) - shadow (linSL g wa) =
      K * (shadow (linSL g wb) - shadow (linSL g wa)) := by
  have hS := shadow_shape hm ha hb hc
  unfold Turn at hT
  have hne : vdet wb wa * vdet wm wc ≠ 0 := mul_ne_zero hba hc
  apply mul_right_cancel₀ hne
  linear_combination -hS + (shadow (linSL g wb) - shadow (linSL g wa)) * hT

/-- The double transposition `(m a)(b c)` keeps the turn. -/
theorem Turn.swap_ma {K : ℂ} {wm wa wb wc : ℂ × ℂ} (hT : Turn K wm wa wb wc) :
    Turn K wa wm wc wb := by
  unfold Turn at *
  rw [vdet_swap wb wm, vdet_swap wa wc, vdet_swap wc wm, vdet_swap wa wb]
  linear_combination hT

/-- The double transposition `(m b)(a c)` keeps the turn. -/
theorem Turn.swap_mb {K : ℂ} {wm wa wb wc : ℂ × ℂ} (hT : Turn K wm wa wb wc) :
    Turn K wb wc wm wa := by
  unfold Turn at *
  rw [vdet_swap wa wc, vdet_swap wb wm, vdet_swap wm wc, vdet_swap wb wa] at *
  linear_combination hT

/-- Rescaling the four vectors keeps the turn. -/
theorem Turn.smul {K : ℂ} {wm wa wb wc : ℂ × ℂ} (hT : Turn K wm wa wb wc) (κm κa κb κc : ℂ) :
    Turn K (κm • wm) (κa • wa) (κb • wb) (κc • wc) := by
  unfold Turn vdet at *
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  linear_combination κm * κa * κb * κc * hT

/-- Moving the four vectors by `SL(2, ℂ)` keeps the turn. -/
theorem Turn.linSL {K : ℂ} {wm wa wb wc : ℂ × ℂ} (hT : Turn K wm wa wb wc) (g : SL2C) :
    Turn K (linSL g wm) (linSL g wa) (linSL g wb) (linSL g wc) := by
  unfold Turn at *
  simp only [vdet_linSL]
  exact hT

end QOU.Core.CuspLinkTurn
