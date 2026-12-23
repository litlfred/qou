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

Not proved: the sign of `δ` for the production words. Until it is, the sign of a set with two `V³` bonds into one nucleon,
such as all three pairs of ³H, is known only from the exact computation of the 2026-11-22 audit.

## 3. The photon energy is not a function of the transferred twist (`QOU/Observations/BohrTwistTransfer.lean`)

Give the photon its own strands and read atom and photon together by a central element. Then the reading is conserved without any
premise, and the photon with its linking carries the exponent `m² − n²` (`twist_transfer`, `twist_exponent`). But the transitions `4 → 1`
and `8 → 7` both transfer 15 and have different Rydberg energies. Over a domain of characteristic zero, no function of
`m² − n²` obeys Rydberg's formula (`no_energy_from_twist`).

So conservation of the twist cannot replace the premise that energy is conserved. The photon needs one more label, for example
the final level. The two premises of the frequency rule stay assumed.
