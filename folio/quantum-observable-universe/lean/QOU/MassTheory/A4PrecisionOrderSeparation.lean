import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-
-- Scope (c₃): `c₃ = 0.297 MeV` in this file is the retired value on the `grouped` intra-nucleon word (convention C). The computed A=3 cluster energy on the canonical `borromean` word at convention D is `0.1915 MeV` (witness computations/deltalambda/borromean-h9-magnitude-lift.witness.json, read by computations/a3_cluster_c3.py; bean qou-cds5). The statements here are about the number 0.297 and are left unchanged.
# A=4 (⁴He) binding precision is a NEGATIVE leading-order 4-body channel — the mirror of A=3

Companion to `A3PrecisionOrderSeparation`. Physical ratio `ρ_strong(4) = B(⁴He)/B(²H) = 13.0316`. The
graded coinvariant baseline `ρ_grad_G(4) = [3]_q·[4]_q = 15.740` is EXACT — and, unlike A=3 (baseline
undershoots by 4.6%), at A=4 it **OVERSHOOTS by +20.8%**. Adding the derived (positive) 3-body clusters
`4·c₃` makes it WORSE (`16.928`, +29.9%). The fix is a large NEGATIVE 4-body saturation channel

```
c₄(required) = ρ_strong(4) − (ρ_grad_G(4) + 4·c₃) = −3.896   (−24.75% of the baseline),
```

with `|c₄|/c₃ ≈ 13` — the α-cluster / closed `[1⁴]` SU(4) supermultiplet (the μ₄ Δ_λ object, #4320).

Those numbers use measured binding energies, so they stay in this note. The statements below hold for
every value of the ratio `ρs`, the baseline `ρg` and the cluster `c₃`, over any ordered commutative ring.

Order separation: the bounded (`|aₖ| ≤ 2`) 3-body higher-order tail is `T = 4·c₃·2·h²/(1−h²)`. As soon as
`3h² < 1` it is at most `4c₃`, and an overshooting baseline makes the 4-body channel larger than `4c₃`. So
no 3-body higher order closes the A=4 gap: a new 4-body channel is needed. At the substrate `h² ≈ 0.044`,
well inside `3h² < 1`.

scope-(a); no fit; nothing wired. Companion probe
`computations/deltalambda/a4_precision_order_decomposition_probe.py`. The Lean that evaluated these
statements on measured values is in fsh-guts (`retired-lean/q0-windows-main-2026-12-26/`).
-/

namespace QOU.MassTheory.A4PrecisionOrderSeparation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The 4-body channel that the A=4 ratio `ρs` requires, once the baseline `ρg` and the four 3-body
clusters `4c₃` are taken out. -/
def requiredChannel (ρs ρg c₃ : R) : R := ρs - (ρg + 4 * c₃)

/-- **An overshooting baseline forces a negative 4-body channel, larger than the four 3-body clusters.**
Positive 3-body clusters only widen the overshoot. -/
theorem four_body_channel_dominates {ρs ρg c₃ : R} (hover : ρs < ρg) :
    4 * c₃ < -requiredChannel ρs ρg c₃ := by
  unfold requiredChannel
  linarith

/-- The required 4-body channel is negative (saturation) when the 3-body cluster is not. -/
theorem required_channel_neg {ρs ρg c₃ : R} (hover : ρs < ρg) (hc : 0 ≤ c₃) :
    requiredChannel ρs ρg c₃ < 0 := by
  unfold requiredChannel
  linarith

/-- **The 3-body higher-order tail is at most the leading 3-body term.** With `x = h²` and
`T (1 − x) = 8 c₃ x`, the bound `3x < 1` gives `T ≤ 4c₃`. -/
theorem three_body_tail_le {c₃ x T : R} (hc : 0 ≤ c₃) (hx0 : 0 ≤ x) (hx : 3 * x < 1)
    (hT : T * (1 - x) = 8 * c₃ * x) : T ≤ 4 * c₃ := by
  have h1 : 0 < 1 - x := by linarith
  have h3 : 0 ≤ 1 - 3 * x := by linarith
  have hkey : (4 * c₃ - T) * (1 - x) = 4 * c₃ * (1 - 3 * x) := by
    linear_combination -hT
  have hnn : 0 ≤ (4 * c₃ - T) * (1 - x) := by rw [hkey]; positivity
  exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_right h1).mp hnn)

/-- **Order separation.** If the baseline overshoots and `3h² < 1`, the whole 3-body higher-order tail
is smaller than the required 4-body channel. So 3-body corrections cannot close the A=4 gap. -/
theorem order_separation {ρs ρg c₃ x T : R} (hover : ρs < ρg) (hc : 0 ≤ c₃) (hx0 : 0 ≤ x)
    (hx : 3 * x < 1) (hT : T * (1 - x) = 8 * c₃ * x) :
    T < -requiredChannel ρs ρg c₃ :=
  lt_of_le_of_lt (three_body_tail_le hc hx0 hx hT) (four_body_channel_dominates hover)

end QOU.MassTheory.A4PrecisionOrderSeparation
