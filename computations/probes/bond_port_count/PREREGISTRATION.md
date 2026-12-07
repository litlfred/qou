# Bond port count: does a bond draw one fundamental port or a strand pair? (preregistered 2026-12-05)

Issue: see PR body. Beans `qou-brng`, `qou-h1e0`. Route 3 of the strong-volume deficit
(`docs/audits/2026-12-05-strong-volume-deficit-map.md`, section 5, item 3). Written before any
scoring. No AME value enters any proof; AME2020 is the comparison boundary for Q4 only.

## Question

`BondUsesOneFundamentalPort` (W6) says a bond's share at a degree-d nucleon is min(1, 6/d), i.e.
each bond consumes one of the six density-web ports. Production consumes a conjugate pair
(share min(1, 3/d)). Can the corpus's own valence rule decide which?

## Premise taken from the corpus (not from data)

`prop:ckm-web-port-cap-and-mode-sum` item 1: a density node is a (3,3)-web with 6 boundary ports,
3 outgoing (V) and 3 incoming (V*), and is colour-neutral: (out - in) = 0 mod 3. A bond is a strand
(oriented edge) between two nodes. This is the web gluing rule, so it binds every closed web.

## Hypotheses

H-A (two-body bond). A connected two-node web needs the rule at both nodes, so a bond carries
(a, b) strands in the two directions with a - b = 0 mod 3. Then a single strand (a, b) = (1, 0) is
excluded, and the cheapest bond is (1, 1): a conjugate pair.

H-B (single-strand webs). If every bond is one oriented strand, a node of degree d (out + in = d,
out <= 3, in <= 3) is neutral only for d in {0, 2, 3, 4, 6}, and d = 3 forces a pure source or sink.
Consequences to be proved by `decide`: complete graph K_n has a neutral single-strand orientation
for n in {1, 3, 5, 7} and for no other n; in particular K_2, K_4 and K_6 have none. With
conjugate pairs, K_n fits the six ports for n <= 4 only.

H-C (the alpha). The corpus reads 4He as exact saturation of K_4. H-B says that reading is
impossible with one strand per bond and possible with a pair.

## Predictions (data part, diagnostic only)

Notation: "bad node" = a node of the production cluster whose raw nearest-neighbour degree is not in
{0, 2, 3, 4, 6}. E_W6 is the signed error (B_W6 - B_AME) / B_AME of the wired W6 reading (probe
`computations/probes/extensive_term_contact/w6_reading_probe.py`, Coulomb as in production).

- Q1 (exact, Lean, no data): H-A, H-B, H-C hold as stated.
- Q2 W6 overbinds where single-strand webs are impossible: over rows with |N - Z| <= 1 and
  5 <= A <= 56, Spearman correlation between E_W6 and the bad-node fraction is at least 0.30.
  Falsified by a value below 0.15.
- Q3 The share of W6's extra edge weight (W6 minus production) that sits on edges touching a bad
  node is at least 50 % for A in 5..16. Falsified below 30 %.
- Q4 No rule is wired and no row is rescored on the strength of Q2 or Q3. If Q2 and Q3 both fail,
  the Lean result stands (it does not depend on data) and the overbinding at A <= 16 is not
  explained by port-count neutrality.

## What would count as a derivation, and what would not

Counts: Q1 proved sorry-free from the valence rule, with `BondUsesOneFundamentalPort` left without
an instance and a theorem that the class forces a configuration the valence rule excludes at K_2.
Does not count: any statement that W6 "fits" or "fails" by error size; any weight chosen to match
0.58 MeV per contact. A bond-level exclusion of W6 refutes the reading for the edge term only
(scope b, invariant = triality of the port multiset); it does not say the missing per-contact term
is absent, only that one port per two-body bond is not its source.
