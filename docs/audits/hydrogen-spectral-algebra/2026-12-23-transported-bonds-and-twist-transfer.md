# Bonds between nucleons that are not neighbours, and what a conserved twist gives (2026-12-23)

Fourth note of the thread "Close mass, binding and spectra gaps". Beans `qou-rf43`, `qou-gle4`. Lean only; no paper
text, number or status changes. No measured value enters a proof, and no scored value uses these files.

## Literature and corpus

Ocneanu trace: Jones, Ann. Math. 126 (1987). Rydberg–Ritz: Bohr 1913. Cited from memory, not re-read. Corpus:
`docs/audits/2026-11-22-light-nuclei-a2-a3-gg-chain.md` (§7 to §9 and the locality and product rules, measured on
finitely many cells), `NucleonVertexBond.lean`, `BohrFrequencyRule.lean`.

## 1. One bond into each nucleon (`QOU/MassTheory/NucleonTransportedBond.lean`)

A bond from any earlier nucleon into the last one is `c V^k c⁻¹`, with `c` a word on the strands to the left. For every Markov
trace with the quadratic and braid relations, over a commutative ring:

* its trace is `tr(a) · bond k`, for every left factor `a` and every such `c` (`tr_transported`). So neither the starting
  nucleon nor over or under passage matters. `tr_first_third` writes out the bond from the first to the third nucleon;
* with exactly one bond into each nucleon after the first, the trace is the product of the bond factors (`tr_tree`). The logarithm of
  bound over free is then exactly a sum over bonds;
* in convention D, a tree of `V³` bonds between production nucleons has a trace above the free value
  (`tree_three_gt_free`), so the ruled logarithmic law binds no such tree.

This proves the locality rule for trees and the product rule for bond sets in which no two bonds share a receiving nucleon.

## 2. Two bonds into the same nucleon (`QOU/MassTheory/NucleonTwoBonds.lean`)

For a transported `V^j` and a neighbour `V^k` into the same nucleon, with `x = g_n` the bridge generator,

`tr = tr(a) · bond (j + k) + γ(j, k) · δ`, `δ = tr(a c x c⁻¹ x) − tr(a x²)` (`tr_two_bonds`).

So the starting point and the passage enter through the one number `δ`, which is zero for `c = 1`. `γ(3, 3)` is given in closed form and has
the factor `h⁴` (`two_three_three`).

## 2b. Three nucleons with all three pairs bonded (`NucleonAllPairs*.lean`, four files)

With the bond from the first to the third nucleon carried over or under the second, `δ` is computed for every block, so the trace is exact over
every commutative ring (`tr_all_pairs`, `tr_all_pairs_under`). For the production words in convention D and `V³` on every pair, bound minus free is in closed
form for the four choices of second and third nucleon (`excess_pp`, `excess_pn`, `excess_np`, `excess_nn`). The first nucleon enters by its
trace only. The closed forms under the second nucleon are `excessUnder_pp` and its three companions.

For `1 < q` and `q² ≤ 2` the bound trace is above the free one in all four cases and
for both passages (`all_pairs_gt_free`, `all_pairs_under_gt_free`). This range contains the
paper's `q₀`. So the ruled logarithmic law does not bind ³H or ³He with all three pairs joined this way, now proved in Lean. The
closed forms have the factors, degrees and crossing points of the 2026-11-22 audit (`q ≈ 1.49` to `1.54` over; under, the audit
finds `1.61` to `1.65`), which was computed by another route.

Not proved: four nucleons, and the range above `q² = 2`, where the sign changes.

## 3. The photon energy is not a function of the transferred twist (`QOU/Observations/BohrTwistTransfer.lean`)

Give the photon its own strands and read atom and photon together by a central element. Then the reading is conserved without any
premise, and the photon with its linking carries the exponent `m² − n²` (`twist_transfer`, `twist_exponent`). But the transitions `4 → 1`
and `8 → 7` both transfer 15 and have different Rydberg energies. Over a domain of characteristic zero, no function of
`m² − n²` obeys Rydberg's formula (`no_energy_from_twist`).

So conservation of the twist cannot replace the premise that energy is conserved. The photon needs one more label, for example
the final level. The two premises of the frequency rule stay assumed.
