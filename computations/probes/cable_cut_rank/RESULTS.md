# Results: the convention-D TL sweep does not cut along 2-strand cables

Issue #12702, bean `qou-sv7h` (also `qou-2tuv`, `qou-53p1`). Preregistration and its three
addenda: [`PREREGISTRATION.md`](PREREGISTRATION.md) (each committed before the numbers it
predicts). Probes: [`cable_cut_rank_probe.py`](cable_cut_rank_probe.py) (blocks over a TL₃ basis,
witness [`cable-cut-rank.witness.json`](cable-cut-rank.witness.json)) and
[`species_rank_probe.py`](species_rank_probe.py) (blocks restricted to the production proton /
neutron words, witness [`species-cut-rank.witness.json`](species-cut-rank.witness.json)).
Exact arithmetic only; no measured value enters.

## The question

The bean scan proposed that the cells of `binding-scale-tl.witness.json` might factorise along
2-strand cables, so that `cable_chain` (PR #12649) and `pyhecke.support_split` would give a cost
linear in A in place of the sweep's ×4.6 per nucleon (¹²C sequential capture: 15,500 s at 3072
bits, peak 2,674,440 = Catalan(14) terms).

## The test

Each nucleon block occurs once in the atom word, so the cell trace is multilinear in the blocks.
Flattened at a bipartition S | Sᶜ of the nucleons, its rank r_S is a lower bound that holds in
every layout: a cut of the closure through a k-strand cable separating S from Sᶜ forces
r_S ≤ dim TL_k = Catalan(k) (by `reduce_to_cable`, the far side reduces into the cable
algebra), and a one-strand cut forces r_S = 1. Ranks over 𝔽_p (p = 2⁶¹ − 1) are lower bounds on
the ranks over ℚ at that q, hence on the generic rank over ℚ(q).

## Controls

| check | result |
|---|---|
| K1 TL₃ basis independent | Gram rank 5 |
| K2 production blocks through the probe's program reproduce the witness cells, A ≤ 6 | all 18 witness rows with A ≤ 6, to 1e-38 |
| K3 gg chain, every prefix cut | rank 1 at A = 3..6, every field (the proved one-strand connected sum) |
| cross-check | species ranks computed directly agree with the TL₃ tensor contracted to species (A = 4, 5, 6) |

K2 tolerance is 1e-38, not the preregistered 1e-40: the witness prints 40 significant digits.

## Sequential capture: prefix cut ranks r_J ({0..J} | {J+1..A−1})

Both variants (over, under) give identical ranks in every row. Fields: ℚ at q = 3/2 for A ≤ 5;
𝔽_p at the rational proton pin and at a random q for every A; all fields agree.

| A | blocks over TL₃ (dim 5) | best nucleon order (max prefix rank) | physical p / n blocks | best order |
|---|---|---|---|---|
| 3 | [1, 2] | 2 | [1, 2] | 2 |
| 4 | [1, 2, 2] | 2 | [1, 2, 2] | 2 |
| 5 | [1, 2, **5**, 2] | 5 | [1, 2, **4**, 2] | 4 |
| 6 | [1, 2, 5, **10**, 2] | 10 | [1, 2, 4, 4, 2] | 4 |
| 7 | — | — | [1, 2, 4, **8**, 4, 2] | 8 |
| 8 | — | — | [1, 2, 4, 8, 8, 4, 2] | 8 |

**H2 (rank ≤ 2 at every prefix cut) is refuted at A = 5**, exactly over ℚ, and no reordering of
the nucleons rescues it (best-order column). The species follow-up **H4s (rank ≤ 4) is refuted
at A = 7.** Two fits were stated before the next row was computed: the first
(min(Catalan(J+1), Catalan(A−J)), for A = 6) **missed** at J = 3; the second
(2^{min(J, A−1−J)} on species, for A = 8) held.

## What it means

- **Cable width.** A geometric cut separating the nucleons along any boundary needs at least
  3 strands at A = 5 (rank 5 > Catalan(2)), at least 4 at A = 6 (rank 10 > Catalan(3)), and at
  least 4 on the physical blocks at A = 7, 8 (rank 8 > Catalan(3)). The width grows with A, so
  `cable_chain` with fixed-colour cables cannot make the sequential-capture sweep linear in A.
  This applies equally to the colour-k cuts of #12732 / #12742: each cut is one channel of a
  cable, and the number of channels needed is at least r_J.
- **On the physical blocks the cells are as entangled as they can be**, apart from nucleon 0,
  which enters as a scalar: r_J = 2^{min(J, A−1−J)} at A = 6, 7, 8. Any evaluation that adds whole
  nucleons one at a time and works for every p / n assignment must carry at least
  2^{⌊(A−1)/2⌋} numbers at the middle cut. That is a lower bound of about √2 per nucleon, against
  the ×4.6 per nucleon the sweep measures; whether a better contraction reaches it is open and
  not claimed here.
- **The gg-chain route is already linear** (one-strand cuts, `towerTr_ggChain`); nothing new.
- **qou-2tuv, qou-53p1.** The cable-chain route the bean scan matched for them assumed the atom
  word is a chain of fixed-width cable pieces. For sequential capture it is not; the beans are
  not unblocked by this route.

## Not covered

Cuts through a nucleon block; routes other than the witness's two; generic-z (convention A)
traces. TL₃ ranks at A ≥ 7 (5^A cells; not run). No content block changed.
