# Projector bond share: does a bond's share see e or P₀? (2026-12-18)

Bean qou-h1e0 (W6). Owner question, 14:37Z: "Does a bond's share see e or the idempotent P₀ (e = [2]P₀)?" Owner tap at 14:39Z:
"Prove, then preregister a row". Lean: `QOU/Nuclear/ProjectorBondShare.lean` (no sorry). Probe:
`computations/probes/projector_bond_share/` (preregistered in commit df6bb889c4 before any score).

## Literature first
Jones (1983): Jones–Wenzl idempotents. The Markov trace of the channel projector P_j on two strands is
[j+1]/[2]², the Plancherel weight of channel j. Corpus: `TurnbackTraceShare.idempotent_trace_mul` already gives
tr(E/[2]) = 1/[2]². `BulkEdgeShare` gives the port bound 4s ≤ 1. `BondWordReadingsTrace` (PR 15454) gives the
consistency matrix.

## Argument for P₀ (premise: a share is the trace probability of a channel projector)
1. The shares of the two projectors add to one: tr P₀ + tr P₁ = 1 (`projector_shares_sum_one`). The element e is not a
   projector (e² = [2]e), so tr e is [2] times a probability.
2. Port conservation holds for every q: 4·tr P₀ ≤ 1, with equality iff q² = 1 (`projector_share_port_bound`,
   `projector_share_port_eq_iff`). By contrast tr e breaks the bound whenever q² + 1 < 4q
   (`cupcap_share_breaks_port_bound`).
3. This agrees with PR 15447: the bonded octahedron has zero cell energy once each edge's [2] is divided out.
4. This agrees with M1's Plancherel weights.

The premise itself is not derived. It stays a reading.

## Score (comparison only, nothing wired)
Q (s = 1/[2]²): mean error 34.0 %, underbinding in every band (−32.6 / −34.3 / −34.0 %). Both predictions hit.
Under P₀ the missing ~34 % is flat in A, so it is extensive and must come from cell terms rather than the edge
weight. See `computations/probes/projector_bond_share/RESULTS.md`.
