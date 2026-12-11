import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Stage `T2`: the loop of a rank-two self-duality and its sign, entries written out

A self-duality of a rank-two object whose cup is off-diagonal, `∪ = a e₀⊗e₁ + b e₁⊗e₀` with `a, b`
units, and whose cap `∩(e_i ⊗ e_j) = c i j` satisfies the snake identity with sign `ν`
(`(∩ ⊗ id)(id ⊗ ∪) = ν id`, i.e. `C U = ν I`, written out entry by entry):

1. the cap is forced: `c00 = c11 = 0`, `c01 = ν b⁻¹`, `c10 = ν a⁻¹`;
2. the loop is `d = ∩ ∘ ∪ = ν (a b⁻¹ + b a⁻¹)`;
3. rescaling the cup by a unit `u` (`∪' = u ∪`) forces the cap `∩' = u⁻¹ ∩` and leaves the loop
   unchanged;
4. for `a = A`, `b = -A⁻¹` the loop is `-ν (A² + A⁻²)`: the sign `ν = -1` of a symplectic snake
   gives `+(A² + A⁻²)`, and `ν = 1` gives Kauffman's `-(A² + A⁻²)`.

Ring-first: inverses are explicit witnesses `a * ai = 1`; no fractions, no `classical`, no
`sorry`, no axioms.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2SelfDualLoopSign

variable {S : Type*} [CommRing S]

/-- The snake identity with sign `ν` for the off-diagonal cup `(a, b)` and cap `c`, entry by
entry (`C U = ν I`). -/
def Snake (ν a b c00 c01 c10 c11 : S) : Prop :=
  c01 * b = ν ∧ c00 * a = 0 ∧ c11 * b = 0 ∧ c10 * a = ν

/-- The loop `∩ ∘ ∪`. -/
def loop (a b c01 c10 : S) : S := c01 * a + c10 * b

/-- **The cap and the loop are forced by the cup and the sign.** -/
theorem cap_and_loop_forced (ν a b ai bi c00 c01 c10 c11 : S) (ha : a * ai = 1) (hb : b * bi = 1)
    (h : Snake ν a b c00 c01 c10 c11) :
    c00 = 0 ∧ c11 = 0 ∧ c01 = ν * bi ∧ c10 = ν * ai ∧
    loop a b c01 c10 = ν * (a * bi + b * ai) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have e01 : c01 = ν * bi := by linear_combination bi * h1 - c01 * hb
  have e10 : c10 = ν * ai := by linear_combination ai * h4 - c10 * ha
  refine ⟨by linear_combination ai * h2 - c00 * ha, by linear_combination bi * h3 - c11 * hb,
    e01, e10, ?_⟩
  unfold loop
  rw [e01, e10]
  ring

/-- **Self-dual loop: rank-one rescaling invariance and the sign.** -/
theorem self_dual_loop_sign (ν a b ai bi : S) (ha : a * ai = 1) (hb : b * bi = 1) :
    -- rescaling the cup by a unit forces the cap to rescale inversely and fixes the loop
    (∀ (u ui c00 c01 c10 c11 : S), u * ui = 1 →
      Snake ν (u * a) (u * b) c00 c01 c10 c11 →
      c01 = ui * (ν * bi) ∧ c10 = ui * (ν * ai) ∧
      loop (u * a) (u * b) c01 c10 = ν * (a * bi + b * ai)) ∧
    -- the Kauffman normal form `a = A`, `b = -A⁻¹`
    (∀ (A Ai c00 c01 c10 c11 : S), A * Ai = 1 → Snake ν A (-Ai) c00 c01 c10 c11 →
      loop A (-Ai) c01 c10 = -ν * (A ^ 2 + Ai ^ 2)) := by
  constructor
  · intro u ui c00 c01 c10 c11 hu h
    have hua : (u * a) * (ui * ai) = 1 := by linear_combination (a * ai) * hu + ha
    have hub : (u * b) * (ui * bi) = 1 := by linear_combination (b * bi) * hu + hb
    obtain ⟨-, -, e01, e10, hl⟩ :=
      cap_and_loop_forced ν (u * a) (u * b) (ui * ai) (ui * bi) c00 c01 c10 c11 hua hub h
    refine ⟨by rw [e01]; ring, by rw [e10]; ring, ?_⟩
    rw [hl]
    linear_combination ν * (a * bi + b * ai) * hu
  · intro A Ai c00 c01 c10 c11 hA h
    have hb' : (-Ai) * (-A) = 1 := by linear_combination hA
    obtain ⟨-, -, -, -, hl⟩ := cap_and_loop_forced ν A (-Ai) Ai (-A) c00 c01 c10 c11 hA hb' h
    rw [hl]
    ring

end QOU.PreTranscription.T2SelfDualLoopSign
