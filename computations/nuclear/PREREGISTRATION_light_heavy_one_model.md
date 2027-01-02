# Preregistration: one binding model for the light (A 2–16) and heavy bands (2026-12-29)

Target 5 of the accuracy map of 2026-12-29: find a binding model that does not trade the light band
for the heavy band. Owner card 2026-12-29: *"All 5 + docs fix"*. Committed on its own, before the
probe below is written or run. `selected = "none"`, nothing is fitted to AME. AME2020 enters only at
the comparison boundary.

## What is already measured (diagnostic of existing arms, not a new run)

Per-nuclide decomposition of the merged wave-2 producer
(`wave2_cm_recoil_bohr_wheeler_2548_probe.py`, arms `arm_0` and `arm_2`):

* the light-band collapse 8.4 % → 29.6 % is the centre-of-mass recoil term `−(3/4) ħω₀(A)` and
  nothing else: for every A 5–16 nuclide the prediction moves by exactly that term (−19.0 MeV at
  A = 5, −12.9 MeV at A = 16);
* the A ≤ 4 rows come from the exact small-cluster table, which carries **no** recoil term, so the
  model applies the recoil at A ≥ 5 and not at A ≤ 4;
* the heavy gain (0.27 % → 0.08 %) is the same term, about −5 MeV at A ≈ 200.

## Literature read first

* Hafstad & Teller, Phys. Rev. 54, 681 (1938): bond counting for alpha-like nuclei, no recoil term.
* Lu, Li, Elhatisari, Lee, Epelbaum, Meißner, Phys. Lett. B 797, 134863 (2019), arXiv:1812.10928:
  one SU(4)-symmetric interaction, four parameters, ³H to ⁴⁸Ca within a few percent, ¹⁶O the worst
  (−4 %).
* Elhatisari et al., Phys. Rev. Lett. 117, 132501 (2016), arXiv:1602.04539: alpha-like light nuclei
  sit near a transition between an alpha gas and a nuclear liquid; their binding depends on the
  locality of the interaction, which a bulk-calibrated functional does not carry.
* Bender, Rutz, Reinhard, Maruhn, Eur. Phys. J. A 7, 467 (2000): the centre-of-mass correction of a
  mean-field energy; its size and A-dependence depend on the approximation, and with `41 A^{-1/3}` it
  is poor for light nuclei.
* Stroberg, Holt, Schwenk, Simonis, Phys. Rev. Lett. 126, 022501 (2021), arXiv:1905.10475: one
  ab initio Hamiltonian across nuclei up to iron.

The point taken from the literature: a recoil correction belongs to an energy that contains the
kinetic energy of a mean field. The strong part here is a bond count, like Hafstad–Teller, and the
A ≤ 4 rows of the same model take no recoil.

## Arms (all on the `arm_2` configuration: `y_all` isospin, pairing `3 w_tet/√A`, Bohr–Wheeler Coulomb, Pathway A1, TFSD)

| arm | change | question |
|---|---|---|
| `L0_arm2_reproduction` | none | reproduces `arm_2` |
| `L1_no_recoil` | recoil off at every A | is the recoil the whole trade? |
| `L2_recoil_everywhere` | recoil on at every A, including the exact A ≤ 4 rows | control: one rule, recoil kept |
| `L3_three_term_all_closures` | smooth channel counts projected on `c0 − c1 A^{-1/3} + c2 A^{-2/3}` over **all** closed-Td FCC balls (A ≥ 4) instead of `c0 − c1 A^{-1/3}` over A ≥ 68; no recoil | does a geometric curvature term carry the light band without moving heavy? |
| `L4_three_term_all_closures_recoil` | `L3` plus recoil at A ≥ 5 | the combination |
| `L5_two_term_all_closures` | two-term projection over all closures; no recoil | separates the span of the projection from its order |

The projections fit FCC geometric counts, never AME. Which arm is better is **not** a choice this
probe makes: all six are reported.

## Predictions (fixed now)

* **P1** `L1` light-band median ≤ 10 % and heavy-band (A 151–270) median ≥ 0.20 %.
* **P2** `L2` light-band median > 50 %.
* **P3** `L3` light-band median at least 1 point below `L1`, and heavy band within ±0.05 points of `L1`.
* **P4 (success criterion for target 5)** some arm has light ≤ 10 %, heavy ≤ 0.12 % and all-2542
  median ≤ 0.20 % at once. Expected to fail.
* **P5** across all arms, β⁻ Q (1009) median does not fall below 13 % (binding level does not buy Q).

Outputs: per-arm medians for the four A bands, all-2542 binding, rest mass, β⁻ Q (1009), α Q (1051),
and the landmark nuclides. Scope (a): nothing is wired, no scorecard row changes.
