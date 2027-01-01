# Layer spacing read as the shell quantum: results (run after PREREGISTRATION-layer-spacing-shell-quantum.md, commit 584af56505)

Script `layer_spacing_shell_quantum.py`, witness `layer-spacing-shell-quantum.witness.json` (Arb balls, 2542 nuclides,
the comparison set of the Fermi-spacing ladder row).

| | value |
|---|---|
| ε_F (Fermi-spacing row) | 35.023 MeV |
| ε_S/ε_F at A = 16 / 208 / 300 | 0.336 / 0.280 / 0.276 |
| limit 45/(32∛(2π⁴)) | 0.24258 |
| mean |error|: production / Fermi ladder / row S | 15.92 % / 20.98 % / 17.25 % |
| row S signed mean, A 2–16 / 17–56 / 57–150 / 151+ | −20.1 / −14.1 / −16.3 / −18.8 % |

- Prediction 1 (ratio between 0.2426 and 0.2426·∛(9/2) for A = 16–300): **hit**.
- Prediction 2 (row S between production and the Fermi row): **hit**. As preregistered, this only says row S is a weaker
  ladder; it selects nothing.

Reading: the layer-spacing law with the shell term's own quantum is a derived instance with no free number. It is neither
the radius law nor the fixed spacing on any closed layer, and tends to the radius law from above
(`LayerSpacingShellQuantum.lean`). Its coefficient is about a quarter of the Fermi-gas one; in the limit the factor is
exactly 45/(32∛(2π⁴)). So the one free number ε of `2026-12-23-pauli-ladder-spacing-not-fixed.md` gets two different
values from two corpus quanta. Both rows move the comparison set away from AME (it already underbinds); neither is adopted.
