import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.AnnulusPullbackEventuallyEq
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 6 of 9: `two_pi_I_ne_zero`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_pi_I_ne_zero
-/

open Filter Topology

namespace EllipticAnnulusDescent

open Complex Real

theorem two_pi_I_ne_zero : (2 * (π : ℂ) * I) ≠ 0 := by
  simp [Real.pi_ne_zero, I_ne_zero]

end EllipticAnnulusDescent
