import QOU.Observations.CoulombContact
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.CoulombDipoleResolvent — the algebra of the Coulomb resolvent on an exponential

The radial Coulomb operator at angular parameter `ν` (`ν = ℓ + 1`), scale `κ` and coupling `βκ` is
`T u = −u″ + ν(ν − 1) u/r² − 2βκ u/r + κ² u`. The kernel
`Z(s, r) = s^{ν−β} (1 − ts)^{−2ν} r^ν e^{−λ(s) r}`, `λ(s) = κ (1 + ts)/(1 − ts)`,
is the generating function of the Laguerre (Sturmian) functions of scale `κ` in the variable `ts`.

* `kernel_identity`: `r² T Z = 2κ r · s ∂_s Z`. So `T (Z/s)` is a total `s`-derivative, and the
  integral of `Z/s` over `0 < s < 1` solves `T χ = 2κ (1 − t)^{−2ν} r^{ν−1} e^{−p r}` with
  `p = λ(1)`: the resolvent applied to an exponential, with no sum over states.
* `chart`, `chart_abs`, `chart_scale`: `t = (p − κ)/(p + κ)`, cleared.
* `scale_add`: `p′ + λ(s)` for `p′ = λ` at `t′`, the denominator of the matrix elements.
* `grad_ground`: the gradient of the ground state `e^{−pr}` is `−p · r e^{−pr}` in the P wave, so the
  dipole of the 1s state is the case `ν = 2` of the source.
* `level_term`: `k³ − k + k(1 + y² − 2ky) = k (k − y)²`, the identity that turns the matrix element of
  the resolvent into the terms of the 1S Bethe-log series.

Everything is over a commutative ring; an inverse is a named element with its defining equation.
The integral itself is in `QOU.Transcendental.Observations.CoulombDipoleResolvent`. No measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- **The kernel identity.** `θ = r ∂_r`; `hθ` says that `Z` is `r^ν e^{−λr}` in `r`, and `hs` that it
is `s^{ν−β} (1 − ts)^{−2ν} e^{−λr}` in `s`, where `v` is the inverse of `1 − ts` and
`λ = κ (1 + ts) v`. Then `−(θ² − θ)Z + ν(ν − 1)Z − 2βκ r Z + κ² r² Z = 2κ r · s ∂_s Z`. -/
theorem kernel_identity (Dr Ds : Derivation R A A) (ν β κ t s v r Z : A)
    (hv : (1 - t * s) * v = 1) (hr : Dr r = 1) (hν : Dr ν = 0)
    (hlam : Dr (κ * (1 + t * s) * v) = 0)
    (hθ : r * Dr Z = (ν - κ * (1 + t * s) * v * r) * Z)
    (hs : s * Ds Z = (ν - β + 2 * ν * t * s * v - 2 * κ * t * s * v ^ 2 * r) * Z) :
    -(r * Dr (r * Dr Z) - r * Dr Z) + ν * (ν - 1) * Z - 2 * (β * κ) * r * Z + κ ^ 2 * r ^ 2 * Z
      = 2 * κ * r * (s * Ds Z) := by
  have h2 : r * Dr (r * Dr Z)
      = (ν - κ * (1 + t * s) * v * r) ^ 2 * Z - κ * (1 + t * s) * v * r * Z := by
    rw [hθ, Derivation.leibniz, map_sub, hν, Derivation.leibniz _ _ r, hlam, hr]
    simp only [smul_eq_mul]
    linear_combination (ν - κ * (1 + t * s) * v * r) * hθ
  have e1 : (1 + t * s) * v = 1 + 2 * t * s * v := by linear_combination hv
  have e2 : ((1 + t * s) * v) ^ 2 = 1 + 4 * t * s * v ^ 2 := by
    linear_combination ((1 - t * s) * v + 1) * hv
  rw [h2, hθ, hs]
  linear_combination 2 * κ * ν * r * Z * e1 - κ ^ 2 * r ^ 2 * Z * e2

/-- With `v = 1/(1 − ts)`, `v′ = 1/(1 − t′)`:
`(κ(1 + t′)v′ + κ(1 + ts)v)(1 − t′)(1 − ts) = 2κ(1 − t′ts)`. -/
theorem scale_add (κ t t' s v v' : R) (hv : (1 - t * s) * v = 1) (hv' : (1 - t') * v' = 1) :
    (κ * (1 + t') * v' + κ * (1 + t * s) * v) * ((1 - t') * (1 - t * s))
      = 2 * κ * (1 - t' * t * s) := by
  linear_combination κ * (1 + t') * (1 - t * s) * hv' + κ * (1 + t * s) * (1 - t') * hv

/-- With `p = κ(1 + t)/(1 − t)`: `t (p + κ) = p − κ`, `(1 − t)(p + κ) = 2κ`. -/
theorem chart (κ p t : R) (h : p * (1 - t) = κ * (1 + t)) :
    t * (p + κ) = p - κ ∧ (1 - t) * (p + κ) = 2 * κ :=
  ⟨by linear_combination -h, by linear_combination h⟩

/-- For positive scales the chart lies in `(−1, 1)`. -/
theorem chart_abs {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] {κ p t : F}
    (hp : 0 < p) (hκ : 0 < κ) (h : t * (p + κ) = p - κ) : -1 < t ∧ t < 1 := by
  constructor <;> by_contra hc <;> push_neg at hc <;> nlinarith

/-- The chart inverts: `κ (1 + t) = p (1 − t)`. -/
theorem chart_scale {κ p t : R} (h : t * (p + κ) = p - κ) : κ * (1 + t) = p * (1 - t) := by
  linear_combination h

/-- `1 − ts > 0` for `|t| < 1` and `0 ≤ s ≤ 1`. -/
theorem one_sub_pos {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] {t s : F}
    (ht : |t| < 1) (hs : s ∈ Set.Icc (0:F) 1) : 0 < 1 - t * s := by
  have h1 := (abs_lt.1 ht).1
  have h2 := (abs_lt.1 ht).2
  obtain ⟨h3, h4⟩ := hs
  by_contra hc
  push_neg at hc
  rcases le_total 0 t with h | h <;> nlinarith

open Polynomial QOU.Observations.CoulombRadialLadder in
/-- The gradient of the ground state, as a P-wave radial function: `−p · r` (times `e^{−pr}`). -/
theorem grad_ground (p : R) : grad p (lag 1 p 0) = -(C p * X) := by
  have h : lag 1 p 0 = 1 := by simp [lag, lagCoeff]
  rw [h, grad, derivative_one]; ring

/-- **The level identity.** -/
theorem level_term (k y : R) : (k ^ 3 - k) + k * (1 + y ^ 2 - 2 * k * y) = k * (k - y) ^ 2 := by
  ring

end QOU.Observations.CoulombDipoleResolvent
