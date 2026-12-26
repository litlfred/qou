import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
# The wake as the dual of a dispersion relation (algebraic core)

Scope (b)/(a) as stated in `docs/audits/2026-12-12-wake-dual-of-dispersion.md`. No measured value
enters: `g`, `U`, `c` are variables. The physical premise (a medium with a wave speed, and for the
gravity wake a restoring constant `g`) is NOT supplied here; every statement is a division-free identity or
inequality over a commutative ring (a domain where cancellation is used), per §7c.

Dual construction, in the frame of the boat moving at speed `U`:

* a wave with normal at angle `ψ` to the track is stationary iff `U cos ψ = ω / k`
  (`ω(k) = U · k` on the covector `k`);
* the wake point reached along the group-velocity ray from the waves of normal angle `ψ` makes
  an angle `α` with the track.

Gravity waves, `ω² = g k`: group velocity is half the phase velocity, and
`tan² α = s (1 - s) / (1 + s)²` with `s = sin² ψ`. The bound `tan² α ≤ 1/8` is the identity
`(1 + s)² - 8 s (1 - s) = (3 s - 1)²`, attained at `s = 1/3`, giving `sin² α = 1/9`
(`α ≈ 19.47°`, the numeral stays out of the Lean).

Mach cone (aether wave speed `c`, non-dispersive): `sin α = c / U`.
-/

namespace QOU.Core.WakeDual

section Generic
variable {R : Type*} [CommRing R] [IsDomain R]

