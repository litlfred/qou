/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Number density of one nucleon per FCC site

Pure geometry; no measured value enters. An FCC lattice with nearest-neighbour spacing `a` has
conventional cube of side `s = a·√2` holding `4` sites, so the site density `ρ` satisfies
`ρ · s³ = 4`, i.e. `ρ = √2 / a³`.

**Generic part (§7c, any commutative ring `R`, `r : R` with `r * r = 2` standing for `√2`):**
* `nn_sq_dist`: the nearest-neighbour vector `(s/2, s/2, 0)`, doubled to `(s, s, 0)`, has
  squared length `4 a²` when `s = a r`, i.e. neighbour spacing is `a`.
* `site_density_cleared`: `ρ (a r)³ = 4` implies `4 (ρ a³) = 4 r`.
* `site_density_eq`: over a domain with `4 ≠ 0`, `ρ a³ = r`.

**Archimedean instance (`ℝ`):** `siteDensity a = 4 / (a √2)³`, with `siteDensity_eq : = √2 / a³`,
`siteDensity_mul_cube`, strict antitonicity in `a`, and the inverse `a³ = √2 / ρ`.

This is the structural statement used by the Coulomb site sum and the graph pressure radius
(volume per site `a³/√2`). Whether the lattice sites are occupied one-to-one by nucleons is the
modelling premise of those files, not a claim proved here.
-/

namespace QOU.Nuclear.FccSiteDensity

section Generic
variable {R : Type*} [CommRing R]

/-- Doubled nearest-neighbour vector `(s,s,0)` of an FCC cube of side `s = a r`, `r² = 2`,
has squared length `4 a²`: neighbour spacing is `a`. -/
theorem nn_sq_dist (a r : R) (hr : r * r = 2) :
    (a * r) ^ 2 + (a * r) ^ 2 + 0 ^ 2 = 4 * a ^ 2 := by
  have : (a * r) ^ 2 = a ^ 2 * 2 := by
    calc (a * r) ^ 2 = a ^ 2 * (r * r) := by ring
      _ = a ^ 2 * 2 := by rw [hr]
  rw [this]; ring

/-- Cleared form of `ρ = √2 / a³`: four sites per cube of side `a r`. -/
theorem site_density_cleared (a r ρ : R) (hr : r * r = 2)
    (h : ρ * (a * r) ^ 3 = 4) : 4 * (ρ * a ^ 3) = 4 * r := by
  have h3 : (a * r) ^ 3 = a ^ 3 * (2 * r) := by
    calc (a * r) ^ 3 = a ^ 3 * (r * r) * r := by ring
      _ = a ^ 3 * (2 * r) := by rw [hr]; ring
  rw [h3] at h
  calc 4 * (ρ * a ^ 3) = (ρ * (a ^ 3 * (2 * r))) * r := by
        calc 4 * (ρ * a ^ 3) = ρ * a ^ 3 * (2 * (r * r)) := by rw [hr]; ring
          _ = (ρ * (a ^ 3 * (2 * r))) * r := by ring
    _ = 4 * r := by rw [h]

/-- Over a domain with `4 ≠ 0`: `ρ a³ = r`. -/
theorem site_density_eq [IsDomain R] (h4 : (4 : R) ≠ 0) (a r ρ : R) (hr : r * r = 2)
    (h : ρ * (a * r) ^ 3 = 4) : ρ * a ^ 3 = r :=
  mul_left_cancel₀ h4 (site_density_cleared a r ρ hr h)

end Generic

section Ordered
variable {K : Type*} [Semifield K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Site density of the FCC lattice with nearest-neighbour spacing `a`, given `r` standing for `√2`:
four sites per cube of side `a r`. -/
def siteDensityWith (r a : K) : K := 4 / (a * r) ^ 3

theorem siteDensityWith_eq {r a : K} (hr : r * r = 2) (hr0 : 0 < r) (ha : 0 < a) :
    siteDensityWith r a = r / a ^ 3 := by
  unfold siteDensityWith
  have : (a * r) ^ 3 = a ^ 3 * (2 * r) := by
    calc (a * r) ^ 3 = a ^ 3 * (r * r) * r := by ring
      _ = a ^ 3 * (2 * r) := by rw [hr]; ring
  rw [this]
  have h3 : a ^ 3 ≠ 0 := by positivity
  have h2 : a ^ 3 * (2 * r) ≠ 0 := by positivity
  rw [div_eq_div_iff h2 h3]
  calc 4 * a ^ 3 = 2 * a ^ 3 * 2 := by ring
    _ = 2 * a ^ 3 * (r * r) := by rw [hr]
    _ = r * (a ^ 3 * (2 * r)) := by ring

theorem siteDensityWith_mul_cube {r a : K} (hr : r * r = 2) (hr0 : 0 < r) (ha : 0 < a) :
    siteDensityWith r a * a ^ 3 = r := by
  rw [siteDensityWith_eq hr hr0 ha]
  have : a ^ 3 ≠ 0 := by positivity
  exact div_mul_cancel₀ r this

theorem siteDensityWith_pos {r a : K} (hr : r * r = 2) (hr0 : 0 < r) (ha : 0 < a) :
    0 < siteDensityWith r a := by
  rw [siteDensityWith_eq hr hr0 ha]; positivity

theorem siteDensityWith_strictAnti {r a b : K} (hr : r * r = 2) (hr0 : 0 < r) (ha : 0 < a)
    (hab : a < b) : siteDensityWith r b < siteDensityWith r a := by
  have hb : 0 < b := ha.trans hab
  rw [siteDensityWith_eq hr hr0 ha, siteDensityWith_eq hr hr0 hb]
  have : a ^ 3 < b ^ 3 := pow_lt_pow_left₀ hab ha.le (by norm_num)
  exact div_lt_div_of_pos_left hr0 (by positivity) this

/-- Inverse: the spacing giving density `ρ` satisfies `a³ = r / ρ`. -/
theorem cube_spacing_eq_of {r a ρ : K} (hr : r * r = 2) (hr0 : 0 < r) (ha : 0 < a)
    (hρ : siteDensityWith r a = ρ) : a ^ 3 = r / ρ := by
  have hp := siteDensityWith_pos hr hr0 ha
  rw [hρ] at hp
  have := siteDensityWith_mul_cube hr hr0 ha
  rw [hρ] at this
  have hρ0 : ρ ≠ 0 := hp.ne'
  rw [eq_div_iff hρ0, mul_comm]
  exact this

end Ordered

end QOU.Nuclear.FccSiteDensity
