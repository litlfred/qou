# Preregistration: species-split pairing in composite beta-minus Q

Written 2026-12-26, before the probe first ran. Owner card 2026-12-26 ("Pairing test + audit PR").

## Motivation (measured before this test)

Per-transition dump of the production arm (`arm_4_combined_ln_shared_hf_pauli_y1` of
`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, two-mass reading, 1009 transitions):
odd-Z parents with A >= 40 have mean residual Q_pred - Q_AME = -0.45 MeV (odd-A and odd-odd alike), even-Z
parents +0.08 MeV; neutron parity shows no offset. The production pairing uses one scale for both species,
pu = 3 w_tet / sqrt(A) (ee +pu, oo -pu + Nordheim shift, odd-A 0). That scale is a labelled Reading
(owner card 2026-12-11), not derived.

## Change tested

Write the production pairing as B_pair = s_Z P + s_N P (+ Nordheim shift on odd-odd), with P = pu/2 and
s = +1 for an even count, -1 for odd. This reproduces ee +pu, oo -pu, odd-A 0 exactly. Replace it, on
bulk-phase nuclei only (the phase where the production formula applies), by B_pair = s_Z P_Z + s_N P_N with

- **R1 (corpus seniority reading).** One shell, quasi-spin seniority gap Delta = G Omega / 2
  (prop:quasi-spin-pairing-gap) with species degeneracy Omega_t proportional to N_t^(2/3) and G proportional
  to 1/A: P_t = P (2 N_t / A)^(2/3).
- **R2 (literature form, Madland and Nix, Nucl. Phys. A476 (1988) 1).** Delta_t proportional to N_t^(-1/3):
  P_t = P (A / (2 N_t))^(1/3).

Both equal P at N = Z, so neither adds a parameter, and neither is fitted. Every other term is unchanged.

## Reported for each reading (and the baseline)

Median |dQ|/Q on the 1009 transitions; rms dQ; mean residual of odd-Z and even-Z parents with A >= 40; their
difference (the "proton staggering gap"); median binding error on the 2548 nuclides.

## Prediction, stated before running

R1 widens the proton staggering gap (it makes the proton gap smaller than the neutron gap when N > Z: the wrong
sign). R2 narrows it.

## Pass test

A reading passes if the magnitude of the proton staggering gap (A >= 40) shrinks AND the 2548 binding median
does not rise above the baseline (0.557 %). Both readings are reported whatever happens. Neither is selected
by residual; neither enters a Derived row. A passing reading may at most be proposed as a Conditional
comparison column behind a compiled Lean class, on an owner card.
