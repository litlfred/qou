# A true volume for the atom word, and what it does to the A3 and A4 probes

**Date:** 2026-12-24. **Bean:** `qou-a3lh`. **Decision:** owner card, 2026-12-24
01:25:15Z, option "Recompute a true volume". Preregistered in
`computations/probes/a3lh_true_volume/PREREGISTRATION.md`.

## The volume

The atom word has two averaged letters `(σ + σ⁻¹)/2` in each nucleon block, so it
names a family of braids. For each choice of signs, the closure is a connected sum
of the block closures. The mean over the choices is linear in the numbers of
protons and neutrons (`LinkVolume.linkVol_join`, `BranchMeanVolume.branch_mean_linkVol`):

    Vol(Z, N) = Z · V̄_p + N · V̄_n,   V̄_p = 10.7125068…,   V̄_n = 12.0681477….

| Block | Volumes of the four closures |
|---|---|
| proton | 9.96651, 16.19114, 4.74950, 11.94287 |
| neutron | 16.19114, 11.94287, 11.94287, 8.19570 |

All eight closures are hyperbolic. For the free deuteron word, the volume equals the
sum of its block volumes for all 16 choices, to 2.5e-60.

The volume is not zero. The confinement core `(σ₀σ₁⁻¹)³` closes to the Borromean
rings, of volume `8G`. An older note said that all closures of the deuteron word are
sums of torus links. That was true for the word grouped by generator, which was
replaced on 2026-09-05 (first noticed 2026-09-07, bean `qou-m6gp`).

**A bond does not change the volume.** The volume of the bound word equals the volume
of its free constituents. This agrees with the ruling of 2026-08-29 that deuteron
binding is not a volume term, and extends it to every atom word of this form.

## The amplitude A(K) loses its support

`A(K) = Vol(K)/[8]_q · [3]_q^{2(Z-1)} · (q^{1/2}+q^{-1/2})^{4N}` was accepted because it
met four recorded targets within 3 %. The targets are solved from measured masses.

| Atom | On 12.776 and 12.554 | On the true volume | On the core only |
|---|---|---|---|
| D | 0.07 % | 78 % | 15 % |
| T | 0.90 % | 175 % | 74 % |
| 3He | -0.86 % | 164 % | 74 % |
| 4He | -2.5 % | 254 % | 128 % |

It meets the bound only on numbers that are not volumes. By the preregistered rule,
the amplitude has no support as computed. This does not test any other use of the
volume.

## Reruns

16 probes read the old numbers. All now read `atom_closure_volume.py`.

| Probe family | Before | After |
|---|---|---|
| A3, `A · tr / (B/m_e)` for D, 3He, 4He | 0.80, 0.81, 0.68 | 1.43, 2.17, 2.48 |
| A3, candidate projections for the deuteron | all refuted | all refuted |
| A4, best single-factor match for 3He | +0.70 % | -8.9 % |
| A4, exponent rules, worst atom (best rule) | +1121 % | +58245 % |
| A4, mass per unit volume, range over D to 4He | 2.82 to 5.70 | 1.55 to 1.61 |

The last row follows from additivity: mass and volume both grow with the nucleon
count. It is not a prediction.

Four probes had assertions that reproduced a number computed from the old input. They
now record the new number, and each says what it replaced. In
`gap_a3_deuteron_p_lambda_channels_probe.py` the check that A(D) matches its table is
now a recorded negative result (off by 78 %).

`delta_lambda_z4N_phase4.py` was not changed. It reads one branch of the family and
already fails all four of its checks on main.

## What this touches

No prediction and no page of the paper reads `A(K)` or these volumes.

## Literature

- T. Soma, *The Gromov invariant of links*, Invent. Math. 64 (1981), 445–454:
  additivity under connected sum. Here it is replaced by the Lean proof of
  `linkVol_join`.
- M. Gromov, *Volume and bounded cohomology*, Publ. Math. IHÉS 56 (1982), 5–99.
- M. Culler, N. Dunfield, M. Goerner, J. Weeks, SnapPy, https://snappy.computop.org.
