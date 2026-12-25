# Cup-cap cycle term at A = 5 and 6 (premise 2 of `OneBondPerQuarkMaximalGraph`)

Committed before any A = 5 or 6 number is computed. Scope (a). Nothing wired. Owner card tap "R1 degree cap" (2026-12-12 10:48Z), owner "y... or reuse" (10:56Z), coordinator relay 10:56Z. Audit: `docs/audits/2026-12-12-deuteron-cupcap-weight.md` addendum 9 and the addendum that follows this run.

## Tool
Reuse the sparse one-basis-vector two-row evaluator `TwoRowTowerRep` in `crates/qou-gg-eval/src/tower_gt.rs` (MPFR, 320 bits, proton-pinned q0). Add one letter, the cup-cap `Cap(g) = q - sigma_g`, and an example binary. The Python probe `computations/probes/cupcap_cycle_term/he4_port_rule.py` is the reference for the word layout (transport by sigma / sigma^-1 over the gap, e at the last gap, transport back; the bond word is appended after the cell of the later nucleon).

## Observable
`L(G) = -ln r(G) / ln[2]_q` with `r(G) = tr_M(word(G)) / tr_M(word(no bonds))`, same cells in both. In the bare-cell case `L = n_bonds` exactly. The cell loss is `n_bonds - L`. The marginal gain of a bond e in G is `dL_e = L(G) - L(G - e)`.

## Graphs (fixed now, one bond per strand)
* A = 4 (validation): K4 Tait route, the six bonds of `he4_port_rule.py`.
* A = 5: nucleons 0..4, edges 01, 02, 03, 12, 14, 24, 34 (degrees 3,3,3,2,3; seven bonds, one strand unused). Strand slots at a nucleon are assigned to its incident edges in increasing order of the neighbour index (assignment S1); the second assignment S2 reverses that order.
* A = 6: K3,3 with parts {0,1,2} and {3,4,5}; nine bonds, all 18 strands used; assignment S1.
* Cells: A = 5 "ppnnn"; A = 6 "pppnnn" (bare V^3 cell "v" for all as the bare reference). Both over and under transport.

## Predictions (declared before running)
* **V1 (validation).** The Rust evaluator reproduces the Python probe at A = 4 bare K4: `L = 6.0000000000000` (to 12 digits) and `pnpn` over `L = 5.855920453` (to 8 digits). If it does not, no A = 5, 6 number is reported.
* **P1.** Bare cells at A = 5 and 6 read `L = n_bonds` exactly (7 and 9), both assignments, over and under.
* **P2.** With cells (average over the 5 or 6 nucleon relabellings is NOT taken; the declared order ppnnn / pppnnn is used, plus its reverse), the marginal gain of every bond satisfies `dL_e > 0.5`. Premise 2 holds at that size if this is true for all e and both transports; it fails if any `dL_e <= 0`.
* **P3.** The total cell loss `n_bonds - L` is at most 0.3 at A = 5 and 0.45 at A = 6 (linear extrapolation of the A = 4 value 0.09 to 0.14 per cycle structure, not a fit).
* **P4.** The loss does not depend on the strand assignment by more than 0.05.

## What each outcome means
All of P1, P2 pass: premise 2 is supported at A = 5, 6 for these graphs (one graph per size, one cell order), still not a proof for all graphs. Any `dL_e <= 0`: the maximum count does not win there, a scope-(a) counterexample to premise 2 for that graph. P3 and P4 are diagnostics.
