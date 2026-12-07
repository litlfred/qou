# The strong ground state does not survive a placement-dependent Coulomb

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired · Owner card 14:18:56Z, step 2 · **Preregistration:** `computations/probes/strong_ground_state_coulomb/PREREGISTRATION.md` (commit 50d25ed28, before any number) · **Probe:** `probe.py`, witness `strong-ground-state-coulomb.witness.json`, per-nuclide `binding-by-arm.json`.

## Result
PR 12901 chose the placement that maximises the strong count while Coulomb was the placement-blind site-sum average. Charging Coulomb to the actual proton pairs (same pair potential, the strong's own sites) **removes the gain and more**: for 208Pb the strong ground-state placement costs E_C = 825.3 MeV against 780.0 MeV for the uniform average on the same sites (+45.3 MeV), while its strong gain was +22.7 MeV. A Coulomb-aware swap search barely moves it (821.96 MeV). **Bar not met (scope a): within swap search, Coulomb polarisation is not a material part of the heavy shortfall, and the strong-only ground state is not a consistent placement.**

| arm (2542 nuclides) | mean | weighted | A ≤ 16 | 17–56 | 57–150 | ≥ 151 |
|---|---|---|---|---|---|---|
| U: GS placement, uniform Coulomb on strong sites | 4.47 % | 3.25 % | +26.4 | +5.1 | −2.6 | −3.0 |
| S: GS placement, its own Coulomb | 5.45 % | 4.63 % | +26.8 | +5.2 | −3.3 | −5.1 |
| C: Coulomb-aware placement | 5.39 % | 4.56 % | +26.8 | +5.3 | −3.2 | −5.0 |
| U + ladder | 6.53 % | 6.44 % | +3.7 | +1.2 | −5.4 | −7.0 |
| C + ladder | 7.66 % | 7.96 % | +4.1 | +1.4 | −6.0 | −9.0 |

| prediction | outcome |
|---|---|
| P1 U within 0.3 points of the committed G arm | held: 4.468 vs 4.477 % (site-set E_C difference median 0.10 %) |
| P2 S binds less than U for heavy nuclei | held: all 2122... all A ≥ 151 nuclides |
| P3 C above U for A ≥ 100, heavy +0.2 to +2 points | **failed**: C ≥ U for 2.4 % of A ≥ 100; heavy −2.0 points |
| P4 E_C(208Pb) of C 1–6 % below U | **failed**: 5.4 % above |
| Bar: C + ladder heavy ≥ 1 point above U + ladder | **failed**: −2.0 points |

## What this says
1. The site-sum Coulomb is a mean field: it charges every placement as if protons were spread uniformly. Any placement that correlates protons (the strong ground state, and `p_pref`, which fills inner shells first) pays more. The search starts from the better of the two and ends near them, so no placement found by swaps beats the uniform-Coulomb number for heavy nuclei.
2. So the 1.2-point heavy gain of PR 12901 should not be counted as closing the shortfall: it was strong binding bought with uncharged Coulomb.
3. A swap search is local. A placement with protons pushed to the surface needs a coordinated move. That leaves a scope-(a) gap: a global search (or a proton-outward start) was not tried.
4. Side fact: the strong count's FCC ball (`build_fcc_shell_ordering`) and the site-sum Coulomb's `fcc_ball` choose different sites in partial shells for 294 of 298 sizes. The effect on E_C is small (median 0.10 %), but the two should be one ball.

## Literature
Coulomb polarisation of the proton distribution (protons pushed outward, Myers–Świątecki droplet model; Bohr and Mottelson, *Nuclear Structure* I) is a small effect in heavy nuclei, of order a few MeV in 208Pb. That is consistent with a swap search finding almost nothing; it does not license a larger effect. No new paper ingested.
