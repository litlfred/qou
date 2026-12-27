import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# The Yang–Mills equation for a `q`-wedge product, with its correction

Bean `qou-veym`, item 2 of `conj:variational-einstein-yang-mills`. The forms with matrix entries are the
elements of a noncommutative ring `Ω`; `d` is a differential, `A` the potential, `F = dA + A A` the curvature, `G` the
form `⋆ F`, and `τ` the integral of the trace.

* `action_expand`: the exact change of `τ (F ⋆ F)` under `A ↦ A + a`. The first-order part is
  `2 τ (D a · ⋆ F)`, with `D a = da + A a + a A`.
* `first_variation`: if `τ` vanishes on exact forms, and moving `A` from the front to the back costs the sign `s` and
  the twist `θ A`, then `τ (D a · G) = τ (a · (dG + A G + s G (θ A)))`.
* So the equation of motion is `2 (dG + A G + s G (θ A)) + current = 0` (`equation_of_motion`). It is the usual
  covariant derivative plus `s G (θ A - A)`.
* `stokes_iff`: `τ` vanishes on covariantly exact forms exactly when there is no twist on them. For the
  `q`-wedge product of the plane this forces `q = 1` (`QOU.Core.QuantumPlaneYangMills`).
-/

set_option autoImplicit false

namespace QOU.Core.TwistedYangMills

variable {Ω R : Type*} [Ring Ω] [CommRing R]

/-- The curvature `dA + A A`. -/
def curv (d : Ω →+ Ω) (A : Ω) : Ω := d A + A * A

/-- The covariant derivative of a one-form. -/
def cov (d : Ω →+ Ω) (A a : Ω) : Ω := d a + A * a + a * A

/-- The Yang–Mills term. -/
def ym (d : Ω →+ Ω) (star : Ω →+ Ω) (τ : Ω →+ R) (A : Ω) : R := τ (curv d A * star (curv d A))

theorem curv_add (d : Ω →+ Ω) (A a : Ω) : curv d (A + a) = curv d A + (cov d A a + a * a) := by
  simp only [curv, cov, map_add]
  noncomm_ring

/-- **The exact change of the action,** when the pairing `τ (x ⋆y)` is symmetric on the two terms that occur. -/
theorem action_expand (d star : Ω →+ Ω) (τ : Ω →+ R) (A a : Ω)
    (sym : τ (curv d A * star (cov d A a + a * a)) = τ ((cov d A a + a * a) * star (curv d A))) :
    ym d star τ (A + a) = ym d star τ A + 2 * τ (cov d A a * star (curv d A))
      + (2 * τ (a * a * star (curv d A)) + τ ((cov d A a + a * a) * star (cov d A a + a * a))) := by
  have h : ∀ F X : Ω, τ ((F + X) * star (F + X)) =
      τ (F * star F) + τ (F * star X) + (τ (X * star F) + τ (X * star X)) := by
    intro F X
    rw [map_add star F, add_mul, mul_add, mul_add, map_add τ, map_add τ, map_add τ]
  rw [ym, curv_add, h, sym, add_mul _ _ (star (curv d A)), map_add τ (cov d A a * _), ym]
  ring

/-- **The first variation, with the twist.** -/
theorem first_variation (d : Ω →+ Ω) (τ : Ω →+ R) (A a G A' : Ω) (s : ℤ)
    (leib : d (a * G) = d a * G - a * d G) (exact : τ (d (a * G)) = 0)
    (twist : τ (A * (a * G)) = τ (s • (a * G * A'))) :
    τ (cov d A a * G) = τ (a * (d G + A * G + s • (G * A'))) := by
  have e : τ (d a * G) = τ (a * d G) := by
    rw [leib, map_sub] at exact
    exact sub_eq_zero.mp exact
  rw [cov, add_mul, add_mul, map_add, map_add, e, mul_assoc A, twist, mul_add, mul_add, map_add, map_add,
    mul_smul_comm, mul_assoc a A G, mul_assoc a G A']
  ring

/-- **The equation of motion,** when only `0` pairs to zero with every one-form. `J` collects the first variation of
all the other terms of the action. -/
theorem equation_of_motion (d : Ω →+ Ω) (τ : Ω →+ R) (one : Set Ω) (A G A' J : Ω) (s : ℤ)
    (leib : ∀ a ∈ one, d (a * G) = d a * G - a * d G) (exact : ∀ a ∈ one, τ (d (a * G)) = 0)
    (twist : ∀ a ∈ one, τ (A * (a * G)) = τ (s • (a * G * A')))
    (nondeg : (∀ a ∈ one, τ (a * (2 * (d G + A * G + s • (G * A')) + J)) = 0) →
      2 * (d G + A * G + s • (G * A')) + J = 0) :
    (∀ a ∈ one, 2 * τ (cov d A a * G) + τ (a * J) = 0) ↔ 2 * (d G + A * G + s • (G * A')) + J = 0 := by
  have key : ∀ a ∈ one, 2 * τ (cov d A a * G) + τ (a * J) =
      τ (a * (2 * (d G + A * G + s • (G * A')) + J)) := by
    intro a ha
    rw [first_variation d τ A a G A' s (leib a ha) (exact a ha) (twist a ha)]
    generalize d G + A * G + s • (G * A') = E
    rw [two_mul, two_mul, mul_add, mul_add, map_add, map_add]
  constructor
  · intro h
    exact nondeg fun a ha => (key a ha).symm.trans (h a ha)
  · intro h a ha
    rw [key a ha, h, mul_zero, map_zero]

/-- The equation is the usual one plus the correction `s G (A' - A)`. -/
theorem correction (d : Ω →+ Ω) (A G A' : Ω) (s : ℤ) :
    d G + A * G + s • (G * A') = (d G + A * G + s • (G * A)) + s • (G * (A' - A)) := by
  rw [mul_sub, smul_sub]
  abel

/-- `τ` vanishes on the covariantly exact form `dω + A ω - s ω A` exactly when `A` passes through `τ` without a
twist. -/
theorem stokes_iff (d : Ω →+ Ω) (τ : Ω →+ R) (A ω : Ω) (s : ℤ) (exact : τ (d ω) = 0) :
    τ (d ω + A * ω - s • (ω * A)) = 0 ↔ τ (A * ω) = τ (s • (ω * A)) := by
  rw [map_sub, map_add, exact, zero_add, sub_eq_zero]

#print axioms action_expand
#print axioms equation_of_motion
#print axioms stokes_iff
end QOU.Core.TwistedYangMills
