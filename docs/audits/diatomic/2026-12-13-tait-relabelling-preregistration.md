# Preregistration: relabelling arm on the Tait network (issue 13793; bean qou-tnur)

Committed before `computations/probes/diatomic_tait_relabel_probe.py` is run. Scope (a), nothing wired, no measured input. Claimed in bean qou-tnur (bean push not possible from this session: the beans mount timed out earlier; this document is the record).

Harness: `computations/probes/diatomic_tait_filtration_probe.py` from PR 13868 (branch claude/diatomic-bound-weight-2026-12-12), copied unchanged; the earlier negatives (pressure, weak-vertex, F1/F2) come from that harness and I cross-checked it: its E0 control gives 7.428473163513... at A = 8, mode S, matching the recorded PR 13817 value 7.428473. So the harness was available after all.

Literature first: the network is the signed Tait graph of the closed braid (Kauffman 1989; Goeritz matrix, Gordon-Litherland 1978); conductance on it is the Potts/random-cluster edge weight. Corpus: `TaitGraphTower.lean`, `tait_edge_weight_probe.py` (weights derived from the Kauffman split). No source says which third of the generators is the 'interface' class.

Relabelling arm RL(c), c in {0,1,2}: the generators g with g mod 3 == c are the interface class (multiplier P = q + 1/q - 2, as in E1), the others 1. c = 2 is the corpus labelling (E1). RLavg is the arithmetic mean of G over c = 0, 1, 2 (the average over relabellings of the three strands within a nucleon). Modes U and S, bond average, A in {8, 12, 17, 24, 40, 56}. (The older note 'exact only for A <= 5' concerns exact symbolic evaluation; the numeric arb harness runs at these A.)
- P1: RL(2) reproduces E1 of PR 13868 (statistic 6.24 in S, 6.24 in U as recorded) to three digits.
- P2: for every c and for RLavg, in both modes, max/min of G*A over the A set exceeds 2.0 (not flat), i.e. relabelling changes the saturation level but not the A-dependence.
- P3: G(RL(0)) and G(RL(1)) differ from G(RL(2)) by more than 5 percent at A = 24 in mode U (the labelling matters), reported only; no pass/fail on direction.
Default if nothing is decided: nothing changes.
