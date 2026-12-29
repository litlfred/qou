/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.EqConstMulOfSameThetaMultiplierPuncturedBall
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Multiplicative Elliptic Liouville and Theta-Multiplier Rigidity on `ℂ*`

Tier-A complex-analysis lemmas on the multiplicative elliptic curve `ℂ* / p^ℤ` (`1 < ‖p‖`),
using zero modular-form or additive lattice machinery:

* `mul_periodic_zpow` — multiplicative periodicity `f (p * z) = f z` on `ℂ*` iterates to all
  integer powers `f (p ^ k * z) = f z`.
* `exists_zpow_mem_closedAnnulus` — every `z ≠ 0` scales by `p ^ (-k)` into the compact
  fundamental annulus `1 ≤ ‖w‖ ≤ ‖p‖`.
* `const_of_differentiableOn_compl_zero_mul_periodic` — **Multiplicative Liouville's first
  theorem**: a holomorphic function on `ℂ*` satisfying `f (p * z) = f z` (`1 < ‖p‖`) is constant
  on `ℂ*` (pull back along `Complex.exp` to a bounded entire function and apply Liouville).
* `isPreconnected_puncturedBall` — any punctured open disc `ball 0 R \ {0}` (`0 < R`) is
  preconnected in `ℂ` (image of `{u | u.re < log R}` under `Complex.exp`).
* `const_of_differentiableOn_puncturedBall_mul_periodic` — **Local-to-global multiplicative
  constancy**: a holomorphic function on `ball 0 R \ {0}` (`0 < R`) satisfying `U (p * z) = U z`
  whenever `z ≠ 0` and `‖p * z‖ < R` (`1 < ‖p‖`) is constant on `ball 0 R \ {0}` (attains its
  global norm maximum on the interior compact annulus `closedAnnulus (R/(2‖p‖)) (R/2)`, then
  `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`).
* `analyticOnNhd_dslope` — `dslope f w₀` preserves `AnalyticOnNhd ℂ` on any set `U`.
* `eq_const_mul_of_same_theta_multiplier_puncturedBall` — **Theta-multiplier divisor rigidity**:
  if `Φ` (holomorphic on `ball 0 R \ {0}`) and `Θ` (holomorphic on `ℂ*` with simple zero orbit
  `p^ℤ · w₀`) share the theta multiplier `z ↦ m * z` (`1 < ‖p‖`, `m ≠ 0`), then `Φ = c • Θ` on
  `ball 0 R \ {0}` for a constant `c : ℂ` (vanishing of the single-pole annulus contour integral
  of `Φ / (z * Θ)` forces `Φ` to vanish along `p^ℤ · w₀`, making `Φ / Θ` removable and
  `p`-periodic, hence constant).

## References

* [ahlfors1979] Ahlfors, *Complex Analysis*, 3rd ed., Ch. 4–7 (maximum modulus, removable
  singularities, Liouville's theorems).
* [sauloy2000] Sauloy, *Systèmes aux q-différences singuliers réguliers*, Astérisque 296 (2004) /
  arXiv:math/0010132 (multiplicative elliptic curves `ℂ* / q^ℤ` and Jacobi theta quotients).

This file is split into a chain under `MultiplicativeEllipticLiouville/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

set_option autoImplicit false

open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding

namespace MultiplicativeEllipticLiouville

/-- Multiplicative `p`-periodicity on `ℂ \ {0}` propagates to all integer powers `p ^ k`. -/
theorem mul_periodic_zpow {f : ℂ → ℂ} {p : ℂ} (hp : p ≠ 0)
    (hper : ∀ z : ℂ, z ≠ 0 → f (p * z) = f z) (k : ℤ) {z : ℂ} (hz : z ≠ 0) :
    f (p ^ k * z) = f z := by
  induction k using Int.induction_on with
  | zero => simp
  | succ n ih =>
    have hpow : p ^ ((n : ℤ) + 1) * z = p * (p ^ (n : ℤ) * z) := by
      rw [zpow_add_one₀ hp, mul_comm (p ^ (n : ℤ)) p, mul_assoc]
    rw [hpow, hper _ (mul_ne_zero (zpow_ne_zero _ hp) hz), ih]
  | pred n ih =>
    have hne : p ^ (-(n : ℤ) - 1) * z ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hz
    have hstep : p * (p ^ (-(n : ℤ) - 1) * z) = p ^ (-(n : ℤ)) * z := by
      rw [← mul_assoc, mul_comm p _, ← zpow_add_one₀ hp]
      congr 2
      omega
    rw [← hper _ hne, hstep, ih]
end MultiplicativeEllipticLiouville
