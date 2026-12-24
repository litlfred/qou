# A global proton-outward placement does not help the heavy shortfall

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired · Owner card 14:42:20Z, "Both, cells first" (second part) · **Preregistration:** `computations/probes/strong_outward_placement/PREREGISTRATION.md` (commit 88453e07c, before any number) · **Probe:** `probe.py`, witness `strong-outward-placement.witness.json`, per-nuclide strong counts `strong-by-arm.json`.

## Result
Filling the L1_0 proton sublattice from the outside in lowers 208Pb's Coulomb energy by 8.4 % below the uniform average (714.7 against 780.0 MeV), but it loses far more strong binding, and the heavy band drops from −8.2 % to −16.6 %. Running the Coulomb-aware swap search from there climbs back to −9.1 %, near the strong ground state. **Bar failed. No placement tried today (inside-out, outside-in, strong ground state, Coulomb-aware search) beats the uniform-Coulomb row on the heavy band, so the placement route is closed for the heavy shortfall (scope a).**

| arm (2542 nuclides, all + Pauli ladder) | mean | weighted | A ≤ 16 | 17–56 | 57–150 | ≥ 151 | E_C(208Pb) |
|---|---|---|---|---|---|---|---|
| ROW: `p_pref`, uniform site sum | 7.21 % | 7.47 % | −7.9 | −2.3 | −6.3 | −8.2 | 781.0 |
| IN-own: `p_pref`, own Coulomb | 8.56 % | 9.27 % | −7.9 | −2.5 | −7.2 | −10.5 | 828.9 |
| OUT-own: outside-in, own Coulomb | 14.96 % | 15.64 % | −11.7 | −8.0 | −14.0 | −16.6 | 714.7 |
| OUT+C: then Coulomb-aware swaps | 7.70 % | 8.02 % | +4.2 | +1.3 | −6.1 | −9.1 | 803.5 |

| prediction | outcome |
|---|---|
| P1 OUT E_C(208Pb) 2–8 % below uniform | **failed narrowly**: 8.4 % |
| P2 OUT strong below IN for A ≥ 40, N > Z | held: 99.1 % of those nuclides |
| P3 OUT heavy above IN | **failed**: −16.6 vs −10.5 % |
| P4 best outward arm within ±1 point of ROW | held: −9.1 vs −8.2 % |
| Bar: best outward arm ≥ 1 point above ROW | **failed** |

## What this says
1. In this strong count, putting protons on the surface costs about twice as much strong binding as it saves in Coulomb, because the interior 2p2n tetrahedra and mixed faces carry the binding.
2. Every actual placement pays more Coulomb than the uniform site sum (IN-own 829, OUT+C 803, against 780 MeV), so the uniform site sum is the most favourable Coulomb any placement here reaches. The remaining heavy shortfall is not hidden in the placement. It is a bulk strong term (14.8 MeV per nucleon at N = Z on this base).

## Literature
As for `2026-12-07-strong-ground-state-coulomb.md`: Coulomb polarisation is a few-MeV effect in 208Pb (droplet model). That fits a search that ends near the strong ground state. No new paper ingested.
