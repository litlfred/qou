# Preregistration: option B backup, non-singlet total-spin sectors of the junction (PR 12394 part 5)

Committed before any non-singlet value is computed. Owner standing rule 2026-12-06: where a card had several options, also try the others as backups. Scope (a), nothing wired, no AME input.

Method: transfer engine (transfer_engine_signed.py, MIXED corpus junction word) with the total-spin weight delta_{j,jf} for jf = 0, 1, 2, 3 (doubled indices 0, 2, 4, 6) instead of delta_{j,0}; J_jf(m,m)/b = (2 M_jf(m) - M_jf(2m))/b, m = 1..6. jf = 0 must reproduce the committed singlet series (validation). Dense-engine cross-check at 6 and 12 strands for jf = 1, 2.
Prediction P1: no sector gives J(4,4)/b in [0.25, 0.45]. P2: every sector's series changes sign with m (as the singlet). P3: the engine carries only SU(2) spin, so this tests spin sectors of a junction, not the SU(4) isospin-spin sector of an alpha; a positive result would still not be an SU(4) contact weight.
Bar: positive only with a sector in [0.25, 0.45] at m = 4 AND a derivation for why that sector is the alpha-alpha contact. Else negative.
