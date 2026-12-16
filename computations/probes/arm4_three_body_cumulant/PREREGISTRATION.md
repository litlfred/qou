# Preregistration: the sign of production's connected 3-body cumulant (bean qou-edt7)

**Date:** 2026-12-15. Pushed before the probe code exists. This was approved on the owner's card "Run preregistered probes on three production-relevant research gaps now?", where they tapped "A. Probe 3 production gaps".

## Question

Bean qou-edt7 shows that neither corpus assembly can give a positive connected 3-body cumulant. The Mayer form W = 1 − Π f gives b3 < 0, and the pairwise-additive log form gives b3 = 0 exactly. Nature gives b3 > 0. Since 2026-12-10 the production binding is arm_4 (#13354), which is neither of those assemblies: its light sector uses simplicial face, tetrahedron and K4 terms. This probe measures the sign that arm_4 gives.

## Definitions (fixed)

The Ursell cumulants are defined from the binding of the lightest nuclei, the same way the bean defines them from AME2020:

* b2 = B(²H)
* b3 = B̄(A = 3) − 3·b2, where B̄(A = 3) = [B(³H) + B(³He)]/2
* b4 = B(⁴He) − 6·b2 − 4·b3

The model values are taken from production's own producer (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`), run unchanged. The map read is arm_4's per-nuclide binding map. The comparison values are computed with the same formulas from AME2020 total binding energies, which gives b2 = 2.2246, b3 = +1.4262 and b4 = +9.2434 MeV.

## Reported, with no selection

* Report b2, b3 and b4 for arm_4 and for AME2020, with their signs.
* Name the arm_4 terms responsible for b3: the light-sector term split, which the producer exposes.

## Verdict rule (fixed now)

* If b3(arm_4) > 0, arm_4 already escapes the trilemma, and the bean's "neither assembly" statement no longer covers production.
* If b3(arm_4) ≤ 0, the trilemma still binds production.

Whatever the size of b3, it is reported and nothing is tuned. No measured value enters a model number. There is no content block, no Lean and no wiring.
