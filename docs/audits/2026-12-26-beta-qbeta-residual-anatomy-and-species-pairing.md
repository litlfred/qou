# Composite beta-minus Q: where the production error lives, and a species-split pairing test

**Date:** 2026-12-26. **Probe:** [`computations/probes/beta_species_pairing/`](../../computations/probes/beta_species_pairing/)
(preregistration committed before the first run). **Owner card 2026-12-26:** "Pairing test + audit PR".
No measured value enters a formal statement; nothing is wired into ACCURACY.md.

## 1. Literature first

- Proton and neutron pairing gaps differ: Madland and Nix, Nucl. Phys. A476 (1988) 1, take
  Delta_p proportional to Z^(-1/3) and Delta_n to N^(-1/3); Jensen, Hansen and Jonson, Nucl. Phys. A431 (1984)
  393, measure odd-even staggering per species.
- Shell gaps move with N - Z through the tensor monopole: Otsuka et al., PRL 95 (2005) 232502; the oxygen
  dripline needs three-nucleon forces: Otsuka et al., PRL 105 (2010) 032501.
- Corpus: the pairing strength (3/2) w_tet / sqrt(A) is a labelled Reading (owner card 2026-12-11,
  `docs/audits/2026-12-11-derived-pairing-gap.md`); the shape Delta = G Omega / 2 is the theorem
  prop:quasi-spin-pairing-gap.

## 2. Anatomy of the 11.98 % median (production arm, two-mass Q, 1009 transitions)

Per-transition dump of `arm_4_combined_ln_shared_hf_pauli_y1`; reproduces the witness (median 11.98 %,
median |dQ| 528 keV, rms 1.12 MeV). Diagnostic least squares, not a model:

| grouping or regressors | share of variance explained |
|---|---:|
| smooth shapes 1, (D-1)/A, (D-1)/A^(4/3), 1/A, Z/A^(1/3), pairing parity | 0.19 |
| mean per proton number Z (98 groups) | **0.61** |
| mean per neutron number N (153 groups) | 0.23 |
| mean per mass number A (249 groups) | 0.22 |

- Residuals are smooth along isotope chains (correlation 0.73 between (Z, N) and (Z, N+2)).
- Proton shell crossings: daughter Z magic, mean residual -1.31 MeV (62 transitions); parent Z magic
  +1.82 MeV (54). Neutron-shell crossings show no comparable offset (means within +-0.3 MeV).
- Worst transitions: 21-25O -> F, predicted Q 6-7 MeV too high. The shell term sh(Z) + sh(N) has no
  proton-neutron coupling, so it cannot follow shell evolution with N - Z.
- Proton parity: odd-Z parents (A >= 40) mean -0.45 MeV, even-Z +0.08 MeV; neutron parity shows none.

## 3. Species-split pairing test (preregistered)

Production pairing written as s_Z P + s_N P (P = (3/2) w_tet / sqrt(A), w_tet = 3.3931 MeV), replaced on
bulk-phase nuclei by s_Z P_Z + s_N P_N. Both readings equal P at N = Z, no parameter added.

| reading | Q median | Q rms (MeV) | odd-Z minus even-Z mean, A >= 40 (MeV) | binding median (2548) |
|---|---:|---:|---:|---:|
| baseline | 11.98 % | 1.120 | -0.531 | 0.5571 % |
| R1 seniority, P_t = P (2N_t/A)^(2/3) | 13.98 % | 1.194 | -0.791 | 0.5578 % |
| R2 Madland-Nix, P_t = P (A/(2N_t))^(1/3) | 12.05 % | 1.092 | -0.386 | 0.5591 % |

- **R1 fails**, as predicted: the corpus one-shell seniority reading with species degeneracy gives the neutron
  gap larger than the proton gap when N > Z, the wrong sign; it widens the staggering gap by half.
- **R2 fails** the preregistered test (prediction was a pass): it closes 27 % of the staggering gap and lowers
  the rms by 2.4 %, but the binding median rises 0.5571 -> 0.5591 % and the Q median 11.98 -> 12.05 %.
- Scope (a): these two readings, alone, on this arm. Nothing here excludes species-dependent pairing. The
  odd-Z offset that remains (-0.39 MeV under R2) is not a pure parity term: even-Z parents are already at 0.

## 4. What this leaves

1. The largest structured piece is the proton shell crossing (61 % of variance by Z). Next candidate: a
   proton-neutron shell coupling (shell evolution with N - Z), to start as a Lean conjecture class, owner call.
2. Odd-Z offset after R2: about -0.39 MeV, not explained by either reading.
3. Free-neutron Q_beta is owned by the mass thread; slopes of Coulomb and symmetry by the binding thread.
