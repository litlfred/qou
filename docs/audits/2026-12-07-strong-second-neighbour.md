# Second-neighbour strong pairs close most of the heavy shortfall, but the tail does not converge

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired · Owner card 15:41:41Z, "Do all of these, row first" · **Preregistration:** `computations/probes/strong_second_neighbour/PREREGISTRATION.md` (commit 6e2b566e9, before any number) · **Probe:** `probe.py`, witness `strong-second-neighbour.witness.json`.

## Result
Every strong term in the count sits on nearest-neighbour contacts. Reading the one-density Yukawa range (a = λ̄_π/2 at spacing d = (3/2)λ̄_π) as a pair interaction gives a second-neighbour pair (the octahedron diagonals, √2·d) the ratio y₂ = e^{−3(√2−1)}/√2 = 0.20409 of a nearest-neighbour pair. The preregistration wrote 0.2036; the formula is what was run, and the probe prints the exact value. Adding those pairs at the bulk share 1/2, with no parameter, to the ladder row:

| arm (2542 nuclides) | mean | median | weighted | A ≤ 16 | 17–56 | 57–150 | ≥ 151 | added bulk at N = Z |
|---|---|---|---|---|---|---|---|---|
| ROW: site sum + octahedra + TF + ladder | 7.21 % | 7.31 % | 7.47 % | −7.9 | −2.3 | −6.3 | −8.2 | — |
| **NN2: + second neighbours** | **3.36 %** | 3.05 % | 3.05 % | −5.7 | +0.9 | −2.3 | **−3.4** | 0.56 MeV |
| NN23: + third neighbours too | 3.37 % | 2.80 % | 2.84 % | −4.1 | +4.4 | +2.6 | +2.9 | 1.36 MeV |

| prediction | outcome |
|---|---|
| P1 NN2 adds 0.4–0.8 MeV per nucleon in the bulk | held: 0.56 |
| P2 NN2 heavy between −5 % and −1 % | held: −3.4 % |
| P3 light moves by less than +3 points | held: +2.2 |
| P4 third neighbours change every band by less than 1 point | **failed**: +3.5 to +6.2 points |
| Bar: heavy up ≥ 3 points, light up ≤ 3, mean below 7.21 % | **passed** |

## The caveat that matters
P4 failed, and it decides how to read the pass. Third neighbours are numerous (12 pairs per site against 3 for second neighbours), so although each weighs only y₃ = 0.064, they add 0.80 MeV per nucleon, more than the second neighbours did, and push heavy nuclei to +2.9 %. A Yukawa pair tail summed over the whole lattice would add more still. **So "the strong pair interaction has a Yukawa tail" does not give a number: where the sum stops is a choice, and stopping at the second neighbours is what makes NN2 work.** That is selection unless something in QOU's structure fixes the cut-off.

One structural cut-off exists, and it was **not** preregistered: the FCC Delaunay complex is made of tetrahedra and octahedra, and the pairs that share a cell are exactly the nearest neighbours (cell edges) and the second neighbours (octahedron diagonals). Third neighbours share no cell. If strong pairs act only inside a cell, NN2 is the whole sum. That reading came after the numbers, so it is a hypothesis to test, not a result.

## What would test it
A preregistered test of the cell-pair reading on something it predicts that this table did not fix. For example: the inter-alpha excess 8Be − 2·4He (8Be has one octahedron and its diagonals), the light-band odd-even pattern, or the per-conversion β step (the diagonal pairs change the isospin slope).

## Literature
Long-range tails of the nuclear force (one-pion exchange, Yukawa 1935) are standard. In lattice EFT the one-pion exchange is summed over all lattice separations, with the short-range part fixed by contact terms (Lähde and Meißner 2019). No held paper gives a cell-local cut-off for an FCC strand network. No new paper ingested.
