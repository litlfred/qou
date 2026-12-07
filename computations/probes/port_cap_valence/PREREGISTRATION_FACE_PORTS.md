# Preregistration: face-port reading (2026-12-05), written before the face probe is run
Replaces the exploratory block in `port_cap_valence_probe.py`. Scope (a), no AME, mpf 50 dps, nothing wired.
Reading F (hypothesis, not a theorem): an oriented face uses 2 ports per node (one in, one out). Weights are read
as the fraction of a port-use (the meaning the cap has for edges). Valence (`BondPortNeutrality`): a node has out, in <= 3,
so total ports per nucleon <= 6, and neutral degrees are 0,2,3,4,6.
Two weight rules compared: (cap) production before PR 12115: edge sqrt(cap cap), cells cap-geometric-mean;
(R-b) PR 12115: edge share 1/2 per contact (class BondShareIsContactCount), cells keep the cap.
Per A in {16,80,208}: mean and max of P_v = edge ports + 2*sum face weights. 2 rules x 3 A x 2 numbers = 12.
P1 (bulk, exact) cap rule: edge 3, faces 12 (24 faces x 1/4 x 2); R-b: edge 6, faces 12. Totals 15 and 18.
P2 both totals exceed the valence maximum 6 at interior nucleons.
P3 R-b edge ports alone equal the maximum 6 exactly in the bulk, so any face port use is not additive with edges.
Classification: scope (a) on the production sums; P3 is arithmetic. No replacement is chosen.
