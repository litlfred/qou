import MathlibContrib.Algebra.Ring.T2SelfDualLoopSign
import Mathlib.Algebra.Group.Units.Defs

/-!
# `QOU.PreTranscription.T2SelfDualLoopSign` (import shim)

This module moved to `MathlibContrib.Algebra.Ring.T2SelfDualLoopSign` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.PreTranscription.T2SelfDualLoopSign` lines keep working.
-/

set_option autoImplicit false
namespace QOU.PreTranscription.T2SelfDualLoopSign
variable {S : Type*} [CommRing S]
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

