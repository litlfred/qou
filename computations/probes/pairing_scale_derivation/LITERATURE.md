# Pairing scale: corpus and literature first (owner card 2026-12-22 10:15Z, "Mark PR ready; derive pairing")

Follows `../bulk_coefficients_derived/RESULTS.md` §21–22. Nothing here is computed, scored or wired.

## What production uses
* Bulk: dpair = +pu for even-even, −pu + Δnp for odd-odd, 0 for odd A, with **pu = 3·w_tet/√A = 10.18/√A MeV**
  (`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, bulk loop).
* Light: dp_l = (3/2)·w_tet/√A for even-even (`eval_light_simplicial_mev`). ⁴He's +(3/4)·w_tet = 2.545 MeV is this
  light law at A = 4.
* The producer itself calls the strength "a labelled reading, NOT derived", and the 1/√A law "the empirical form"
  (fit audit `docs/audits/2026-12-17-stage-t2-fit-audit.md`, SH4).

## Corpus
* `docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md`, P3: the measured residual √A·Δ⁽³⁾ is 9.6–10.2 MeV
  at odd centres, and "the pairing gap is **not derived**".
* `docs/audits/2026-12-13-blocked-quasiparticle-qbeta.md`: a constant-G window BCS on the model spectrum used a level
  spacing D_N = 11/500 (relabelled a fit, N50) and a strength from the LN table (N52). It does not reproduce Q_β.
* SM term ledger N51: "pairing gaps 27/26, 33/26 E_TD at a chamber point", listed as Selected.
* **No derivation of the strength or of the A-law exists in the corpus.**

## Literature
* **Hilaire, Berger, Girod, Satuła and Schuck (2002)**, Phys. Lett. B, doi:10.1016/S0370-2693(02)01371-0
  (arXiv nucl-th/0206067). In large-scale Gogny D1S HFB calculations, the mass dependence of the gap is much weaker
  than 12/√A, confirming Satuła, Dobaczewski and Nazarewicz (1998). The calculated gaps agree with three-point-filter
  data for neutrons and protons.
* **Ruiz Arriola, Szpigel and Timóteo (2015)**, arXiv 1507.02475. They derive the finite-nucleus BCS gap in the
  on-shell limit straight from the NN ¹S₀ interaction and get **Δ ≈ 4·A^(−1/3) MeV**. That is about 75 % of the
  fitted c·A^(−1/3), with c ≈ 6 ± 1, and they attribute the rest to three-body forces.
* Vogel, Jonson and Hansen (1984), and the Möller–Nix microscopic pairing (LANL), likewise favour A^(−1/3) over A^(−1/2).

## Reading
* The 1/√A law production uses is the phenomenological form. Microscopic theory gives A^(−1/3) and a weaker
  dependence.
* So a derivation has to supply both the scale and the A-law, and it should expect A^(−1/3).
* The literature route that fits the corpus best is Ruiz Arriola et al.'s on-shell BCS, with the model's own
  like-nucleon ¹S₀ contact in place of the measured phase shifts.
* No route is chosen here.
