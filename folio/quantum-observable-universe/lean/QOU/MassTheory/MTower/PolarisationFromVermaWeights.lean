import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# QOU.MassTheory.MTower.PolarisationFromVermaWeights

**The polarisation of slot levels is forced, uniform, and is the orientation bit** (2026-12-13).

Reading (a hypothesis, stated here as data): a slot level `m` is one strand of the rank-two space
`V` in a weight state `s m ∈ Fin 2` (weight `q` for state `0`, `q⁻¹` for state `1`), at framing step
`m`, so its slot weight is `stateWeight q (s m) · q^(−2m)`.

The level weights are already derived in the corpus (`prop:mtower-verma-origin`): `K_m = q^(−(2m+1))`,
the `K`-weights of `M(−ρ)`. This file proves, over any field with `q² ≠ 1`:

* `polarisation_forced`: the slot weights equal `q^(−(2m+1))` at every level **iff** every level is in
  state `1` (the lower state `q⁻¹`). So the polarisation is not chosen level by level: it is forced,
  and it is the same at every level.
* `mirror_polarisation_forced`: for the mirror tower (`q ↦ q⁻¹`: framing step `q^(2m)`, weights
  `q^(2m+1)`), every level is forced into state `0`.
* `polarisation_eq_orientation`: the two towers force opposite states, so the polarisation bit is the
  orientation bit (which tower), not an independent bit.

With `FramingLevelNotExclusive.polarised_sign_eq_zero` and the cited exclusion principle this gives
one quantum per level, the exclusion slot. What stays assumed: the reading above (slot level = strand
state times framing step). No `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.PolarisationFromVermaWeights

variable {K : Type*} [Field K]

/-- Weight of a state of the rank-two strand space: `q` for state `0`, `q⁻¹` for state `1`. -/
def stateWeight (q : K) (s : Fin 2) : K := if s = 0 then q else q⁻¹

@[simp] theorem stateWeight_zero (q : K) : stateWeight q 0 = q := rfl

@[simp] theorem stateWeight_one (q : K) : stateWeight q 1 = q⁻¹ := rfl

/-- At one level, matching the derived weight forces the lower state. -/
theorem level_forced {q : K} (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) (m : ℕ) (s : Fin 2) :
    stateWeight q s * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹ ↔ s = 1 := by
  have hqm : q ^ (2 * m) ≠ 0 := pow_ne_zero _ hq
  fin_cases s
  · refine ⟨fun h => ?_, fun h => absurd h (by decide)⟩
    have h0 : q * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹ := h
    have h' : q * (q ^ (2 * m))⁻¹ = q⁻¹ * (q ^ (2 * m))⁻¹ := by
      rw [h0, pow_succ, mul_inv, mul_comm]
    have hqq : q = q⁻¹ := mul_right_cancel₀ (inv_ne_zero hqm) h'
    exact absurd (by rw [sq]; nth_rewrite 2 [hqq]; exact mul_inv_cancel₀ hq) h2
  · refine ⟨fun _ => rfl, fun _ => ?_⟩
    show q⁻¹ * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹
    rw [pow_succ, mul_inv, mul_comm]

/-- **Forced and uniform**: the slot weights are the `M(−ρ)` weights at every level iff every level
is in the lower state. -/
theorem polarisation_forced {q : K} (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2) :
    (∀ m, stateWeight q (s m) * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹) ↔ ∀ m, s m = 1 :=
  forall_congr' fun m => level_forced hq h2 m (s m)

/-- The mirror tower (`q ↦ q⁻¹`) forces the upper state at every level. -/
theorem mirror_level_forced {q : K} (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) (m : ℕ) (s : Fin 2) :
    stateWeight q s * q ^ (2 * m) = q ^ (2 * m + 1) ↔ s = 0 := by
  have hqm : q ^ (2 * m) ≠ 0 := pow_ne_zero _ hq
  fin_cases s
  · refine ⟨fun _ => rfl, fun _ => ?_⟩
    show q * q ^ (2 * m) = q ^ (2 * m + 1)
    rw [pow_succ, mul_comm]
  · refine ⟨fun h => ?_, fun h => absurd h (by decide)⟩
    have h1 : q⁻¹ * q ^ (2 * m) = q ^ (2 * m + 1) := h
    have h' : q⁻¹ * q ^ (2 * m) = q * q ^ (2 * m) := by rw [h1, pow_succ, mul_comm]
    have hqq : q⁻¹ = q := mul_right_cancel₀ hqm h'
    exact absurd (by rw [sq]; nth_rewrite 2 [← hqq]; exact mul_inv_cancel₀ hq) h2

/-- The mirror tower forces the upper state at every level. -/
theorem mirror_polarisation_forced {q : K} (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2) :
    (∀ m, stateWeight q (s m) * q ^ (2 * m) = q ^ (2 * m + 1)) ↔ ∀ m, s m = 0 :=
  forall_congr' fun m => mirror_level_forced hq h2 m (s m)

/-- **The polarisation bit is the orientation bit**: the tower and its mirror force opposite
states, at every level, and no polarisation fits both. -/
theorem polarisation_eq_orientation {q : K} (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) (s : ℕ → Fin 2)
    (h : ∀ m, stateWeight q (s m) * (q ^ (2 * m))⁻¹ = (q ^ (2 * m + 1))⁻¹) :
    ¬ ∀ m, stateWeight q (s m) * q ^ (2 * m) = q ^ (2 * m + 1) := by
  intro h'
  have a := (polarisation_forced hq h2 s).1 h 0
  have b := (mirror_polarisation_forced hq h2 s).1 h' 0
  rw [a] at b
  exact absurd b (by decide)

end QOU.MTower.PolarisationFromVermaWeights
