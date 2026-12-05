# The production port cap already saturates the 3-strand valence budget (2026-12-05)

Probe `computations/probes/port_cap_valence/` (preregistration committed before the run; output `probe.out.txt`).
mpmath 50 dps, no float64, no AME value used. Scope (a). Nothing wired. Follows PR 12113.

## Literature
Cautis–Kamnitzer–Morrison sl3 web valence rule (formalised in `CKMWebPortCapAndModeSum`); Wigner 1937 saturation;
Hafstad–Teller 1938 (see `2026-12-05-strong-volume-deficit-map.md`, `2026-12-05-bond-port-count-valence-rule.md`).

## Result
Edge weight c_uv = sqrt(cap_u cap_v), cap = min(1, 3/deg). A bond uses one strand at each end (proved,
`BondPortNeutrality`), a nucleon has 3 strands, so the budget is L_v = sum_u c_uv <= 3 and S = sum c <= 3A/2.

| A | E | S | S/(3A/2) | max L_v | vertices with L_v > 3 |
|---|---|---|---|---|---|
| 4 | 6 | 6.000 | 1.0000 | 3.00 | 0/4 |
| 16 | 48 | 23.533 | 0.9805 | 3.68 | 4/16 |
| 40 | 150 | 59.073 | 0.9846 | 3.46 | 16/40 |
| 80 | 330 | 117.549 | 0.9796 | 3.52 | 32/80 |
| 140 | 624 | 206.849 | 0.9850 | 3.56 | 76/140 |
| 208 | 961 | 307.437 | 0.9854 | 3.45 | 117/208 |

(also A = 8, 28, 56 in `probe.out.txt`). P1 held (interior vertices have L = 3 exactly, A = 140: 4, A = 208: 16).
P2 held: 25 to 56 % of vertices exceed the budget, because the geometric mean lets a low-degree surface neighbour
push load above 3. P3: S/(3A/2) is 0.98 for all A >= 8.

## Reading (scope a)
1. The cap does not remove binding that the valence rule would allow. It reproduces the saturation 3A/2 to 2 %,
   with per-vertex over-use at the surface compensated by under-use elsewhere. The earlier phrase "the cap
   removes 3/4 of every bulk contact" is the same fact as "a nucleon spends 3 strands over 12 neighbours".
   So the answer to "is the cap the dropped weight" is no: the cap is the budget, and the budget is already full.
2. The deficit therefore sits where the budget has no room: contacts beyond the 3 strands (inter-quartet, the
   Hafstad–Teller term). Under the strand-pair bond rule these need a carrier other than a bond strand.
3. Exploratory, not preregistered: if an oriented face uses two ports per node (the one place single strands are
   neutral), the production face term at the same caps loads 7.7 to 9.8 per nucleon on average (max 12.8 to 14.5)
   against the budget 3, and faces carry 5.15 of the 9.68 MeV volume term. So the edge term is budget-clean and the face term is
   not, under that reading of face ports. That reading is a hypothesis; it is not in the corpus as a theorem.
4. Together with PR 12113: the pairing gives the colour singlet zero weight, and the cap is a count that fills the strand budget. Nothing
   in either supplies the missing inter-quartet binding, and no replacement is selected here.

Next, separable: (i) the face-port accounting as a Lean statement (oriented cycle port use), (ii) the same load
table for the layered (F1) ordering, (iii) the q-6j weight of the cell (still open from 12113).
Verification: `python3 -I computations/probes/port_cap_valence/port_cap_valence_probe.py` exit 0; no Lean, witness or content changed.
