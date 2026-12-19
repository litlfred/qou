import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring

/-!
# Stage `T2`: on labels `ℕ` with monodromy `u^(2ab)`, the twist is forced by its value on the generator

Ring-first (units of a commutative ring), no modules, no `sorry`, no axioms.

Labels `a ∈ ℕ` (highest weights `a = 2j`), monodromy `M a b = u^(2ab)`, balancing
`θ (a+b) = θ a * θ b * u^(2ab)`.  Then:

* the exponent `a(a+2)` solves it (`theta_isTwist`);
* any twist with `θ 1 = u^3` is `u^(a(a+2))` (`theta_forced`): the whole value is determined by
  the single input `θ 1`, and that input is **not** derived from balancing (it is the torsor
  point, `T2DiagonalizableGrading.twist_torsor`);
* the exponent is the content-sum shape `a(a+2) = 2·(a(a-1)) + 4a − a²` (`K_eq_content`), where
  `a(a-1)` is twice the content `c((a))` of the one-row diagram (`QOU.Core.SchurWeylCasimirContent`
  gives `Cas_gl = 2c + N n`; `N·Cas_su = N·Cas_gl − n²`).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2TwistForcedByGenerator

variable {R : Type*} [CommRing R] (u : Rˣ)

/-- Balancing with monodromy `u^(2ab)` on `ℕ`. -/
def IsTwistN (θ : ℕ → Rˣ) : Prop := ∀ a b, θ (a + b) = θ a * θ b * u ^ (2 * a * b)

/-- The exponent solution `θ a = u^(a(a+2))`. -/
theorem theta_isTwist : IsTwistN u (fun a => u ^ (a * (a + 2))) := by
  intro a b
  rw [← pow_add, ← pow_add]
  refine congrArg (u ^ ·) ?_
  ring

/-- A twist is trivial on the unit label. -/
theorem twist_zero {θ : ℕ → Rˣ} (h : IsTwistN u θ) : θ 0 = 1 := by
  have h0 := h 0 0
  simp only [add_zero, mul_zero, pow_zero, mul_one] at h0
  have : θ 0 * θ 0 = θ 0 * 1 := by rw [mul_one]; exact h0.symm
  exact mul_left_cancel this

/-- **The value is forced by the generator.** -/
theorem theta_forced {θ : ℕ → Rˣ} (h : IsTwistN u θ) (h1 : θ 1 = u ^ 3) (a : ℕ) :
    θ a = u ^ (a * (a + 2)) := by
  induction a with
  | zero => simpa using twist_zero u h
  | succ n ih =>
    rw [h n 1, ih, h1, ← pow_add, ← pow_add]
    refine congrArg (u ^ ·) ?_
    ring

/-- Twice the content of the one-row diagram `(a)`. -/
def twiceContent (a : ℤ) : ℤ := a * (a - 1)

/-- `K(a) = a(a+2)` as the `su_2` shift of the `gl_2` content sum:
`K = 2·Cas_gl − n²` with `Cas_gl = 2c + 2a`, `n = a`. -/
theorem K_eq_content (a : ℤ) : a * (a + 2) = 2 * (twiceContent a + 2 * a) - a ^ 2 := by
  unfold twiceContent; ring

end QOU.PreTranscription.T2TwistForcedByGenerator
