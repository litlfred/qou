import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Fin

/-!
# `QOU.QuaternionicSpectralResolvents` — Ordered-Ring Spectral Resolvent Carrier

Canonical declaration for `quantum-observable-universe/brings-surface/quaternionic-spectral-resolvents.ts`,
formulated over an ordered commutative ring `R` with abstract `logMap` / `expMap` maps satisfying
the unit-interval sign and round-trip axioms (`epic qou-dk7p` algebraic strangler). The concrete
`ℝ` constructor via `Real.log` / `Real.exp` lives in
`QOU.Transcendental.StandardModel.QuaternionicSpectralResolventsReal`.

-- Ref: [leitner2026] quantum-observable-universe/brings-surface/quaternionic-spectral-resolvents.ts
-/

set_option autoImplicit false

namespace QOU

/-- Data for the quaternionic spectral resolvents over an ordered ring `R` with abstract
logarithm/exponential maps on `(0, 1]`. -/
structure QuaternionicSpectralResolvents (R : Type) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- The modulus `|q|`. -/
  qAbs : R
  /-- `|q| > 0`. -/
  qAbs_pos : 0 < qAbs
  /-- `|q| ≤ 1` (inside the closed unit disc). -/
  qAbs_le_one : qAbs ≤ 1
  /-- Abstract logarithm map on `R`. -/
  logMap : R → R
  /-- Abstract exponential map on `R`. -/
  expMap : R → R
  /-- Non-positivity of `logMap` on `(0, 1]`. -/
  log_nonpos : 0 < qAbs → qAbs ≤ 1 → logMap qAbs ≤ 0
  /-- Round-trip `expMap (logMap |q|) = |q|` on `0 < |q|`. -/
  exp_log : 0 < qAbs → expMap (logMap qAbs) = qAbs
  /-- The radial scale `r`. -/
  r : R
  /-- `r = -logMap |q|`. -/
  r_def : r = -logMap qAbs
  /-- The quaternion carrier. -/
  H : Type
  /-- `H` is a ring. -/
  instH : Ring H
  /-- The imaginary units. -/
  i : H
  j : H
  k : H
  /-- The four spectral resolvents `ω₀,…,ω₃` (as elements of `H`). -/
  ω : Fin 4 → H

namespace QuaternionicSpectralResolvents

variable {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable (W : QuaternionicSpectralResolvents R)

/-- The scale `r = -logMap |q|` is non-negative on `(0, 1]`. -/
theorem r_nonneg : 0 ≤ W.r := by
  rw [W.r_def, neg_nonneg]
  exact W.log_nonpos W.qAbs_pos W.qAbs_le_one

/-- Recovering the modulus from the scale: `|q| = expMap (-r)`. -/
theorem qAbs_eq_exp_neg_r : W.qAbs = W.expMap (-W.r) := by
  rw [W.r_def, neg_neg, W.exp_log W.qAbs_pos]

end QuaternionicSpectralResolvents

end QOU
