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

## Addendum: proton-shell lead (2026-12-26)

**What the corpus already holds.** Two routes for the proton-magic signal were already scored:
- **Otsuka tensor monopole.** Otsuka et al., PRL 95 (2005) 232502; RMP 92 (2020) 015002. Scored on two-mass Q_β in `computations/nuclear/c3-otsuka-tensor-monopole-heavy.witness.json` (bean `qou-sgx8`): 12.05 % → 17.28 % with the heavy doublets and 17.82 % with all doublets. Both are worse, and binding worsens 0.557 → 0.92 %.
- **Strutinsky shell term from the model's own levels.** `computations/probes/shell_term_from_levels` (beans `qou-jn4w`, `qou-dn2m`).

Neither is re-run here.

**Where the signal sits.** The underbinding at magic Z is in the light closures. Mean residual over the 1009 transitions:

| Z | 8 | 20 | 28 | 50 | 82 |
|---|---|---|---|---|---|
| daughter Z magic (MeV) | −1.38 | −1.68 | −2.00 | −1.18 | +0.17 |
| parent Z magic (MeV) | +5.41 | +2.87 | +0.84 | −0.05 | +0.16 |

**New test: species oscillator frequency in the shell table.** The preregistration is `computations/probes/beta_species_shell_hw/PREREGISTRATION.md`, written before the run.

The production shell table depends neither on A nor on N − Z. Bohr–Mottelson eq. 2-131 (equal n and p radii) gives ħω_t ∝ (2N_t/A)^(1/3). Two readings:
- **S1:** factor (2N_t/A)^(1/3).
- **S2:** factor (2N_t/A)^(2/3), reading the table as the shell energy of the symmetric nucleus.

| reading | Q median | rms (MeV) | proton-magic mean \|r\| (MeV, 111) | neutron-magic (MeV, 80) | binding median |
|---|---|---|---|---|---|
| production | 11.98 % | 1.120 | 1.626 | 1.200 | 0.5571 % |
| S1 | 12.32 % | 1.129 | 1.684 | 1.204 | 0.5604 % |
| S2 | 12.43 % | 1.141 | 1.747 | 1.215 | 0.5627 % |

Both readings fail all three parts of the pass test, as predicted: in neutron-rich nuclei they weaken the proton shell term, and the data ask for a stronger one at Z = 8–50.

**Scope (a).** This rules out these two scalings of the existing table. It says nothing about a proton shell term that grows with N − Z.

**What is left.** Every species-split route tried so far (two pairing, two shell, the Otsuka tensor) points the wrong way or overshoots. A derived mechanism that strengthens proton closures with N − Z is the open item; none is in the corpus.
