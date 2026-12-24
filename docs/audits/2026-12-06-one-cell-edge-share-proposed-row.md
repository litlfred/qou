# Conditional row wired: `binding_one_cell_edge_share` (owner card "Share alone, no ladder", 2026-12-06)

Supersedes the earlier "proposed, not wired" text of this file. Status **Conditional**, never Derived.

**Row:** `binding_one_cell_edge_share`, Conditional on `conj:one-cell-edge-share-rule` (Lean class `QOU.Core.OneCellEdgeShareRule`, no instance) and the production base's `conj:three-strand-port-cap` and `conj:linear-spectral-measure`. The Pauli-ladder conjectures are deliberately not linked: the owner chose the share alone because the ladder worsens it (`2026-12-06-ladder-plus-one-cell-edge-share.md`).

**Numbers from the preregistered rerun on the full 2542-nucleus table** (corpus Coulomb at its default cell, shell term fixed per nucleus from the production witness, proton pin; control arms reproduce production 6.11 / 4.55 % and the existing ladder-plus-share row 3.43 / 1.98 %):
| | mean | weighted | light A<=20 | heavy A>=60 | rms |
|---|---|---|---|---|---|
| production (1/2) | 6.11 % | 4.55 % | 15.8 % | 4.87 % | 52.7 MeV |
| **one-cell edge share** | **2.91 %** | **2.14 %** | 13.7 % | 1.92 % | 31.2 MeV |
4He (PR 12412, shell recomputed, not in this population): -28.7 to -23.7 %. The earlier "3.25 %" mean was on 2548 nuclei with the recomputed shell; quote 2.91 % for the scorecard set.

**Mass effect (arithmetic on the rerun, not a separate fit):** nuclear mass error equals the binding error. The rms binding error falls from 52.7 to 31.2 MeV; at the median table nucleus (A = 135, mass about 1.26e5 MeV on A times the atomic mass unit) that is a relative mass error of 4.2e-4 falling to 2.5e-4. Rows that reuse this binding move with it; none was edited.

**Reading disclosed:** the jump from 1/2 to the Markov parameter at one cell is not derived (constant at q = 1; Markov multiplicativity gives its square at two cells), and the switch point t_e <= 1 was chosen after the lone-edge result.

**Production default unchanged.** `binding_pauli_ladder_edge_share` and the production share 1/2 are untouched; this is a new scored row only. Coordination: told in this PR; the mass-error and classical-vs-quantum audit threads should read it before reusing the binding.
