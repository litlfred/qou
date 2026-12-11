import QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand.HasDerivAtMassR

/-!
# RingMassLinkingThreeStrand: the archimedean step

The algebraic part of this module lives in `QOU.Core.RingMassLinkingThreeStrand` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `hasDerivAt_genR` (kept with it, because their statements or proofs are analytic or use it: `hasDerivAt_rhoR`, `hasDerivAt_traceR`, `hasDerivAt_massR`, `uAtOne_eq`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `RingMassLinkingThreeStrand/`, one
archimedean step each (issue #12834).

Archimedean step: T3 uAtOne_eq
-/

namespace QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand

open QOU.Observations.RingMassLinkingThreeStrand QOU.QBeta.WeightSpaceMarkov
/-- **`U(1) = −m′(1)/m(1) = (3/2)·linkSum = 3·lk`** for every three-strand word. -/
theorem uAtOne_eq (w : List Letter) :
    -(deriv (massR w) 1) / massR w 1 = 3 / 2 * (linkSum w : ℝ) := by
  rw [(hasDerivAt_massR w).deriv, massR_one]
  have h2 := two_mul_m1 w
  have hpos : (0 : ℝ) < m0 w := by
    rw [m0_eq]; push_cast; positivity
  rw [div_eq_iff hpos.ne']
  have : (2 : ℝ) * m1 w = -3 * m0 w * linkSum w := by exact_mod_cast h2
  linarith

end QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
