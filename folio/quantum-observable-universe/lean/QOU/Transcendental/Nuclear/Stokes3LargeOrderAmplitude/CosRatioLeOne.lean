import QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude.CosEnvelope
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Tactic

/-!
# `Stokes3LargeOrderAmplitude`, step 3 of 5: `cos_ratio_le_one`

Split from `QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_ratio_le_one
-/


namespace QOU.QBeta.Stokes3LargeOrderAmplitude

open Filter Topology


/-- The normalized cosine ratio is bounded by `1` (companion to `cos_envelope`:
`A_amp` is the tight envelope of the oscillation). -/
theorem cos_ratio_le_one (θ : ℕ → ℝ) (n : ℕ) : |Real.cos (θ n)| ≤ 1 :=
  Real.abs_cos_le_one _

/-! ## Open layer — the resurgent action (content-bearing carrier) -/

/-- **OPEN conjecture-carrier.** The derived `4₁` geometric κ-tower's **action
limit** `n·κ_n/κ_{n+1} → A` exists and equals `A` — numerically `A = Vol(4₁)/π`
(this branch's probe, 12 orders, ~0.3%). Fields:

* `kpos` — the derived positivity of the Ohtsuki κ-tower;
* `hA` — the action is positive;
* `action_limit` — the action-extraction limit (the numerically-confirmed but
  unproved resurgent content).

The amplitude `= 3` is **deliberately not asserted** (the probe finds it `≈ 1`,
not `3`, so the GGM integer stays the state-integral algebraic value). NO
instance ⇒ open; the fields are genuine analytic content, not `True`. -/
class GeometricKappaAction (κ : ℕ → ℝ) (A : ℝ) : Prop where
  /-- the derived Ohtsuki κ-tower is positive -/
  kpos : ∀ n, 0 < κ n
  /-- the resurgent action is positive -/
  hA : 0 < A
  /-- the action-extraction limit `n·κ_n/κ_{n+1} → A` (numerically `Vol/π`) -/
  action_limit : Tendsto (fun n : ℕ => (n : ℝ) * κ n / κ (n + 1)) atTop (𝓝 A)


end QOU.QBeta.Stokes3LargeOrderAmplitude
