# Species oscillator frequency in the shell term, scored on composite β⁻ Q (2026-12-26)

Written before any run. Probe only; nothing is wired. Issue #19860, PR #19861.

## Why this test, and what the corpus already holds

The production arm (`arm_4_combined_ln_shared_hf_pauli_y1`) underbinds magic proton numbers in
neutron-rich nuclei. Mean residual Q_pred − Q_AME over the 1009 transitions: daughter Z magic
−1.38, −1.68, −2.00, −1.18, +0.17 MeV at Z = 8, 20, 28, 50, 82; parent Z magic +5.41, +2.87, +0.84,
−0.05, +0.16 MeV.

Checked before writing this:

- Otsuka tensor monopole (Otsuka et al. PRL 95 (2005) 232502; RMP 92 (2020) 015002): already scored
  on two-mass Q_β in `computations/nuclear/c3-otsuka-tensor-monopole-heavy.witness.json` (bean
  `qou-sgx8`): 12.05 % → 17.28 % (heavy doublets) and 17.82 % (all doublets). Not re-run here.
- Shell term from the model's own levels (Strutinsky): `computations/probes/shell_term_from_levels`
  (beans `qou-jn4w`, `qou-dn2m`). Not re-run here.
- Neither scales the shell term by species. The hand table `build_shell_table` is indexed by the
  particle number of one species and does not depend on A or on N − Z.

## Reading under test (literature, no constant chosen)

Bohr–Mottelson Vol. I §2-4 (eq. 2-131): if proton and neutron densities have the same radius, the
oscillator frequency of species t with N_t particles goes as ħω_t ∝ N_t^(1/3) at fixed radius, so
ħω_t = ħω₀ (2N_t/A)^(1/3) ≈ ħω₀ (1 ± (N−Z)/(3A)), + for neutrons. A shell energy scales with ħω.

- **S1.** Multiply each species' shell table entry by (2N_t/A)^(1/3).
- **S2.** The table is A-independent, so read it as the shell energy of a symmetric nucleus,
  A = 2N_t. Then the factor relative to that nucleus is ħω_t(A)/ħω(2N_t) = (2N_t/A)^(2/3).

Both apply to the spherical and the deformed shell terms (`sh_sph`, `sh_d`) of the bulk phase,
before the production `max(...)`. Nothing else changes.

## Scores (1009 transitions, 2548 bindings)

Q_β two-mass median %, rms MeV; mean |residual| over transitions whose daughter Z or parent Z is
in {8, 20, 28, 50, 82} (proton-magic crossings); the same over neutron-magic crossings; binding
median %.

**Pass:** Q median lower AND proton-magic mean |residual| lower AND binding median not worse.

## Predictions

- S1 fails. In neutron-rich nuclei it weakens the proton shell term, so the proton-magic crossings
  get worse.
- S2 fails, for the same reason and by more.

A failed prediction is reported. No reading is chosen by its score; scope (a) only.
