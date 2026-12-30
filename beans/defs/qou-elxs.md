---
# qou-elxs
$schema: bean/1.0.0
title: "Torus knots of prime power and the classification of positive torus knots"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T01:17:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21467

Pages: torus-knot-prime-powers, torus-knot-genus-four-unique, torus-embeddable-complete.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 49b50aa7b258); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 3b518afec447: the three pages with their proofs against `torus_prime_powers_every_item`, `torus_genus_four_every_item` and
`torus_knots_genus_le_four`. All three compile here and use only `propext`, `Classical.choice`, `Quot.sound`.

Agree: `LinkClass.genus` is the least genus of a connected Seifert surface of a link of the type, and the genus formula for torus links is an
equality, so "genus" on the pages is the Seifert genus and not only a bound. The symmetry, the classification of pairs, the list and the number
of torus knots of genus at most `N`, and the numbers 3, 8, 16, 32 and 9, 10 are right. "Embeds" is defined on the page by the genus bound, the
same criterion as in `prop:torus-knot-generators`.

Clause 1. `rem:torus-knot-prime-powers`, item 3, states the four-term formula for the Jones polynomial of `T(s,t)`. It is right, but
`torus_prime_powers_every_item` does not contain it. It is only in the lemmas `sub_one_mul_jones` and `jones_of_torusType`. Please add an item: for coprime
`1 < s < t` and every braid with closure `T(s,t)`, the formula for `jonesPoly 2`.

Clause 2. The pages now say less than the corpus proves. `crossingNumber_torus` (`GenBraid/CrossingNumber.lean`) gives the crossing number over
all regular projections: `crossingNumber (torusType p q) = q (p - 1)` for `1 <= p <= q` follows from it in one line (checked here). So item 4,
the column of the table and the number `c` of the genus-four page can say "crossing number", with that statement in the theorems.

Remark, no clause, older text. The last table heads `T(2,9)` with "Isolated prime", but `9 = 3^2` is not prime and `T(2,3)`, `T(2,9)` are the
tower `T(2,3^k)`. The same table puts `T(3,4)`, of genus 3, under matter, while the page calls it a force carrier, and the last sentence says
that genus 4 separates matter from force. That is interpretation, so a change needs the owner's card.

- 2026-12-29 02:31Z: at cf496fde45 the theorem `torus_prime_powers_every_item` also states the four-term Jones formula, and uses the crossing number over all regular projections. Ready for the second reading.

Read again at cf496fde45ef; the two theorems that changed compile here on `propext`, `Classical.choice`, `Quot.sound`. Clause 1 is settled: item 3 of
`torus_prime_powers_every_item` has the four-term formula, for every braid with closure `T(s,t)`. Clause 2 is settled in the theorems and the statements:
`crossingNumber (torusType p q) = q (p - 1)`, and 9 and 10 for genus four. The new table headers are right.

Clause 3, a leftover of clause 2. The statement of `prop:torus-knot-genus-four-unique` now says that `c` is the crossing number, but its proof still ends
with the least number "among all closed braids with its closure". Please let the last two sentences speak of all regular projections; the
linked `prop:box-braid-irreducibility`, part 2, says exactly that.

Settled at 49b50aa7b258. The proof of `prop:torus-knot-genus-four-unique` now ends with the least number among all regular projections, which is what
part 2 of the linked `prop:box-braid-irreducibility` says.
