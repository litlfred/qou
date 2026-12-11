---
thread: Restate RH inside QOU in Lean
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM6NhBgrQehrPrA5vVAjLPvD
state: working
updated: 2026-12-11T14:20Z
---
# Restate RH inside QOU in Lean

## Goal and state
This thread restates RH inside QOU, in Lean, with as little analysis as possible. RH is open: nothing proves it, and no RH-equivalent class has an instance. All 20 thread PRs are on main (Dec 5; six were rebuilt in merge train #11812). Proved: Kummer in full, Hasse continuation, Carlson and the ζ growth bound, Tate local factors, Gauss multiplication, the Eisenstein U-relation for all k, B₃/Z ≅ PSL₂(ℤ), log p independence, the Kowalski algebraic core, and Hasse–Davenport for m = 1, 2. Named or cited: Rohrlich–Lang (proved for denominators 1, 2, 3, 4, 6 from cited theorems; 5 and 12 are open in the literature), LI, Weil's criterion, Katz monodromy, Selberg 1/4, BraidPeriodConjecture.

## Open PRs and branches
No open PRs. The qou-rhs1 debt branches (claude/rhs1-*) are superseded by main and should not be merged. Local scratch branches are pushed under claude/rh-scratch-2026-12-11/* for safekeeping only.

## Next derivation step
Hasse–Davenport for general m ≥ 3, named in QOU/Transcendental/Zeta/GammaGaussSpectralDual.lean. Then keep paying down qou-rhs1: current per-theorem debt is CarlsonTheorem 16, HasseConvergence 13, GammaMultiplication 11, ZetaGrowth 7, ContinuationBoundary 6, PadicZetaKummer 6, SpectralLinearIndependence 5, WeilPositivity 5.

## Waiting on Carl (cards and taps)
None open. Past cards: the positivity card cmsg_01CLiYvjTLE97k3bqmy2GDQM8ELuthD24nV1ZW1MpxJJFL, where Carl tapped "All three"; the LI card cmsg_01CLiYvjTLE97k3bqmy2GDQM7pAiPtfvCJDFtCAYeSjvA1, where Carl tapped "LI + Ingham + char p"; and the strangler-debt card cmsg_01CLiYvjTLE97k3bqmy2GDQMRxa5KNZvUEc7415imgey3t, where the recommended option was applied under the standing rule and Carl did not tap.

## Beans
- qou-rhs1 Strangle RH analytic modules (per-theorem debt) — in progress
- qou-wl2x Mathlib gap: Weil II + étale cohomology (Katz monodromy) — todo

## Notes for the next session
Memory notes: rh-archimedean-reduction, rh-algebraic-routes, transcendental-per-theorem-strangler. MertensSqrtBound is the ε-form, which is equivalent to RH; LI refutes only the ε = 0 bound. BraidPeriodConjecture does not imply Rohrlich–Lang. Run scripts/strangler-ratchet-diff.py before handing any PR to the merge thread.
