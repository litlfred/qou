# Preregistration: dn2m stage 19, c1bP scored on Q_β⁻ (`qou-dn2m`)

- **Date (UTC):** 2026-12-25 ~15:00Z, committed before any run.
- **Why:** qou-dn2m's done criterion asks for a preregistered arm with a converged shell correction scored on all 1,051 Q_α, 2,548 B **and 1,009 Q_β⁻** against arm_4. Stage 8 (#13543) scored c1bP (D_Thomas) on B and Q_α only. This is the last open part of that criterion. Coordinator restart Dec 25 ("take the next open item in your topic").
- **Production is not changed.** Probe `dn2m_stage19_c1bp_qbeta_probe.py` is the stage-8 producer (main's producer plus c1bP) with the additions below.

## What changes from stage 8

1. **Domain.** Stage 8's c1bP domain S was every bulk-phase Q_α parent and daughter (1,190 nuclides, A 100–270). Stage 19 adds every bulk-phase Q_β⁻ parent and daughter (Z, N) → (Z+1, N−1) with both nuclei in main's `parts_arm4`. The level tables (Strutinsky δe, order 6, width 1.2, N_max 26 against 25, and LN δP) are rebuilt for the larger domain with the same builder (`dn2m_stage8_level_sets.py`, `QOU_DN2M_S8_DIR=/tmp/s19`) for D_Thomas only.
2. **Q_β⁻ score.** Two-mass subtraction, as main's `eval_q_beta_two_mass_sub`: Q = (m_n − m_p − m_e) + B(Z+1, N−1) − B(Z, N) + δ_TFSD(Z). arm_4 uses main's B for both nuclei. c1bP uses its B when **both** nuclei are in the extended domain; otherwise that transition takes arm_4's B for both nuclei, so no transition mixes arms. Scored over main's 1,013 list and its 1,009 subset; reported: median %, median |keV|, the c1bP-domain count, and the median over the c1bP-domain transitions alone, for both arms.
3. Main's headline Q_β (9.63 %) is the separate shared-core Hellmann–Feynman form, not a two-mass subtraction. It is reported for information only and is not a comparison target.

## Checks before reading

- arm_4's two-mass Q_β 1013 and 1009 medians reproduce main's witness (`qbeta_1013_two_mass_subtraction_median_pct`, `qbeta_1009_two_mass_subtraction_median_pct`) to 1e-60.
- The convergence certificate (N_max 26 against 25) stays below 1 keV on the extended domain; otherwise the run is void.
- c1bP's Q_α 1051 median on the stage-8 emitters is unchanged from stage 8 (20.10 %), because the domain extension does not touch those nuclides' tables.

## Readings stated before the run

- **(a)** c1bP's two-mass Q_β⁻ 1009 median ≤ 1.25 × arm_4's: on scale. With stage 8 (B 0.528 % against 0.557 %, Q_α 20.10 % against 17.93 %), qou-dn2m's done criterion is then met. Nothing is wired beyond the existing Selected rows.
- **(b)** Otherwise: c1bP loses Q_β⁻ beyond scale. Record it, and the scorecard rows get a note.

## Amendment A1 (2026-12-25 ~16:45Z, committed before the rerun)

The first run was void: certificate 1.714 keV, because the extended domain reaches particle numbers below stage 8's (Z, N ≥ 49). A1 restricts c1bP's domain to the extended domain's nuclides with **Z ≥ 49 and N ≥ 49**, the particle numbers stage 8 certified. The certificate is recomputed over M ≥ 49 at that domain's smallest A, and must be below 1 keV. The restriction is fixed by convergence alone. Transitions with either nucleus outside the domain take arm_4's B for both nuclei, as before. Same tables, same scores and same readings (a)/(b). No rebuild: env `DN2M_S19_MMIN=49`.
