# Preregistration: dn2m stage 8, scoring the well-derived l² strength per species (`qou-dn2m`)

- **Date (UTC):** 2026-12-18, committed before any run.
- **Requested by:** Carl's own tap "Score well-derived D per species" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM4zyjU8hLphWDn6ZRXY8e5J).
- **Base:** stage 4's c1bP: the ΔN≤2 oscillator, κ = 1, N_max = 26, Strutinsky order 6 width 1.2, LN pairing δP by production's rule, drop stiffness, grid, scope S_full and scoring all unchanged. Spin-orbit stays C_K. **Only the l² strength D changes.**
- **Nothing is adopted.** A model change needs the owner's tap.

## Arms (all c1bP)

- **c1bP-11/500:** D = 11/500 for both species. This is stage 4, re-run here for the same footing.
- **c1bP-Thomas:** D = D_Thomas = (q₀ − 1)/(4q₀²), main's zero-fit value since #15352, for both species.
- **c1bP-well (primary):** D_p and D_n from the corpus well (stage 6‴ wells: radius r0_fcc, species E_F, depth E_F,τ + B_pre/A, corpus Coulomb ball for protons; levels bound or phase-shift resonances). D_F is projected on the species' Fermi shell. Each value is fixed by these rules:
  - **A bins:** [100,130), [130,160), [160,190), [190,220), [220,250), [250,271).
  - **Representative nuclide:** the S_full nuclide at the bin's median A, then the median Z at that A (lower median on ties). Its D_p and D_n apply to every nuclide in the bin.
  - **Missing levels:** a Fermi-shell level with no bound state and no resonance is not a level of the well. It is left out of the projection, and its absence is reported.

## Refutations of c1bP-well (any one fires: refuted)

- **(i)** The Q_α 1,051 median is above arm_4's 18.44 %.
- **(ii)** The binding 2,548 median is above arm_4's 0.556 %.
- **(iii)** More than half of the deformed nuclides sit on a grid boundary.
- **(iv)** The convergence certificate, max |δe(26) − δe(25)| over S_full's particle numbers at ħω(A_min), is ≥ 1 keV in any D set. That voids the run rather than refuting it.

The three arms are reported side by side, and none is chosen by its miss. The bin D values, and the medians per band as in stage 4, are all reported.
