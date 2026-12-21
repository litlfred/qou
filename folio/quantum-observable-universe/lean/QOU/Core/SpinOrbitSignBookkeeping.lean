/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bookkeeping for the sign of the spin–orbit constant (bean `qou-zf2b`, Conditional)

Companion to `QOU.Core.DiracCoulombLevelReduction` (bean `qou-zf1b`). That file carries the
radial Dirac pair as a named input (H1′). This file proves the ring-level identities that turn
that pair into the sign of the spin–orbit constant. It never touches the pair itself, so every
consequence for physics is **Conditional on H1′** and never Derived. The exact elimination of
the small component, for an arbitrary potential, is in
`computations/probes/zeta_sign_dirac/` (outcome (a)). No measured value enters.

* `kappa_sq_upper`: `κ(κ+1) = l(l+1)` for `κ = −(l+1)` (`j = l+½`). For `κ = l` (`j = l−½`) it
  holds literally, so both channels share the orbital term.
* `spin_orbit_upper`, `spin_orbit_lower`: with `J = 2j`, `J(J+2) − 4l(l+1) − 3 = −4(κ+1)`, i.e.
  `L·S = −(κ+1)`, fraction-free.
* `kappa_split`: with `G = r g`, a derivation with `D r = 1`, and `r t = 1` (`t = 1/r`), the term
  `D G + κ t G` is `r D g + (κ+1) t G`. Only the `(κ+1)` piece depends on `κ` beyond `κ(κ+1)`.
  The elimination then reads it as `V_so = (V′/(2c²r)) L·S`.
* `nu_lower_lt`, `hydrogen_upper_above`: for `ν₋² = l² − α²`, `ν₊² = (l+1)² − α²` with `α² > 0`,
  `ν₋ < l` and `ν₊ > ν₋ + 1`. So at fixed `n, l` the shifted index `N = n_r + ν` of `j = l+½`
  exceeds that of `j = l−½`.
* `level_sq_diff`, `level_sq_strictMono`: from `E²(N² + α²) = N²`, the level is increasing in
  `N`, so `j = l+½` lies above `j = l−½`. This is the sign of the hydrogenic fine structure.

Stated over a commutative ring, or a strictly ordered commutative ring where order is needed.
Nothing here is archimedean.
-/

namespace QOU.Core.SpinOrbitSignBookkeeping

section Ring

variable {R : Type*} [CommRing R]

/-- `κ = −(l+1)` (`j = l+½`) carries the orbital term `l(l+1)`. -/
theorem kappa_sq_upper (l : R) : (-(l + 1)) * (-(l + 1) + 1) = l * (l + 1) := by ring

/-- `L·S = −(κ+1)` for `j = l+½`, `κ = −(l+1)`, in the scaled form `J = 2j = 2l+1`. -/
theorem spin_orbit_upper (l J κ : R) (hJ : J = 2 * l + 1) (hκ : κ = -(l + 1)) :
    J * (J + 2) - 4 * (l * (l + 1)) - 3 = -4 * (κ + 1) := by
  subst hJ hκ; ring

/-- `L·S = −(κ+1)` for `j = l−½`, `κ = l`, in the scaled form `J = 2j = 2l−1`. -/
theorem spin_orbit_lower (l J κ : R) (hJ : J = 2 * l - 1) (hκ : κ = l) :
    J * (J + 2) - 4 * (l * (l + 1)) - 3 = -4 * (κ + 1) := by
  subst hJ hκ; ring

/-- The `κ`-split of the coupling term. `G = r g`, `D G = g + r D g` (Leibniz with `D r = 1`)
and `r t = 1` give `D G + κ t G = r D g + (κ+1) t G`. -/
theorem kappa_split (r t g G DG Dg κ : R) (hG : G = r * g) (hDG : DG = g + r * Dg)
    (hrt : r * t = 1) :
    DG + κ * t * G = r * Dg + (κ + 1) * t * G := by
  subst hG hDG
  linear_combination (-g) * hrt

/-- From `E²(N² + α²) = N²` at two indices: the difference of the squared levels, times the
two denominators, is `α²(N₂² − N₁²)`. -/
theorem level_sq_diff (a2 N1 N2 E1 E2 : R) (h1 : E1 ^ 2 * (N1 ^ 2 + a2) = N1 ^ 2)
    (h2 : E2 ^ 2 * (N2 ^ 2 + a2) = N2 ^ 2) :
    (E2 ^ 2 - E1 ^ 2) * (N1 ^ 2 + a2) * (N2 ^ 2 + a2) = a2 * (N2 ^ 2 - N1 ^ 2) := by
  linear_combination (N1 ^ 2 + a2) * h2 - (N2 ^ 2 + a2) * h1

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `ν₋ < l` when `ν₋² = l² − α²`, `α² > 0`, `0 ≤ ν₋`, `0 ≤ l`. -/
theorem nu_lower_lt (l a2 νm : R) (hl : 0 ≤ l) (hνm : 0 ≤ νm) (ha : 0 < a2)
    (h : νm ^ 2 = l ^ 2 - a2) : νm < l := by
  by_contra hc
  push_neg at hc
  nlinarith [mul_le_mul hc hc hl hνm]

/-- **Hydrogenic ordering of the shifted index.** With `ν₋² = l² − α²`, `ν₊² = (l+1)² − α²`,
`α² > 0` and non-negative roots, `ν₊ > ν₋ + 1`. So `N = n_r + ν` is larger for `j = l+½`
(`n_r = n − l − 1`) than for `j = l−½` (`n_r = n − l`). -/
theorem hydrogen_upper_above (l a2 νm νp : R) (hl : 0 ≤ l) (hνm : 0 ≤ νm) (hνp : 0 ≤ νp)
    (ha : 0 < a2) (hm : νm ^ 2 = l ^ 2 - a2) (hp : νp ^ 2 = (l + 1) ^ 2 - a2) :
    νm + 1 < νp := by
  have hlt := nu_lower_lt l a2 νm hl hνm ha hm
  by_contra hc
  push_neg at hc
  have h0 : 0 ≤ νm + 1 := by linarith
  nlinarith [mul_le_mul hc hc hνp h0]

/-- **The level increases with the index.** For `0 ≤ N₁ < N₂`, `α² > 0` and
`E²(N² + α²) = N²` at both, `E₁² < E₂²`. -/
theorem level_sq_strictMono (a2 N1 N2 E1 E2 : R) (ha : 0 < a2) (hN1 : 0 ≤ N1) (hN : N1 < N2)
    (h1 : E1 ^ 2 * (N1 ^ 2 + a2) = N1 ^ 2) (h2 : E2 ^ 2 * (N2 ^ 2 + a2) = N2 ^ 2) :
    E1 ^ 2 < E2 ^ 2 := by
  have hd := level_sq_diff a2 N1 N2 E1 E2 h1 h2
  have hp1 : 0 < N1 ^ 2 + a2 := by positivity
  have hp2 : 0 < N2 ^ 2 + a2 := by positivity
  have hsq : N1 ^ 2 < N2 ^ 2 := by nlinarith
  have hrhs : 0 < a2 * (N2 ^ 2 - N1 ^ 2) := mul_pos ha (by linarith)
  have hprod : 0 < (N1 ^ 2 + a2) * (N2 ^ 2 + a2) := mul_pos hp1 hp2
  by_contra hc
  push_neg at hc
  have : (E2 ^ 2 - E1 ^ 2) * ((N1 ^ 2 + a2) * (N2 ^ 2 + a2)) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) hprod.le
  nlinarith [hd]

end Ordered

end QOU.Core.SpinOrbitSignBookkeeping
