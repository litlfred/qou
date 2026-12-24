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

## Addendum: face-port reading preregistered and tested (same day)
`PREREGISTRATION_FACE_PORTS.md` (committed before the run), `face_port_probe.py`, `face_port.out.txt`. Reading F: an oriented
face uses 2 ports per node; weights read as port-use fractions; valence maximum 6 ports per nucleon (out 3 + in 3).
Compared: the old cap rule and PR 12115's contact budget (edge share 1/2, class `BondShareIsContactCount`; cells keep the cap).

| rule | interior edge ports | interior face ports | total | valence max |
|---|---|---|---|---|
| cap (pre-12115) | 3 | 12 | 15 | 6 |
| R-b (PR 12115) | 6 | 12 | 18 | 6 |

Mean total per nucleon at A = 16, 80, 208: cap 10.6, 12.0, 12.8; R-b 10.7, 13.2, 14.5 (max up to 20.5). P1, P2, P3 held.
Reading (scope a): R-b's edge term alone equals the valence maximum 6 exactly in the bulk (this is the W6 budget), so
under reading F the cell terms cannot be additive with the edges: the same 6 ports would be spent three times
over. Both rules add edge, face and tetra terms. Overlap with PR 12115: R-b raises the edge budget from 3 to 6 and in
doing so uses up the whole port budget on edges. Whether faces replace or share edge ports is not in the corpus; it
would have to be a Lean statement about oriented-cycle port use before any weight changes. The q-6j cell weight
was not done in this pass.

### What each answer would mean for the contact-budget row (PR 12115, `BondShareIsContactCount`)
Lean: `QOU/Nuclear/OrientedCyclePortUse.lean` (core only, `lean -DautoImplicit=false` exit 0, no sorry). Three classes, none with an instance:
`FacesAreAdditive`, `FacesShareEdgePorts`, `FacesReplaceEdgePorts`. Proved: additive faces do not fit when edges already use 3+3 ports;
share and additive are incompatible at any node with a face; an additive face keeps out = in.

| answer | consequence for the row (all Conditional, nothing wired) |
|---|---|
| additive | contradicts the valence maximum 6 at every interior nucleon already for the edges alone (R-b edges = 6). The row would need edges cut to 0 to admit faces, i.e. it cannot stand as written. |
| share | edges and faces draw on the same 6 ports. Then the row's edge term is the port-bearing term and the face/tetra terms must be re-read as corrections inside it, not added to it. The bulk total would be capped at the edge value, so the 6.11 % mean error would have to be re-derived on a non-additive assembly. Compatible with the class as a statement about edges only. |
| replace | faces carry the ports and edges become bookkeeping. The edge share s = 1/2 per contact would lose its role and the class `BondShareIsContactCount` would no longer be the operative conjecture; it would be replaced by a statement about faces. |
None is selected here. Either "share" or "replace" changes how the row's terms are summed; "additive" is excluded by the valence maximum if reading F holds.

## Addendum: q-6j cell weight vs production rho (preregistered, run)
`PREREGISTRATION_Q6J.md`, `q6j_cell_probe.py`, `q6j_cell.out.txt`. Exact Fractions at the proton-pin rational q; Kauffman–Lins Tet and theta,
sanity-checked: with one edge colour 0 the Tet equals the theta for the three admissible zero-edge cases tested (ratio exactly 1).
N = 8 admissible colourings of the six edges by colours {1,2} (reported before any value). Statistic T = Tet^2 / (product of the four vertex thetas).
Values: 0.02669 (3 colourings), -0.10970 (4), 0.02815 (all-2); rho^2 = [2][3]/[4] = 1.48931. Exact matches: 0 of 8; closest |T/rho^2 - 1| = 0.981.
P1 held. P2 as written was wrong: the all-1 colouring is not admissible (1+1+1 odd), so there is no all-spin-1/2 tetrahedron; recorded, not edited out of the prereg.
Scope (a) negative for the spin-{1/2,1} family only; higher spins, edge-Delta normalisations and colour-labelled cells are untested. So rho is not
the squared 6j of this family under this normalisation. Nothing wired.
