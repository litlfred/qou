# Strong shortfall on the site-sum base: proton placement as the strong ground state

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired, production unchanged · **Preregistration:** `computations/probes/strong_ground_state_placement/PREREGISTRATION.md` (commits 11afaa755, a3838676e, before any number) · **Probe:** `probe.py`, output `probe.out.txt`, witness `strong-ground-state-placement.witness.json`, per-nuclide tables `binding-by-placement.json`, `strong-by-placement.json`. AME2020 is the comparison boundary only; the residual projection is a diagnostic fit, never a candidate rule.

## Why
Moving production Coulomb to the site sum (owner card, thread "Derive the mirror Coulomb shape factors", 13:37Z) raises heavy E_C by about 40 % and exposes a strong-part shortfall. The best site-sum base, one density + octahedra + TF edges, still under-binds heavy nuclei by 4.2 %. Its strong count puts protons on a fixed list `p_pref` (the even-z planes of the FCC ball, L1_0 order) in radial order, which makes the per-conversion strong step jump with |N − Z| (β thread, PR 12867). Under the 2026-12-04 ruling that the selected configuration is the ground state, the placement should be the one that maximises the strong count at fixed Z. On this base Coulomb is the placement-independent site sum, so that is also the energy minimum. No parameter enters.

## Result (2542 nuclides, A ≥ 2; 4He and 3He are not in the mass table's row set)
| placement | mean | median | weighted | signed A ≤ 16 | 17–56 | 57–150 | ≥ 151 |
|---|---|---|---|---|---|---|---|
| `p_pref` (the row) | 4.68 % | 4.14 % | 4.03 % | +14.8 | +1.7 | −3.5 | −4.2 |
| S_A average (β route C) | 25.45 % | 26.46 % | 26.96 % | +7.1 | −15.3 | −25.3 | −28.4 |
| **strong ground state** | **4.48 %** | **3.35 %** | **3.25 %** | +26.4 | +5.1 | −2.6 | **−3.0** |

The row reads 4.68 % on today's mass table, not the 4.77 % in its committed witness. Re-running `one_density_octahedral_row.py` today gives 4.678 % exactly, with the light band moved from +10.3 to +14.8 %, so the committed row witness predates a light-nucleus change in the production table. That witness is not regenerated here.

## Against the preregistration
| prediction | outcome |
|---|---|
| P1: N = Z, A ≤ 40 move < 0.5 % | **failed**: up to 3.5 %. L1_0 is not the strong maximum for small clusters |
| P2: gain grows with N − Z | **held**: mean gain 4.3, 8.9, 11.1, 17.0, 20.7, 23.6 MeV for N − Z in 0–9, 10–19, …, ≥ 50 |
| P3: heavy signed mean improves ≥ 1 point | **held**: −4.15 → −3.00 % |
| P4: light over-binding does not improve | **held**: +14.8 → +26.4 % |
| P5: charge symmetry | **held**: mirror gap ≤ 4e-16 relative (search is symmetric) |
| P6: S_A average below `p_pref` everywhere, worse score | **held**: 25.45 % |
| Bar: pass needs mean < 4.77 % and heavy within ±2 % | **partial**: mean and heavy both improve, heavy misses ±2 % |

## The per-conversion strong step
Along each isobar the ground-state step S(Z+1, N−1) − S(Z, N) falls smoothly and monotonically with Z and changes sign exactly at N = Z (A = 40: +3.29 at Z = 19, −3.29 at Z = 20). That is the shape of a symmetry term. The `p_pref` step jumps (A = 40: −18.6 at Z = 20; A = 208: 16.6 at Z = 88 between 7.7 and 3.2). The S_A average is smooth too but about half the ground-state size. Tables: witness `per_conversion_strong_step_MeV`.

## What this says about the shortfall
1. Part of the heavy shortfall was the placement: about 1.2 of the 4.2 points. The ground state is the ruled configuration and needs no parameter.
2. The remaining heavy deficit, about 3 %, is not placement. The diagnostic projection still has a volume residual of +1.8 MeV per nucleon partly offset by surface, and a missing asymmetry coefficient of about −12.7 MeV.
3. The light band is now the larger problem: TF edges and the ground state both raise light binding, so A ≤ 16 over-binds by 26 %. Any light-nucleus term that removes binding (the like-pair or Pauli-blocking side) now has room to act.
4. Averaging over placements (route C) is good for the β step's smoothness but loses a quarter of all binding. For absolute binding the ground state is the consistent choice, and it gives a smooth, charge-symmetric step as well.

## Literature
The ground-state (energy-minimising) isospin arrangement on a lattice is the standard reading in lattice nuclear models: the FCC "nuclear lattice model" of Cook and Dallacasa (*Models of the Atomic Nucleus*, 2010) puts protons and neutrons on alternating (001) layers, which is the L1_0 order of `p_pref`, and lattice EFT (Lähde and Meißner, *Nuclear Lattice Effective Field Theory*, 2019) takes the ground state of the lattice Hamiltonian, not a fixed or averaged placement. Neither gives a number for this count. No new paper ingested.

## Open
* Score the ground-state placement with a placement-dependent Coulomb (the site sum over the actual proton sites) so the energy minimum includes Coulomb.
* Light over-binding (+26 %) on this base: test the like-pair and Pauli sides first.
* The heavy volume residual: next strong candidate on this base.
