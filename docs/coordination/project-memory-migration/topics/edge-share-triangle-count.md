---
name: edge-share-triangle-count
description: 2026-12-05 edge share s(t) by triangle count; negative edge-local; PR 12151, issue 12150
---
- PR 12151, issue 12150, audit docs/audits/2026-12-05-edge-share-by-triangle-count.md, probe computations/probes/edge_share_triangle_count/ (needs PR 12115 evaluator in /tmp/ev; pip mpmath numpy scipy sympy python-flint, pip -e tools/qou-substrate).
- Complex t per edge: A=40 t=2:30, 3:72, 4:48 (bulk is t 2..4, not 4).
- Tested z_D^(t/4), linear, z_D^max(0,t-2) (E3, post-hoc selected): none pass light + bulk. E3 light ok, holdout wins 61.5%, bias +5.5%, +25% at A=8. Uniform z_D holdout +0.1%, 72% wins.
- Later (PR 12151 merged): N1 = z_D^min(1,n_t/n_e) on corpus Coulomb: bulk +0.4%, 2H/3H/3He fixed, 4He -18.8% (share not decomposition: prod cap s_eff 1.0 at 3H/4He, 0.49 16O, 0.39 40Ca). Lattice coul_beta is 3-4x weaker than corpus coulomb_energy_mev and flips ranking. Lean class EdgeShareIsMarkovPowerOfCells compiled. PR 12242/issue 12241: Markov step per cell, counts n_t / n_t+n_tet equal, discounting tets fixes 4He but bulk +6..26%; exponent not derived.
- Post hoc: uniform s* rises smoothly 0.98 (2H) -> 0.614 = z_D at A>=28 (0.2%). Hypothesis: cell-level weight, untested. Nothing wired.
- Tait word check (PR 12245, issue 12244, scope a): production word has A-1 interface letters not n_e; no per-face letters in corpus; dn_t=dn_e only at A=4,6,8; counts cannot separate n_e from n_e+n_t. Exponent not derived by word route.
- Face-lettered Tait word (PR 12251, TL sigma=q-e, tau(sigma)=z_D): R=ln|t_ef|/ln|t_e| far from (n_e+n_t)/n_e, faces RAISE trace, order reversal moves R 40-100%. Negative, excludes only conjugated-bridge letter. Untried: Y-Delta fresh-strand face letter.
- Y-Delta fresh strand (PR 12264, A<=5 only; dense TL infeasible for A 6..8): one crossing on a fresh strand gives z_D per face exactly (Markov stabilisation, assumption restated); 3-crossing star e=0.48-0.70, order dependent. Exponent still assumed.
- Impedance (PR 12267, 2548 nuclei, corpus Coulomb, arb+mpf): leverage share NL fails (-37% median); z_D^(1-R_e) == z_D^(beta1/n_e) by Foster, over-binds bulk (+8.6% A5-40, +18% A>100), 4He -16.0. Untested: strength-weighted conductances, face conductances, Coulomb-network response readout. Whole-pop (A>=5) R0 beats N1 (-5.0 vs +7.7 median signed) in the uncapped-edge K assembly: heavy-A share wants <z_D.
- Weighted/face/response networks (PR 12272, stacked on 12267): bond weights == unit (Foster); face c=1+t/3 trades bulk (+8.6->+4.5 A5-40) vs 3H/4He; FCC Kron response worst (share ~0.22 at A=16). None supported. Untried: port cap min(1,3/deg) as a network conductance. Lesson: first 12267 version claimed no float64 but used float()/statistics.mean on shares; keep shares mpf.
