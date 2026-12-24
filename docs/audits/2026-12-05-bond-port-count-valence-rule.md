# Bond port count: the valence rule excludes one port per two-body bond (2026-12-05)

Issue #11855, beans `qou-brng`, `qou-h1e0`; route 3 of #11836 / #11840. Preregistration:
`computations/probes/bond_port_count/PREREGISTRATION.md` (committed before scoring). Lean:
`QOU/Nuclear/BondPortNeutrality.lean` (lean-direct exit 0, axioms `propext` only, no `sorry`).
AME2020 is the comparison boundary for the probe only; no data enters the Lean.

## Literature first

The corpus premise is the Cautis–Kamnitzer–Morrison sl₃ web valence rule already formalised in
`CKMWebPortCapAndModeSum` (`cautis-kamnitzer-morrison2014`): a (3,3)-web node has 3 outgoing and 3
incoming ports and out − in ≡ 0 mod 3. Colour-singlet exchange between baryons proceeds through
colour-neutral channels (meson-like q q̄ pairs, or three quarks), not a single colour line: this is
the standard confinement statement the rule encodes. Wigner (`wigner1937`) saturation of the alpha
is the empirical shape; it is not used in the proof.

## Result 1 (proved): the two-body bond is a conjugate pair

A connected two-node web needs the rule at both ends. With a + b strands (a one way, b the other),
`a + b = 1` is never neutral (`bond_one_strand_not_neutral`), and `a + b = 2` is neutral only as
(1, 1) (`bond_two_strands_are_a_pair`). So a two-body bond cannot draw one fundamental port; the
cheapest neutral bond is the strand pair, which is production's rule. The class
`BondUsesOneFundamentalPort` reads as a rule for the edge term and stays without an instance, now
with a reason: as a model of the two-body edge it contradicts the valence rule. Scope (b); the
invariant is the triality (mod 3) of the port multiset.

## Result 2 (proved): even as a global web, single strands cannot make the alpha

If every bond is one oriented strand, a node with out, in ≤ 3 is neutral only at degree 0, 2, 3
(pure source or sink), 4 or 6; degree 1, 5 and ≥ 7 are impossible. Consequences:
K₂ and K₆ fail on degree, K₄ fails outright (`k4_no_single_strand_orientation`, all 64 orientations),
and K₃, K₅, K₇ succeed (cyclic tournaments). So one strand per bond admits K₅ and K₇ but not the
corpus's K₄ for ⁴He; the earlier "one port admits seven" count (`one_port_admits_seven`) missed
this. Single strands do occur inside oriented cycles (a face uses two ports per node for its two
bonds); that is a statement about faces, not about the edge term, and it is the one place W6's
accounting could be right.

## Probe (diagnostic, scope a)

`bond_port_neutrality_probe.py`, 2542 rows with A ≥ 5, base evaluator of this branch (the W6 error
there re-measures at 8.13 % mean, heavy band +5.3 %, against 7.3 % / +4.2 % recorded after PR 11289;
the difference is the branch base, not this work).

| prediction | result |
|---|---|
| Q2 Spearman(W6 error, bad-node fraction) ≥ 0.30, rows |N−Z| ≤ 1, 5 ≤ A ≤ 56 | **fails**: −0.287 (78 rows) |
| Q3 ≥ 50 % of W6's extra edge weight on edges touching a bad node, A 5–16 | holds, **not informative**: 91.6 %, but bad nodes are 56 % of nodes at A 5–16 and 80–83 % above, and the share is 92–97 % in every band |

So the port-count exclusion does **not** explain where W6 overbinds light nuclei: the data do not
track the bad-node fraction, and Q3 passes only because almost every node is "bad" in a dense
nearest-neighbour cluster (the production graph has degrees 5–12, far from the neutral set). That
last fact is itself a finding: the nearest-neighbour cluster graph is not a single-strand web at
all, so W6's per-edge reading has no web realisation in the clusters it is applied to. The
overbinding at A ≤ 16 remains attributed to the asymmetry energy (+66 % at |N−Z| ≥ 2, `qou-o16c`)
plus a +5 to +12 % uniform part; this probe does not resolve that part.

## What this changes

- W6 cannot be derived. The wired Conditional row stays Conditional, and its class now has a
  recorded structural obstruction at the edge level; nothing is rescored or unwired here.
- The per-contact deficit (about 0.58 MeV, factor 2 over production at degree ≥ 6) is not supplied
  by "one port per bond". The two sibling routes (quartet junction word, octahedral cell) are
  unaffected.
- Open next step (not done): the weight of an oriented-cycle cell (a face with single strands) in
  the cluster expansion, which is the only place single strands are neutral.

## Options for the owner

Default if nothing is said: W6 row stays Conditional on a class with no instance.
1. Keep the row and add this obstruction to its note (recommended: no number moves, record is honest).
2. Retire the W6 row to backup; moves the scorecard back to production's 30.8 % on this base.
3. Ask for the oriented-cycle (face) weight derivation as a new route.
