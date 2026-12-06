# PROPOSED Conditional row: one-cell edge share (NOT wired; needs the owner's go)

Nothing in this file changes `ACCURACY.md`, `computations/scorecard_epistemic_status.py` or any Derived number. It is the text a wiring commit would use if the owner agrees.

**Row id:** `binding_pauli_ladder_one_cell_edge_share`. **Status:** Conditional on `conj:pauli-ladder-fermi-spacing`, `conj:one-cell-edge-share-rule`, `conj:three-strand-port-cap`, `conj:linear-spectral-measure` (the `binding_pauli_ladder_edge_share` list with the uncapped Markov-power conjecture swapped for the new one). The Lean class `QOU.Core.OneCellEdgeShareRule` compiles, so the standing requirement of a compiled class is met.

**Rescore (carried from PR 12412, not re-run here; corpus Coulomb, production shell term, proton pin, 2548 AME2020 nuclei with positive binding):**
| | mean | weighted | 4He |
|---|---|---|---|
| S0 production (1/2 on every edge) | 6.11 % | 4.56 % | -28.7 % |
| L (z_D at t_e = 0) | 5.85 % | 4.08 % | -28.7 % |
| **L1 (z_D at t_e <= 1)** | **3.25 %** | **2.14 %** | **-23.7 %** |
| existing row `binding_pauli_ladder_edge_share` | 3.43 % | 1.98 % | light A <= 20 worsens to 27.3 % |
Not scored yet on the row's own set (2542, ladder plus share); a wiring commit must rerun that set before quoting a number.

**Effect on mass error (arithmetic, not measured):** nuclear mass error is the binding error added in MeV, M = Z m_p + N m_n + Z m_e - B. B/M is about 0.9 % for typical nuclei, so a 2.14 % weighted binding error is of order 0.02 % of the mass; at 4He the shift is 1.43 MeV (8.13 to 6.70 MeV under), 0.038 % of its 3727 MeV mass. A mass row would reuse the same B, so it moves with this row and no separate fit enters.

**Risks to state at wiring:** (1) the t_e <= 1 switch was chosen after the lone-edge result and one scan point, (2) the jump to 1/2 at two cells is not derived (`2026-12-06-one-cell-edge-share-rule-class.md`), (3) 16O is +1.05 MeV over and 20Ne -7.73 MeV under, 4He still 23.7 % under, (4) the existing row with the uncapped Markov power is better weighted (1.98 %) but worse light; the two readings are competitors, not additive.

**Coordination:** the thread "Link binding fixes to mass error via braid relations" and the thread "Audit classical vs quantum formulas" should be told if the owner wires this; I have not edited their files.
