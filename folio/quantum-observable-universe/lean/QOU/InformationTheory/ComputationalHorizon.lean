import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity

/-!
# QOU.ComputationalHorizon

**Canonical declaration** for content block at
[`quantum-observable-universe/information-theory/computational-horizon.ts`](quantum-observable-universe/information-theory/computational-horizon.ts).

Formalises the manuscript **definition** of a computational horizon for the
braid closure `L = β̂` of a computation with `c = 3N` crossings (`N` Toffoli
gates): the Skein resolution tree has `3^c` leaves, and bandwidth saturation
pins `minTime = (c · logThree / bandwidth) · powScale` for supplied positive
logarithmic and exponential scale factors (`logThree ≥ 0`, `powScale > 0`).
The concrete real-analytic instantiation (`logThree = Real.log 3`,
`powScale = 3^{c - c₀}`) lives in
`QOU.Transcendental.InformationTheory.ComputationalHorizonReal`.
-/

set_option autoImplicit false

namespace QOU

/-- Data for a computational horizon of `L = β̂`.

    A `definition` carrier: `N` Toffoli gates give `c = 3N` crossings; the
    resolution tree has `numLeaves = 3^c` leaves; the information bandwidth
    `bandwidth = 𝔅(q) > 0` bounds the sampling rate; and `minTime` is pinned
    to the bandwidth-saturation lower bound `(c · logThree / bandwidth) · powScale`. -/
structure ComputationalHorizon where
  /-- Number of Toffoli gates `N`. -/
  N : ℕ
  /-- Number of crossings `c`. -/
  c : ℕ
  /-- `c = 3N`. -/
  c_eq : c = 3 * N
  /-- Number of leaves of the Skein resolution tree. -/
  numLeaves : ℕ
  /-- The resolution tree has `3^c` leaves — one per discrete history. -/
  numLeaves_eq : numLeaves = 3 ^ c
  /-- Information bandwidth `𝔅(q)` per Planck time. -/
  bandwidth : ℝ
  /-- Bandwidth is strictly positive. -/
  bandwidth_pos : 0 < bandwidth
  /-- Reference crossing count `c₀` in the exponent. -/
  c0 : ℝ
  /-- Ternary information-per-crossing factor (`ln 3` in nat units). -/
  logThree : ℝ
  /-- Non-negativity of the per-crossing information factor. -/
  logThree_nonneg : 0 ≤ logThree
  /-- Exponential leaf-growth factor (`3^{c - c₀}`). -/
  powScale : ℝ
  /-- Strict positivity of the exponential leaf-growth factor. -/
  powScale_pos : 0 < powScale
  /-- Minimum Planck-step time to extract the degree-0 answer. -/
  minTime : ℝ
  /-- Bandwidth-saturation bound: `t = (c · logThree / 𝔅(q)) · powScale`. -/
  minTime_eq :
    minTime = (c * logThree / bandwidth) * powScale

-- Ref: [leitner2026] quantum-observable-universe/information-theory/computational-horizon.ts

/-- The saturation time is non-negative (it is `0` only in a degenerate case). -/
theorem minTime_nonneg (H : ComputationalHorizon) :
    0 ≤ H.minTime := by
  rw [H.minTime_eq]
  have hfrac : 0 ≤ (H.c : ℝ) * H.logThree / H.bandwidth :=
    div_nonneg (mul_nonneg (Nat.cast_nonneg _) H.logThree_nonneg) H.bandwidth_pos.le
  exact mul_nonneg hfrac H.powScale_pos.le

/-- The leaf count is a power of three, hence positive: the resolution tree is
    never empty. -/
theorem numLeaves_pos (H : ComputationalHorizon) :
    0 < H.numLeaves := by
  rw [H.numLeaves_eq]; positivity

end QOU
