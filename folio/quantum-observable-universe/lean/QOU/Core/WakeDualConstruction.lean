import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.CharZero.Defs

/-!
# The wake as the dual of a dispersion relation (algebraic core)

Scope (b)/(a) as stated in `docs/audits/2026-12-12-wake-dual-of-dispersion.md`. No measured value
enters: `g`, `U`, `c` are variables. The physical premise (a medium with a wave speed, and for the
gravity wake a restoring constant `g`) is NOT supplied here; every statement is an identity or an
inequality over a field.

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
variable {R : Type*} [Field R]

/-- Deep-water dispersion: from `ω² = g k` and the differentiated relation `2 ω ω' = g`,
the group velocity is `ω' = ω / (2 k)`, half of the phase velocity `ω / k`. -/
theorem group_velocity_half_phase [CharZero R] {ω ω' g k : R} (hω : ω ≠ 0) (hk : k ≠ 0)
    (hdisp : ω ^ 2 = g * k) (hdiff : 2 * ω * ω' = g) :
    ω' = (ω / k) / 2 := by
  have h : ω * (2 * ω' * k - ω) = 0 := by
    have : 2 * ω * ω' * k = ω ^ 2 := by rw [hdiff, hdisp]
    linear_combination this
  have h3 : 2 * ω' * k - ω = 0 := (mul_eq_zero.mp h).resolve_left hω
  have h2 : (2 : R) ≠ 0 := by norm_num
  field_simp
  linear_combination h3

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

/-- Mach cone: a cone point at distance `U t` along the track with wave radius `c t`
has `sin α = c / U`. -/
theorem mach_sin {U c t : R} (hU : U ≠ 0) (ht : t ≠ 0) : (c * t) / (U * t) = c / U := by
  field_simp

/-- Option 1 (healing length, no mass): write `b = c² ℓ²`. Then stationarity reads
`(ℓ k)² = (v / c)² - 1`: in units of `ℓ` the wake depends only on the ratio `v / c`; `ℓ` sets
the scale, and no mass enters the shape. -/
theorem stationary_healing {ω v c ℓ k : R} (hc : c ≠ 0) (hk : k ≠ 0) (hω : ω = v * k)
    (hdisp : ω ^ 2 = c ^ 2 * k ^ 2 + (c ^ 2 * ℓ ^ 2) * k ^ 4) :
    (ℓ * k) ^ 2 = (v / c) ^ 2 - 1 := by
  have h := stationary_bogoliubov hk hω hdisp
  field_simp
  linear_combination h

/-- Relational, finite version (filtration level `n`): on an eigenmode `Δ a = -λ a` of the finite
graph Laplacian, the linearised hydrodynamic equation
`ρ̈ = c² Δ ρ - (1/2) Δ² ρ` (Q taken as the relational `-Δa/a`, mobility and Q-weight both the
single edge weight `κ`) gives `ω² = c² λ + λ² / 2`. No mass appears: the coefficient `1/2` is
a pure number and `b` is absorbed into the spectrum `λ`. -/
theorem relational_dispersion {ρ ω c l : R} (hρ : ρ ≠ 0)
    (hdisp : -(ω ^ 2) * ρ = c ^ 2 * (-l * ρ) - (1 / 2) * (l ^ 2 * ρ)) :
    ω ^ 2 = c ^ 2 * l + l ^ 2 / 2 := by
  have h : ρ * (ω ^ 2 - (c ^ 2 * l + l ^ 2 / 2)) = 0 := by linear_combination -hdisp
  have := (mul_eq_zero.mp h).resolve_left hρ
  linear_combination this

end Generic

section Ordered
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Gravity wake: for every `s = sin² ψ ∈ [0,1]`, `tan² α = s (1-s)/(1+s)² ≤ 1/8`. -/
theorem tan_sq_le_eighth {s : R} (hs : 0 ≤ s) :
    s * (1 - s) / (1 + s) ^ 2 ≤ 1 / 8 := by
  have hpos : 0 < (1 + s) ^ 2 := by positivity
  rw [div_le_div_iff₀ hpos (by norm_num)]
  nlinarith [sq_nonneg (3 * s - 1)]

/-- The bound is attained at `s = 1/3`. -/
theorem tan_sq_eq_eighth_at_third : (1 / 3 : R) * (1 - 1 / 3) / (1 + 1 / 3) ^ 2 = 1 / 8 := by
  norm_num

/-- Uniqueness of the maximiser: equality forces `s = 1/3`. -/
theorem tan_sq_eq_eighth_iff {s : R} (hs : 0 ≤ s) :
    s * (1 - s) / (1 + s) ^ 2 = 1 / 8 ↔ s = 1 / 3 := by
  have hpos : 0 < (1 + s) ^ 2 := by positivity
  rw [div_eq_div_iff hpos.ne' (by norm_num)]
  constructor
  · intro h
    have : (3 * s - 1) ^ 2 = 0 := by nlinarith
    have : 3 * s - 1 = 0 := by simpa using this
    linarith
  · intro h; subst h; norm_num

/-- `sin² α` from `tan² α = 1/8`: `sin² α = tan²/(1+tan²) = 1/9`. -/
theorem sin_sq_of_tan_sq_eighth {t : R} (h : t = 1 / 8) : t / (1 + t) = 1 / 9 := by
  subst h; norm_num

/-- Landau-type criterion: with `b > 0`, a stationary wave `k ≠ 0` of the quantum-pressure
dispersion exists only if `v² ≥ c²`; no wake pattern below the wave speed. -/
theorem landau_criterion {ω v c b k : R} (hb : 0 < b) (hk : k ≠ 0) (hω : ω = v * k)
    (hdisp : ω ^ 2 = c ^ 2 * k ^ 2 + b * k ^ 4) : c ^ 2 ≤ v ^ 2 := by
  have h := stationary_bogoliubov hk hω hdisp
  have : 0 < b * k ^ 2 := by positivity
  linarith

end Ordered

end QOU.Core.WakeDual
