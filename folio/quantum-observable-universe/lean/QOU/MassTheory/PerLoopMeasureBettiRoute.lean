import QOU.MassTheory.EmCouplingBringZeroMode
import Mathlib.Tactic.LinearCombination

/-!
# μ₁ from the Bring harmonic count, separated from the heat-kernel route

Bean `qou-l4t2`. Owner card (2026-12-04 ~19:59Z): *"Separate routes: μ1 from πb1"*.
`μ₁` rests on the topological route `μ₁ = 1/(p·b₁)`, where `b₁ = 2 − χ(Bring) = 8` is
**derived** from the `(2,4,5)` tiling (`bringTiling_b1`), and `p` is the period symbol (`π` in
the `ℝ` realisation). No plane and no heat kernel enter. The heat-kernel route (Clause A, the
½ channel split, and the per-loop plane classes) becomes an *explanation* of the same number,
not an input.

* `bettiMeasure_eq`: `1/(p·b₁) = 1/(8p)`, from the tiling count.
* `heatMeasure_eq`, `routes_agree`: the flat heat route
  `½ · 1/((angle 2p)·(radial 2))` gives the same `1/(8p)`.
* `agree_iff_genus_four`: the two numbers coincide **iff** `g = 4`. The heat route's
  `4 = 2·2` (channels × time convention) and the Betti route's `4 = g` are different
  quantities that are equal on Bring's surface.
* `fibreLine_agree_iff`: under the fibre-line plane (`a₀ = q/(4p)`) the heat route gives
  `q/(8p)`, which agrees with the Betti route iff `q = 1`. Under the separated routes, this is
  no longer a contradiction in compute: it says the fibre-line reading would not *explain* `μ₁`.

Over any field of characteristic zero; no `ℝ`, no measured value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.PerLoopMeasureBettiRoute

open QOU.Archimedean

variable {K : Type*} [Field K] [CharZero K]

/-- The Bring first Betti number, from the tiling: `b₁ = 2 − χ = 8`. -/
def bringB1 : K := ((2 - bringTilingEuler : ℤ) : K)

omit [CharZero K] in
theorem bringB1_eq : (bringB1 : K) = 8 := by
  unfold bringB1; rw [bringTiling_b1]; norm_num

/-- **The Betti route.** `μ₁ = 1/(p · b₁)`. -/
def bettiMeasure (p : K) : K := 1 / (p * bringB1)

omit [CharZero K] in
theorem bettiMeasure_eq (p : K) : bettiMeasure p = 1 / (8 * p) := by
  unfold bettiMeasure; rw [bringB1_eq, mul_comm]

/-- **The heat route** (explanation only): channel `½` times `1/((2p)·2)`. -/
def heatMeasure (p : K) : K := (1 / 2) * (1 / ((2 * p) * 2))

theorem heatMeasure_eq (p : K) (hp : p ≠ 0) : heatMeasure p = 1 / (8 * p) := by
  unfold heatMeasure; field_simp; ring

/-- The two routes give the same number. -/
theorem routes_agree (p : K) (hp : p ≠ 0) : bettiMeasure p = heatMeasure p := by
  rw [bettiMeasure_eq, heatMeasure_eq p hp]

/-- **Agreement is the genus.** `1/(p·2g) = 1/(8p)` iff `g = 4`. -/
theorem agree_iff_genus_four (p g : K) (hp : p ≠ 0) (hg : g ≠ 0) :
    1 / (p * firstBettiP g) = 1 / (8 * p) ↔ g = 4 := by
  unfold firstBettiP
  constructor
  · intro h
    have h2 : p * (2 * g) = 8 * p := by
      have := congrArg (fun x => x⁻¹) h
      simp only [one_div, inv_inv] at this
      exact this
    have : p * (2 * g - 8) = 0 := by linear_combination h2
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 hp
    · linear_combination h0 / 2
  · rintro rfl; congr 1; ring

/-- **Fibre-line plane vs the Betti route.** The heat route under `a₀ = q/(4p)` gives
`q/(8p)`, which equals the Betti value iff `q = 1`. -/
theorem fibreLine_agree_iff (p q : K) (hp : p ≠ 0) :
    (1 / 2) * (q / (4 * p)) = bettiMeasure p ↔ q = 1 := by
  rw [bettiMeasure_eq]
  constructor
  · intro h
    field_simp at h
    linear_combination h / 8
  · rintro rfl; field_simp; ring

end QOU.MassTheory.PerLoopMeasureBettiRoute
