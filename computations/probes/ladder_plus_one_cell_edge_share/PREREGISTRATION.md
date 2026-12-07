# Preregistration: Pauli ladder on the one-cell edge share (row binding_pauli_ladder_one_cell_edge_share)

Written before any number is computed. Scope (a), mpmath only, AME2020 is the comparison side. Owner chose "Wire as Conditional" (2026-12-06) for the one-cell-edge share (PR 12425); this probe supplies the row's numbers on the same 2542-nucleus set and cache convention as `ladder_plus_edge_share` (rows_cache.json of binding_error_budget: shell term fixed per nucleus from the production witness, corpus Coulomb at its default cell, ladder `ladder_shift(N, Z, eps_F)` subtracted, proton pin).

Arms (0 parameters): P production s = 1/2; L1 share z_D for edges in at most one tetrahedron, 1/2 otherwise (no ladder); L1E the same with the ladder; LE the existing uncapped Markov-power row (recomputed as control, must reproduce 3.43 / 1.98).
Metrics: mean |error| %, weighted sum|dB|/sum B, by class all / light A<=20 / medium / heavy A>=60, plus 4He.

Predictions: Q1 L1 (cached shell) lands within 0.5 points of the PR 12412 values (mean 3.25, weighted 2.14), which recomputed the shell. Q2 the ladder lowers the heavy error of L1 (L1E heavy < L1 heavy) and worsens light A<=20 (L1E light > L1 light), as for LE. Q3 L1E beats LE on all-nuclei mean and weighted error. Q4 L1E light A<=20 stays below the 27.3 % of LE.
Wiring criterion given by the owner: Conditional row, never Derived; numbers quoted from this probe whatever they are.