/-- Deep-water dispersion: from `ω² = g k` and the differentiated relation `2 ω ω' = g`,
the group velocity satisfies `2 ω' k = ω`, i.e. `ω' = (ω / k) / 2`, half of the phase velocity
`ω / k` (stated division-free). -/
theorem group_velocity_half_phase {ω ω' g k : R} (hω : ω ≠ 0)
    (hdisp : ω ^ 2 = g * k) (hdiff : 2 * ω * ω' = g) :
    2 * ω' * k = ω := by
  have h : ω * (2 * ω' * k - ω) = 0 := by
    have : 2 * ω * ω' * k = ω ^ 2 := by rw [hdiff, hdisp]
    linear_combination this
  have h3 : 2 * ω' * k - ω = 0 := (mul_eq_zero.mp h).resolve_left hω
  linear_combination h3

omit [IsDomain R] in
/-- The key polynomial identity behind the 19.47° bound. -/
theorem cusp_identity (s : R) :
    (1 + s) ^ 2 - 8 * (s * (1 - s)) = (3 * s - 1) ^ 2 := by ring

/-- Bogoliubov-type dispersion `ω² = c² k² + b k⁴` (Madelung quantum pressure as restoring force):
the stationary condition `ω = v k` (with `v = U cos ψ`) gives `b k² = v² - c²` for `k ≠ 0`. -/
theorem stationary_bogoliubov {ω v c b k : R} (hk : k ≠ 0) (hω : ω = v * k)
    (hdisp : ω ^ 2 = c ^ 2 * k ^ 2 + b * k ^ 4) : b * k ^ 2 = v ^ 2 - c ^ 2 := by
  subst hω
  have h : k ^ 2 * (b * k ^ 2 - (v ^ 2 - c ^ 2)) = 0 := by linear_combination -hdisp
  have hk2 : k ^ 2 ≠ 0 := pow_ne_zero 2 hk
  rcases mul_eq_zero.mp h with h1 | h1
  · exact absurd h1 hk2
  · linear_combination h1

omit [IsDomain R] in
/-- Mach cone: a cone point at distance `U t` along the track with wave radius `c t`
has `sin α = c / U`; stated as equality of the cross-products `(c t) U = c (U t)`, i.e. the
ratio `(c t) / (U t)` is independent of `t`. -/
theorem mach_sin (U c t : R) : (c * t) * U = c * (U * t) := by ring

/-- Option 1 (healing length, no mass): write `b = c² ℓ²`. Then stationarity reads
`(ℓ k)² c² = v² - c²`, i.e. `(ℓ k)² = (v / c)² - 1`: in units of `ℓ` the wake depends only on
the ratio `v / c`; `ℓ` sets the scale, and no mass enters the shape. -/
theorem stationary_healing {ω v c ℓ k : R} (hk : k ≠ 0) (hω : ω = v * k)
    (hdisp : ω ^ 2 = c ^ 2 * k ^ 2 + (c ^ 2 * ℓ ^ 2) * k ^ 4) :
    (ℓ * k) ^ 2 * c ^ 2 = v ^ 2 - c ^ 2 := by
  have h := stationary_bogoliubov hk hω hdisp
  linear_combination h

/-- Relational, finite version (filtration level `n`): on an eigenmode `Δ a = -λ a` of the finite
graph Laplacian, the linearised hydrodynamic equation
`ρ̈ = c² Δ ρ - (1/2) Δ² ρ` (Q taken as the relational `-Δa/a`, mobility and Q-weight both the
single edge weight `κ`), cleared of the factor `2`, gives `2 ω² = 2 c² λ + λ²`, i.e.
`ω² = c² λ + λ² / 2`. No mass appears: the coefficient `1/2` is a pure number and `b` is
absorbed into the spectrum `λ`. -/
theorem relational_dispersion {ρ ω c l : R} (hρ : ρ ≠ 0)
    (hdisp : 2 * (-(ω ^ 2) * ρ) = 2 * (c ^ 2 * (-l * ρ)) - l ^ 2 * ρ) :
    2 * ω ^ 2 = 2 * (c ^ 2 * l) + l ^ 2 := by
  have h : ρ * (2 * ω ^ 2 - (2 * (c ^ 2 * l) + l ^ 2)) = 0 := by linear_combination -hdisp
  have := (mul_eq_zero.mp h).resolve_left hρ
  linear_combination this

end Generic

section Ordered
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Gravity wake: for every `s = sin² ψ ∈ [0,1]`, `tan² α = s (1-s)/(1+s)² ≤ 1/8` (the
inequality `8 s (1 - s) ≤ (1 + s)²` holds for every `s`), stated division-free as `8 s (1 - s) ≤ (1 + s)²`. -/
theorem tan_sq_le_eighth {s : R} :
    8 * (s * (1 - s)) ≤ (1 + s) ^ 2 := by
  nlinarith [sq_nonneg (3 * s - 1)]

/-- The bound is attained at `s = 1/3`, i.e. `3 s = 1`. -/
theorem tan_sq_eq_eighth_at_third {s : R} (h : 3 * s = 1) :
    8 * (s * (1 - s)) = (1 + s) ^ 2 := by
  have : s = 1 - 2 * s := by linear_combination h
  nlinarith [h]

/-- Uniqueness of the maximiser: equality forces `3 s = 1`. -/
theorem tan_sq_eq_eighth_iff {s : R} :
    8 * (s * (1 - s)) = (1 + s) ^ 2 ↔ 3 * s = 1 := by
  constructor
  · intro h
    have h1 : (3 * s - 1) ^ 2 = 0 := by linear_combination -h
    have h2 : 3 * s - 1 = 0 := by simpa using h1
    linear_combination h2
  · intro h
    have h2 : (3 * s - 1) ^ 2 = 0 := by rw [show 3 * s - 1 = 0 by linear_combination h]; ring
    linear_combination -h2

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `sin² α` from `tan² α = 1/8`: `sin² α = tan²/(1+tan²) = 1/9`; division-free,
`8 t = 1` implies `9 t = 1 + t`. -/
theorem sin_sq_of_tan_sq_eighth {t : R} (h : 8 * t = 1) : 9 * t = 1 + t := by
  linear_combination h

/-- Landau-type criterion: with `b > 0`, a stationary wave `k ≠ 0` of the quantum-pressure
dispersion exists only if `v² ≥ c²`; no wake pattern below the wave speed. -/
theorem landau_criterion {ω v c b k : R} (hb : 0 < b) (hk : k ≠ 0) (hω : ω = v * k)
    (hdisp : ω ^ 2 = c ^ 2 * k ^ 2 + b * k ^ 4) : c ^ 2 ≤ v ^ 2 := by
  have h := stationary_bogoliubov hk hω hdisp
  have : 0 < b * k ^ 2 := by positivity
  linarith

end Ordered

end QOU.Core.WakeDual
