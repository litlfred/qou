import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Root-weighted hopping as a domain wall: one chiral zero mode with the slot-level profile

Over a commutative ring `R` with a unit `q`, the root-weighted hopping symbol of N66 is
`S(q, z) = q z − q⁻¹ z⁻¹`. On a half-chain with chiral (two-sublattice) structure, the
zero-mode equation on one sublattice is `q φ(m+1) = q⁻¹ φ(m)`.

* `S_factor`: `z · S(q, z) = q (z − q⁻¹)(z + q⁻¹)`; both zeros are `±q⁻¹`, so for real `q > 1`
  they lie inside the unit circle and the winding of `S` is `2 − 1 = 1`; at `q⁻¹` the zeros are
  `±q` (outside) and the winding is `−1` (`S_factor_deck`). The root fixes the sign.
* `zeroMode_iff`: the zero-mode equation has exactly the solutions `φ m = φ 0 · (q⁻¹)^(2m)`.
* `zeroMode_level`: the profile at depth `m`, times `q⁻¹`, is the slot level `K_m = q^{-(2m+1)}`.
-/

namespace DomainWallZeroMode

variable {R : Type*} [CommRing R]

/-- Root-weighted hopping symbol `S(q, z) = q z − q⁻¹ z⁻¹` on a unit `z`. -/
def S (q z : Rˣ) : R := (q : R) * z - ((q⁻¹ : Rˣ) : R) * ((z⁻¹ : Rˣ) : R)

theorem S_factor (q z : Rˣ) :
    (z : R) * S q z = q * ((z : R) - ((q⁻¹ : Rˣ) : R)) * ((z : R) + ((q⁻¹ : Rˣ) : R)) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hz : (z : R) * ((z⁻¹ : Rˣ) : R) = 1 := z.mul_inv
  unfold S
  linear_combination (-(((q⁻¹ : Rˣ) : R))) * hz + ((q⁻¹ : Rˣ) : R) * hq

/-- At the other root the zeros are `±q`. -/
theorem S_factor_deck (q z : Rˣ) :
    (z : R) * S q⁻¹ z = ((q⁻¹ : Rˣ) : R) * ((z : R) - q) * ((z : R) + q) := by
  have := S_factor q⁻¹ z
  simpa [inv_inv] using this

/-- The zero-mode equation on one sublattice of the half-chain. -/
def IsZeroMode (q : Rˣ) (φ : ℕ → R) : Prop := ∀ m, (q : R) * φ (m + 1) = ((q⁻¹ : Rˣ) : R) * φ m

theorem zeroMode_iff (q : Rˣ) (φ : ℕ → R) :
    IsZeroMode q φ ↔ ∀ m, φ m = φ 0 * ((q⁻¹ : Rˣ) : R) ^ (2 * m) := by
  have hq : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  constructor
  · intro h m
    induction m with
    | zero => simp
    | succ n ih =>
      have e : φ (n + 1) = ((q⁻¹ : Rˣ) : R) ^ 2 * φ n := by
        have := congrArg (fun t => ((q⁻¹ : Rˣ) : R) * t) (h n)
        (try simp only at this)
        rw [← mul_assoc, hq, one_mul] at this
        rw [this]; ring
      rw [e, ih]; ring
  · intro h m
    rw [h (m + 1), h m]
    have : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    linear_combination (φ 0 * ((q⁻¹ : Rˣ) : R) ^ (2 * m + 1)) * this

/-- The normalised profile, times `q⁻¹`, is the slot level `K_m = q^{-(2m+1)}`. -/
theorem zeroMode_level (q : Rˣ) (m : ℕ) :
    ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ (2 * m) = ((q⁻¹ : Rˣ) : R) ^ (2 * m + 1) := by
  ring

end DomainWallZeroMode
