# Pauli ladder vs quartet Wigner term (bean qou-h1e0)

Date 2026-12-18. Owner tap 17:59Z ("Derive ladder vs quartet Wigner"). Lean `QOU/Nuclear/LadderTransferLinear.lean`.

## Literature
- Satuła, Dean, Gary, Mizutori, Nazarewicz, "On the origin of the Wigner energy", Phys. Lett. B 407 (1997) 103,
  arXiv:nucl-th/9702054: the Wigner energy (linear in |N − Z|) comes from T = 0 correlations, apart from the quadratic
  symmetry energy.
- Wigner, Phys. Rev. 51 (1937) 106 (SU(4) supermultiplets); corpus LikeWeightSymmetryContent, PauliLadderVacuumScalar,
  FccLayerOscillatorCount.

## Proved (Lean, ℕ only, no sorry)
- `ladder_add_const`: states all in layer K cost m·K to add.
- `transfer_cost`, `transfer_cost_closed`: moving m nucleons between labels costs m(K_n − K_p); across one closed
  layer exactly m. With the FCC layer degeneracies, the ladder is piecewise linear in |N − Z| for real nuclei.

## Diagnostic (post hoc)
computations/probes/quartet_count_shape/DIAGNOSTIC-ladder-vs-quartet-wigner.md: the base, which contains the quartet
term, still overbinds along isobars with a ladder-sized slope in every band (heavy 2.43 vs 2.38 MeV per |D|). The two
terms are different costs (cell loss vs kinetic Pauli). The heavy miss of row LQ is the D-independent shortfall
(W6, open), exposed by the ladder. Nothing is adopted.
