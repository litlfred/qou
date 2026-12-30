---
# qou-elwu
$schema: bean/1.0.0
title: "Conway's rule as a circuit of Toffoli gates; one Lean theorem for the q-Game of Life"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T19:45:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21385

Pages: information-theory/q-game-of-life.

## Done when
- [ ] The page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 38c21dbe74f4); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at de86804c94ca: `information-theory/q-game-of-life` with its proof against
`QOU.Information.GameOfLife.q_game_of_life_every_item`. The theorem compiles here and uses only `propext`, `Classical.choice`,
`Quot.sound`.

Checked and right: the Toffoli gate at `q = 1`, reversible universality, the pair step, the counter with `2m` gates for each neighbour,
the rule from three digits for at most nine neighbours, the circuit for every finite neighbourhood, and the two amplitudes.

Six clauses. The Lean for 1 to 3 is in `/mnt/project-files/second-readings/game-of-life-gates.lean`; it compiles, standard axioms only.

1. Invertibility, item 4. Lean assumes `g^2 = (q - 1/q) g + 1` for every gate factor. That holds for `sigma_i`, but not for the typed
   factors `sigma_i - (q - 1/q)/2` and `sigma_i - (q - 1/q)` of the other seven strand orderings, which the proof page uses.
   `typed_crossing_isUnit` proves that every typed factor is a unit, over any commutative ring where `q`, `q^2 + 1` and `2` are units.
2. Not unitary, item 4 and the scope paragraph. The theorem does not state it, and the reason on the page is incomplete: factors that
   are not unitary can have a unitary product. The claim is true. `toffoli_not_unitary` proves it for all eight orderings, from the
   two one-dimensional representations of the Hecke algebra.
3. No braids, item 3. Lean has the cell and its neighbours only, while the schedule also uses ancillas; and "three or more neighbours"
   is not needed, because a live cell without live neighbours dies. `rule_not_braided_of_wires` covers any number of neighbours and
   any further strands that are returned unchanged. The page should say "returned unchanged".
4. Counter, item 3. The page should name the wires that Lean assumes: `m` fresh carry wires that hold `0` for each neighbour, and one
   wire that holds `1`. The carry wires are not returned to `0`.
5. Bandwidth, item 5. The bound needs the gates to be applied one after another and every site to be the target of at least one gate.
   Only the proof says this. It is a premise, so it belongs in the item.
6. Last paragraph. "The amplitude sign and the LP cone condition select opposite regimes" disagrees with item 4 of
   `prop:toffoli-lp-stability`: for the all-proton ordering the cone condition holds for every `q >= q_c` with `q_c < 9/10`, so on
   `q_c <= q < 1` it holds together with `P_{7,6} > 0`.

Small, no signature waits on it: the proof places the gates in `H_3(q) x ... x H_3(q)` (tensor product), but gates on overlapping
triples of sites do not lie in one such product.

Settled at 38c21dbe74f4, no open clause. I read the difference from de86804c94ca in the texts and the Lean files. The theorem, now in
`HeckeTemperleyLieb/QGameOfLifeEveryItem.lean`, states that products of typed crossings are units, that no gate with three typed
crossings is unitary for `q` other than 1, that `H_3(q)` contains both one-dimensional representations, and the braid clause for any
neighbours and further strands returned unchanged. It compiles here on the standard axioms only. On the page the wires of the
counter, the premise of the bandwidth bound and the overlap for `q_c <= q < 1` are stated. I checked the eigenvector formula of the
proof by hand. Clauses 1 to 3 use Lean that I supplied, so for those three proofs I am not an independent author; Lean checks them.

Small, no signature waits on it: the unitarity clause takes `V : Type`. With `V : Type*` it also covers `R` in higher universes.
