import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Units.Defs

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
/-- **`prop:self-dual-loop-sign`, every item.** The cap and the loop are forced by the cup and the
sign; rescaling the cup by a unit rescales the cap inversely and fixes the loop; and the cup `(A, -A⁻¹)`
has loop `-ν (A² + A⁻²)`, that is `A² + A⁻²` for `ν = -1` and `-A² - A⁻²` for `ν = 1`. -/
theorem self_dual_loop_every_item (ν : S) (a b : Sˣ) (c00 c01 c10 c11 : S)
    (h : Snake ν (a : S) (b : S) c00 c01 c10 c11) :
    (c00 = 0 ∧ c11 = 0 ∧ c01 = ν * ↑b⁻¹ ∧ c10 = ν * ↑a⁻¹ ∧
      loop (a : S) (b : S) c01 c10 = ν * (a * ↑b⁻¹ + b * ↑a⁻¹)) ∧
    (∀ (u : Sˣ) (d00 d01 d10 d11 : S), Snake ν ((u : S) * a) (u * b) d00 d01 d10 d11 →
      (d00 = ↑u⁻¹ * c00 ∧ d01 = ↑u⁻¹ * c01 ∧ d10 = ↑u⁻¹ * c10 ∧ d11 = ↑u⁻¹ * c11) ∧
      loop ((u : S) * a) (u * b) d01 d10 = loop (a : S) (b : S) c01 c10) ∧
    ∀ A : Sˣ, (a : S) = A → (b : S) = -↑A⁻¹ →
      loop (a : S) (b : S) c01 c10 = -ν * ((A : S) ^ 2 + (↑A⁻¹ : S) ^ 2) ∧
      (ν = -1 → loop (a : S) (b : S) c01 c10 = (A : S) ^ 2 + (↑A⁻¹ : S) ^ 2) ∧
      (ν = 1 → loop (a : S) (b : S) c01 c10 = -(A : S) ^ 2 - (↑A⁻¹ : S) ^ 2) := by
  have h1 := cap_and_loop_forced ν _ _ _ _ _ _ _ _ a.mul_inv b.mul_inv h
  obtain ⟨e00, e11, e01, e10, hl⟩ := id h1
  refine ⟨h1, fun u d00 d01 d10 d11 hd => ?_, fun A ha hb => ?_⟩
  · have hu := u.mul_inv
    have hua : ((u : S) * a) * (↑u⁻¹ * ↑a⁻¹) = 1 := by
      linear_combination ((a : S) * ↑a⁻¹) * hu + a.mul_inv
    have hub : ((u : S) * b) * (↑u⁻¹ * ↑b⁻¹) = 1 := by
      linear_combination ((b : S) * ↑b⁻¹) * hu + b.mul_inv
    obtain ⟨f00, f11, f01, f10, hl'⟩ := cap_and_loop_forced ν _ _ _ _ _ _ _ _ hua hub hd
    refine ⟨⟨by rw [f00, e00, mul_zero], by rw [f01, e01]; ring, by rw [f10, e10]; ring,
      by rw [f11, e11, mul_zero]⟩, ?_⟩
    rw [hl', hl]
    linear_combination ν * ((a : S) * ↑b⁻¹ + b * ↑a⁻¹) * hu
  · have key : loop (a : S) (b : S) c01 c10 = -ν * ((A : S) ^ 2 + (↑A⁻¹ : S) ^ 2) := by
      rw [ha, hb] at h ⊢
      have hb' : (-(↑A⁻¹ : S)) * (-(A : S)) = 1 := by linear_combination A.mul_inv
      obtain ⟨-, -, -, -, hk⟩ := cap_and_loop_forced ν _ _ _ _ _ _ _ _ A.mul_inv hb' h
      rw [hk]; ring
    exact ⟨key, fun hν => by rw [key, hν]; ring, fun hν => by rw [key, hν]; ring⟩

end QOU.PreTranscription.T2SelfDualLoopSign
