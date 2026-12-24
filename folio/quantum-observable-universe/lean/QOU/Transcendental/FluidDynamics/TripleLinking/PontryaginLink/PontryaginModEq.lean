import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.Link3SphMap

/-!
# Pontryagin's invariant of three-component links: `pontryagin_modEq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `pontryagin_modEq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- **Pontryagin's invariant of two links is defined modulo `2 gcd (p, q, r)`**: the values `n` of `ν(g_L, g_L')` form one residue class. -/
theorem pontryagin_modEq {g : E3 → E3} {L' : Link3} {p q r : ℤ} (h : L'.HasLinking p q r) {n : ℤ} (hn : IsPontryagin g L'.char n) (n' : ℤ) :
    IsPontryagin g L'.char n' ↔ n' ≡ n [ZMOD 2 * Int.gcd p (Int.gcd q r)] := isPontryagin_iff (Link3.sphMap h) hn n'

end QOU.TripleLinking
