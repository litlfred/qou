import QOU.Transcendental.HyperbolicVolume.CentralIsometry.WeightedHomogeneousNotHyperbolic

/-!
# Groups with a common commuting isometry: `torusLink_not_hyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `torusLink_not_hyperbolic`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The torus link** `T(p, q)`: the points of `S³` with `z^p = w^q`. It has `gcd(p, q)` components. -/
def torusLink (p q : ℕ) : Set S3 := {x : S3 | (WithLp.ofLp x.1).1 ^ p - (WithLp.ofLp x.1).2 ^ q = 0}

/-- **Torus links are not hyperbolic:** the complement of `T(p, q)` has no complete hyperbolic structure of finite
volume, for all `p, q ≥ 1`. -/
theorem torusLink_not_hyperbolic {p q : ℕ} (hp : p ≠ 0) (hq : q ≠ 0) :
    ¬ IsHyperbolicOfFiniteVolume ((torusLink p q)ᶜ : Set S3) := by
  refine not_hyperbolic_of_weighted_homogeneous (f := fun x => x.1 ^ p - x.2 ^ q) (by fun_prop) (a := q) (b := p)
    (d := p * q) (mul_ne_zero (by exact_mod_cast hp) (by exact_mod_cast hq)) fun l z w => ?_
  have h1 : (l ^ (p * q : ℤ) : Circle) = l ^ (p * q) := by exact_mod_cast zpow_natCast l (p * q)
  rw [h1, zpow_natCast, zpow_natCast]
  have h2 : ∀ n : ℕ, ((l ^ n : Circle) : ℂ) = (l : ℂ) ^ n := fun n => map_pow Circle.coeHom l n
  simp only [h2, mul_pow]
  ring

end QOU.HyperbolicVolume
