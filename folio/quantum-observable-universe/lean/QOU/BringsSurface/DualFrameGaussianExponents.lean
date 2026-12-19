/-
# Dual-frame Gaussian exponent identities — the exact algebraic core of
# the (REP) kernel family's one-Gaussian structure

The KSel-3 modular-double audit
(`docs/audits/2026-08-01-ksel3-modular-double-covariance.md` §2) proved
two sympy-exact identities that carry the entire "one Gaussian in dual
frames" structure of the balanced-kernel continuum:

* **M1 (lattice-Gaussian completion of the square).** With kernel-base
  log `L = ln q̃`, translate log `uln = ln u`, lattice point
  `t_j = uln + j·L`, center `μ̂ = −L/2` and variance `σ² = L`, the
  atomic B-factor mass exponent is the sampled Gaussian:
  `−(t_j − μ̂)²/(2L) = −L·j(j+1)/2 − j·uln − (uln + L/2)²/(2L)` — the
  `j`-dependence is exactly the atomic mass exponent, the `j`-free
  remainder is the translate-dependent constant `C(u)`. Hence every
  member of the `u`-continuum is a lattice sampling of the SAME
  Gaussian, which is the a.c. log-normal B-factor.
* **M2 (dual-mode moment shift).** For the `m`-th Poisson dual mode the
  complex shift is `z = k + d` with `d·L = 2πi m`; the Gaussian
  exponential-moment exponent splits EXACTLY as
  `z·μ̂ + z²L/2 = L·k(k−1)/2 + (d·μ̂ + d²L/2) + k·(d·L)`:
  a mode-independent moment ladder `L·k(k−1)/2`, a `k`-independent
  mode mass, and the integer cross term `k·d·L = 2πi mk` (killed by
  `e^{2πimk} = 1` at the exponential level). Mechanism: `σ² = L`, the
  variance equals the lattice step. Consequence: every dual mode
  carries the same normalized moment ladder — the balanced moment
  functional is blind to the whole dual-mode sector, which is the
  (REP) indeterminacy continuum.

This module proves both identities sorry-free over a generic field
with `2 ≠ 0` (the identities divide by 2, so characteristic 2 is
honestly excluded; §7c: the identities are polynomial/rational in the
exponent data; no archimedean input — `exp`, reality and positivity of dual coefficients
stay wall-side and are NOT formalized here, per the audit's honest gap
list).

-- Ref: [leitner2026] docs/audits/2026-08-01-ksel3-modular-double-covariance.md §2;
--      docs/audits/2026-08-01-rep-jackson-identification.md §3;
--      predicted-spectra, conj:schwinger-measure-computational-time.
-/

import Mathlib.Algebra.Group.Invertible.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.AlgebraicSubstrate.DualFrameGaussianExponents

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- **M1 — lattice-Gaussian completion of the square.** The Gaussian
exponent at the lattice point `t_j = uln + j·L`, with center
`μ̂ = −L/2` (`⅟(2 : K)`) and variance `σ² = L` (`L : Kˣ`), equals the atomic B-factor mass
exponent `−L·j(j+1)/2 − j·uln` plus the `j`-independent translate
constant `−(uln + L/2)²/(2L)`. This is the exact statement that the
whole `u`-translate atomic continuum samples ONE Gaussian — the a.c.
log-normal member. -/
theorem lattice_gaussian_complete_square (L : Kˣ) (uln j : K) :
    -((uln + j * (L : K)) - (-((L : K) * ⅟(2 : K)))) ^ 2 * (⅟(2 : K) * (↑L⁻¹ : K))
      = (-((L : K) * (j * (j + 1))) * ⅟(2 : K) - j * uln)
        + (-(uln + (L : K) * ⅟(2 : K)) ^ 2 * (⅟(2 : K) * (↑L⁻¹ : K))) := by
  linear_combination
    -(j * uln + j * (L : K) * ⅟(2 : K)) * ((L : K) * (↑L⁻¹ : K)) * mul_invOf_self (2 : K)
      - (j * uln + j * (L : K) * ⅟(2 : K) + j ^ 2 * (L : K) * ⅟(2 : K)) * L.mul_inv

/-- **M2 — dual-mode moment shift.** For the complex shift `z = k + d`
(`d` the dual-mode shift, `d·L = 2πi m` in the wall-side reading), the
Gaussian exponential-moment exponent with `μ̂ = −L/2`, `σ² = L` splits
exactly into (i) the mode-independent moment ladder `L·k(k−1)/2`,
(ii) the `k`-independent mode mass `d·μ̂ + d²L/2`, and (iii) the cross
term `k·(d·L)` — an integer multiple of `2πi` in the wall-side
reading, invisible to the exponential. The algebraic mechanism is
`variance = lattice step`. -/
theorem dual_mode_moment_shift (L k d : K) :
    (k + d) * (-(L * ⅟(2 : K))) + (k + d) ^ 2 * L * ⅟(2 : K)
      = L * (k * (k - 1)) * ⅟(2 : K) + (d * (-(L * ⅟(2 : K))) + d ^ 2 * L * ⅟(2 : K))
        + k * (d * L) := by
  linear_combination (k * d * L) * mul_invOf_self (2 : K)

/-- **M1 restated on the mass side** (rearrangement of
`lattice_gaussian_complete_square`): the atomic mass exponent is the
sampled Gaussian minus the translate constant — the form used when
reading the continuum as samplings. -/
theorem atomic_mass_exponent_eq_sampled_gaussian (L : Kˣ) (uln j : K) :
    -((L : K) * (j * (j + 1))) * ⅟(2 : K) - j * uln
      = -((uln + j * (L : K)) - (-((L : K) * ⅟(2 : K)))) ^ 2 * (⅟(2 : K) * (↑L⁻¹ : K))
        - (-(uln + (L : K) * ⅟(2 : K)) ^ 2 * (⅟(2 : K) * (↑L⁻¹ : K))) := by
  linear_combination -lattice_gaussian_complete_square L uln j

end QOU.AlgebraicSubstrate.DualFrameGaussianExponents
