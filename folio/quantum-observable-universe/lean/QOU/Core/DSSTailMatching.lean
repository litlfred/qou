/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic

/-!
# DSS tail matching: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.FluidDynamics.DSSTailMatching`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the Kummer sector parameters,
the norm bounds and the limits.

* `eq_zero_of_conservative`, `flux_pos_of_ne_zero`: the energy obstruction for `A c + Q c = 0`,
  for any pairing `B : E →+ (E → R)` additive in its first argument with values in a strictly
  ordered commutative ring (was: the real inner product of a real inner-product space; the inner
  product is the instance `B x c = ⟪x, c⟫_ℝ`).
* `zero_rescale`: a zero `c` of `A + Q` (`A` linear, `Q` quadratic) moves to the zero `t • c` of
  `A + t⁻¹ • Q`, in any module over a commutative ring, for a unit `t` (was: a real
  inner-product space, `t ≠ 0`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.FluidDynamics.DSSTailMatching

section Energy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  {E : Type*} [AddCommGroup E]

omit [IsStrictOrderedRing R] in
/-- A strictly dissipative linear part and a pairing-conserving quadratic part
admit only the zero solution of `A c + Q c = 0`. -/
theorem eq_zero_of_conservative (B : E →+ (E → R)) (A Q : E → E)
    (hA : ∀ c, c ≠ 0 → B (A c) c < 0) (hQ : ∀ c, B (Q c) c = 0)
    {c : E} (h : A c + Q c = 0) : c = 0 := by
  by_contra hc
  have h1 : B (A c + Q c) c = 0 := by rw [h, map_zero]; rfl
  rw [map_add, Pi.add_apply, hQ c, add_zero] at h1
  exact (hA c hc).ne h1

/-- Flux balance: a nonzero solution of `A c + Q c = 0` with strictly
dissipative `A` has `B (Q c) c = −B (A c) c > 0`. -/
theorem flux_pos_of_ne_zero (B : E →+ (E → R)) (A Q : E → E)
    (hA : ∀ c, c ≠ 0 → B (A c) c < 0)
    {c : E} (h : A c + Q c = 0) (hc : c ≠ 0) :
    B (Q c) c = -B (A c) c ∧ 0 < B (Q c) c := by
  have h1 : B (A c + Q c) c = 0 := by rw [h, map_zero]; rfl
  rw [map_add, Pi.add_apply] at h1
  have := hA c hc
  constructor <;> linarith

end Energy

section Rescale

variable {R : Type*} [CommRing R] {E : Type*} [AddCommGroup E] [Module R E]

/-- **The flux identity alone bounds no radius from above.** If `A` is linear
and `Q` is homogeneous of degree 2, a zero `c` of `A + Q` moves to the zero
`t • c` of `A + t⁻¹ • Q`, for every unit `t`. -/
theorem zero_rescale (A Q : E → E) (hA : ∀ (s : R) c, A (s • c) = s • A c)
    (hQ : ∀ (s : R) c, Q (s • c) = s ^ 2 • Q c)
    {c : E} (h : A c + Q c = 0) {t : R} (ht : IsUnit t) :
    A (t • c) + Ring.inverse t • Q (t • c) = 0 := by
  have e : Ring.inverse t * t ^ 2 = t := by
    rw [pow_two, ← mul_assoc, Ring.inverse_mul_cancel _ ht, one_mul]
  rw [hA, hQ, smul_smul, e, ← smul_add, h, smul_zero]

end Rescale

end QOU.FluidDynamics.DSSTailMatching
