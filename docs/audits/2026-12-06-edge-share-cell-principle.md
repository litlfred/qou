# A cell-level principle for the edge-share exponent (scope a, nothing wired)

Preregistration committed first: `computations/probes/edge_share_cell_principle/PREREGISTRATION.md`. Probe and witness: `computations/probes/edge_share_cell_principle/`
(mpmath, 30 dps, shares mpf; 2542 nuclides, ladder arm LE as in `2026-12-05-ladder-plus-edge-share.md`). Literature: `/mnt/project-files/yd-rmatrix-lit/graph-sum-alternatives.md`
(Kikuchi counting numbers, junction trees). The baseline N3 = z_D^(n_t/n_e) is reproduced: mean 3.4319 %, weighted 1.9745 %.

## What the cell-level reading gives
1. **Why n_t/n_e and not n_t+n_tet over n_e (identity, checked on every 25th nucleus).** Every triangle has three edges, so sum_e t_e = 3 n_t exactly. If each triangle carries one
   Markov step z_D and divides it equally among its three edges, edge e carries exponent t_e/3 and the *mean* exponent over edges is n_t/n_e. N3 is the global-mean form of this rule.
   That explains the triangle count and the denominator, but the premise "one Markov step per triangle" is still the 12242 assumption. Not derived from the trace rules.
2. **Candidate A, per-edge form** s_e = z_D^(t_e/3), edge-energy-weighted: bulk (FCC, t_e = 4) 0.5204. Whole table, arm LE: mean **3.292 %** (N3 3.432), weighted **1.904 %** (N3 1.975),
   median signed -1.07 % (N3 -1.46). Medium 20<A<60: 5.52 / 5.42 (N3 5.95 / 5.85); heavy A>=60: 1.89 / 1.73 (N3 1.98 / 1.78). The gain is Jensen's inequality only: z_D^x is convex in x,
   so averaging shares over unequal t_e gives a share up to 0.0076 above z_D^(mean exponent). Where all t_e are equal (4He) A and N3 coincide.
3. **Candidate B, Kikuchi counting numbers on triangle + tetrahedron regions** (c_tet = 1, c_T = 1 - m_T): total exponent n_t - 3 n_tet, which is M4 of PR 12242. Bulk share 1.386 > 1.
   Over-binds: mean 27.8 %, weighted 30.4 %, median +27.9 %. Negative, as predicted.
4. **Candidate C, Euler characteristic of the edge link** (analytic): the Kikuchi count of the edge region is c_e = 1 - t_e + m_e = 1 - chi(Lk e). An interior edge of a 3-manifold has a circle link,
   chi = 0, so c_e = 1 and no function of chi(Lk e) varies across the bulk. It cannot give 1/2. Negative without the table.
5. **Diagnostic D, chordality (junction tree hypothesis)**: the contact graph is chordal only for A <= 6 (`11111000...`); from A = 7 it is not. The 7 chordal nuclides in the table have N3 mean |error|
   189 % against 7.7 % for the 422 non-chordal nuclides with A <= 60, the opposite of "N3 is exact on chordal complexes". Confounded (the chordal set is exotic light nuclei, and the ladder arm is bad at light A),
   so this neither supports nor refutes the 2-tree exactness claim; the table cannot test it. The exact test on A <= 5 needs the dense TL trace of PR 12264, not rerun here.

## Preregistered criteria for A
C1 cell counts and z_D only, no fitted constant: yes (with the declared one-step-per-triangle assumption). C2 bulk in [0.45, 0.65]: yes (0.5204). C3 light A<=8 mean below N3: 101.49 vs 101.68, yes but by 0.2 points and meaningless
(the light arm is dominated by the Pauli ladder, 2H -1047 %, not by the share; the share moves 3He..8Be errors by <= 1.1 points). C4 whole table no worse and one strictly lower: yes on both.
Predicted before the run: difference under 0.5 points and unlikely to pass C3/C4. It passed C4 narrowly: 0.14 points mean, 0.07 points weighted.

## Verdict
- A passes the preregistered bar as a zero-parameter per-edge refinement of N3. It does **not** derive the exponent: the Markov step per triangle stays assumed, and light nuclei (A<=20 mean 27 %) are unchanged in kind.
- The rule explains why triangles (and not tetrahedra) set the exponent: sum_e t_e = 3 n_t. Adding tetrahedra through Kikuchi/Moebius counting numbers (B) over-binds by 30 %.
- No standard principle (Kikuchi counting numbers, Moebius inversion over the cell poset, link Euler characteristic) fixes the per-triangle step itself.
- Not wired. Wiring A would replace the compiled class `EdgeShareIsMarkovPowerOfCellsUncapped` by a per-edge class (needs a new Lean class, a full-table rerun and the owner's go); nothing Derived.
