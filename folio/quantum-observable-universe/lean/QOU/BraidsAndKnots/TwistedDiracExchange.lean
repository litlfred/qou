import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Module.LinearMap.Basic

/-!
# The full twisted Dirac operator: the quadratic and linear terms in a twist, and the exchange

With the same representative `N`, a twist by a one-form `a` changes the categorical Dirac operator by
`ħ • R`, where `R` is right multiplication by `ι(a)` (`prop:module-connection-twist`, item 4).

* `trace_sq_twist`: for any `R`-linear cyclic trace `t`,
  `t((𝒟 + ħ R)²) = t(𝒟²) + 2ħ t(𝒟 R) + ħ² t(R²)`. The twist gives a term linear in `a` (the vertex,
  weight `ħ`, current `t(𝒟 R)`) and a term quadratic in `a` with no derivative (weight `ħ²`, a contact
  or mass-like term).
* `exchange_no_hbar`: for one real amplitude of `a`, the stationary value of
  `ħ² B s² + 2ħ (J_A + J_B) s` is `−(J_A + J_B)²/B`, and its cross term `−2 J_A J_B / B` does not
  contain `ħ`: the two vertices `ħ` and the photon's own `ħ²` cancel.
No `sorry`.
-/

namespace QOU.BraidsAndKnots.TwistedDiracExchange

/-- The traced square of the twisted operator. -/
theorem trace_sq_twist {S A : Type*} [CommRing S] [Ring A] [Algebra S A] (t : A →ₗ[S] S)
    (ht : ∀ x y : A, t (x * y) = t (y * x)) (D R : A) (h : S) :
    t ((D + h • R) * (D + h • R)) = t (D * D) + 2 * h * t (D * R) + h ^ 2 * t (R * R) := by
  have e : (D + h • R) * (D + h • R) = D * D + h • (D * R) + h • (R * D) + (h * h) • (R * R) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, smul_add]
    abel
  rw [e, map_add, map_add, map_add, map_smul, map_smul, map_smul, ht R D]
  simp only [smul_eq_mul]
  ring

/-- The exchange: at the stationary amplitude, `ħ` drops out. -/
theorem exchange_no_hbar {K : Type*} [Field K] (h B JA JB : K) (hh : h ≠ 0) (hB : B ≠ 0) :
    let s := -(JA + JB) / (h * B)
    (h ^ 2 * B * s ^ 2 + 2 * h * (JA + JB) * s = -(JA + JB) ^ 2 / B) ∧
      (2 * h ^ 2 * B * s + 2 * h * (JA + JB) = 0) := by
  intro s
  constructor
  · simp only [s]; field_simp; ring
  · simp only [s]; field_simp; ring

end QOU.BraidsAndKnots.TwistedDiracExchange
