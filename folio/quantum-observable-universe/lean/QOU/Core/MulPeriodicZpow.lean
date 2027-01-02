import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Order.Group.Unbundled.Int
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Multiplicative periodicity propagates to integer powers

If `f (p·z) = f z` for every `z ≠ 0`, then `f (pᵏ·z) = f z` for every integer `k`. This is a
statement about a commutative group with zero (`p ≠ 0` is invertible) and an arbitrary
codomain; at `ℂ → ℂ` it is the step used for the multiplicative elliptic Liouville theorem in
`QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville`.

Moved out of `QOU/Transcendental/MathlibExt/MultiplicativeEllipticLiouville.lean` (strangler
ratchet `transcendental-per-theorem`), where it was stated for `f : ℂ → ℂ`; the name and
namespace are unchanged.
-/

namespace MultiplicativeEllipticLiouville

variable {G β : Type*} [CommGroupWithZero G]

/-- Multiplicative `p`-periodicity on `G \ {0}` propagates to all integer powers `p ^ k`. -/
theorem mul_periodic_zpow {f : G → β} {p : G} (hp : p ≠ 0)
    (hper : ∀ z : G, z ≠ 0 → f (p * z) = f z) (k : ℤ) {z : G} (hz : z ≠ 0) :
    f (p ^ k * z) = f z := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    have hpow : p ^ ((n : ℤ) + 1) * z = p * (p ^ (n : ℤ) * z) := by
      rw [zpow_add_one₀ hp, mul_comm (p ^ (n : ℤ)) p, mul_assoc]
    rw [hpow, hper _ (mul_ne_zero (zpow_ne_zero _ hp) hz), ih]
  | pred n ih =>
    have hne : p ^ (-(n : ℤ) - 1) * z ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hz
    have hstep : p * (p ^ (-(n : ℤ) - 1) * z) = p ^ (-(n : ℤ)) * z := by
      rw [← mul_assoc, mul_comm p _, ← zpow_add_one₀ hp]
      congr 2
      omega
    rw [← hper _ hne, hstep, ih]

end MultiplicativeEllipticLiouville
