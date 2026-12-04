# Strand routing: where a positive many-body binding term can come from (qou-brng)

Date: 2026-12-04. Bean `qou-brng`. Lean: `QOU/Nuclear/StrandRoutingMergeCount.lean`
(Mathlib only, sorry-free, axioms propext / Classical.choice / Quot.sound).
Nothing is wired. No AME value is used in the argument.

## Question

Every bond rule tried so far builds the nucleus from pair bonds, and the Ursell
three-body coefficient of a product of pair bond factors is negative for every bond
triple in (0,1)^3. So the positive super-pairwise term the error map asks for cannot
come from products of pairs. Where can it come from without a fit?

## Result (proved, pure combinatorics)

Close `A` baryon density webs into one web. Every outgoing strand end meets some
incoming strand end, so a closed routing of the `n = 3A` strands is a permutation `σ`.
The classical log law (`ClassicalLogBindingCycleCount`, #9467) prices binding as
`E0 ln 2` per merge, merges = `n − (cycles of σ)`.

1. `merges_eq_card_add_excess`: merges = (number of nontrivial cycles) + Σ (ℓ − 2).
   A two-cycle, one strand of nucleon i exchanged with one strand of nucleon j, is
   exactly production's "conjugate strand pair" bond and gives one merge. The excess
   Σ (ℓ − 2) comes only from cycles of length ℓ ≥ 3, which route through three or more
   strands before closing. Such a cycle is not a product of pair exchanges.
2. `two_mul_merges_le_of_involution`: if all cycles are two-cycles (the strand-pair
   rule), 2·merges ≤ n. With n = 3A that is the 3A/2 budget of
   `StrandPairCapHalfBudget` (#11260).
3. `merges_add_one_le`, `merges_finRotate`: every routing has merges ≤ n − 1, and one
   long cycle attains it. `pair_rule_half_of_ceiling` packages this at n = 3A.

So the strand-pair rule reaches at most half of the classical merge ceiling, and all
of the other half is carried by cycles of length at least three. That is a positive,
genuinely many-body contribution: a three-cycle through strands of nucleons i, j, k
merges 2 with 3 strands, where pair exchanges merge 1 per 2 strands.

## Literature

- The merge count n − c(σ) is the Cayley distance of σ from the identity: the least number of
  transpositions whose product is σ (Cayley 1849; standard, e.g. Diaconis, *Group
  Representations in Probability and Statistics*, IMS 1988, ch. 6). The bound n − c ≤ n − 1,
  attained by an n-cycle, and the involution count are textbook facts. The Lean file proves them
  from Mathlib's `cycleType` API; nothing new is claimed for them.
- The 3-port ket web and the 6-port density web are Cautis–Kamnitzer–Morrison, Math. Ann. 360
  (2014) 351–390, as already used in `CKMWebPortCapAndModeSum`.
- New here is only the identification: production's strand-pair bond is a two-cycle of the
  strand routing, so the strand-pair budget is the involution bound, and the remainder of the
  log-law ceiling is exactly the long-cycle excess Σ(ℓ − 2).

## How this meets W6 (#11260)

W6 doubles the bulk bond weight (`share_eq_two_mul_cap3Strand_of_W6`), from 3A/2 to
3A. Item 3 gives a corpus object of that size: the classical merge ceiling 3A − 1,
which is also the density-web handshake 3A up to one. Item 1 says what the doubling
is made of: long-cycle routings, not more pair bonds. This is a reason W6's budget
is not arbitrary. It is **not** a derivation of W6's per-nucleon shape min(1, 6/d), and it
does not instantiate `BondUsesOneFundamentalPort`.

## What it does not settle (scope a)

- Which routings the nucleus uses at q0. Measured q0 bond words stay within the pair
  bound: A = 2 max 2 merges (pair bound 3), A = 3 max 4 at length 5 (bound 4), A = 4
  max 4 at length ≤ 4 (bound 6) (#9526, #9587, #9618, #9786). So at light A nothing
  measured needs long cycles. That agrees in sign with W6 overbinding the light band,
  but that is a remark, not support.
- The reading-3 ceiling n − ⌈log2(n+1)⌉ (#9590) sits below n − 1 by a log term. Which
  of the two caps the bulk reaches is open.
- The energy per merge at q0 versus production's b_pair per edge is not identified.
  The argument counts merges; it does not price them.

## Parity and the k-body rate (Lean, same file)

Plain statements of the added theorems, with the Mathlib definitions (`sign`, `cycleType`,
`support`) and `merges σ = |supp σ| − #(nontrivial cycles)`:

4. `sign_eq_neg_one_pow_merges`: sign σ = (−1)^merges σ. `even_merges_of_vertex_word`: a
   product of bond vertices V(s), each acting on strands as (a b)(b c) with a ≠ b ≠ c, has an
   even merge count. This is why the censuses only show merges 0, 2, 4, 6, 8.
5. `mul_merges_le_of_cycle_le`: if every cycle of σ has length at most k, then
   k · merges σ ≤ (k − 1) · |supp σ| ≤ (k − 1) · n. With n = 3A: routings made of cycles through
   at most k strands reach at most (k − 1)/k · 3A merges. k = 2 is the strand-pair budget 3A/2;
   k = 3 gives 2A; the W6 budget 3A − 1 needs cycles whose length grows with A.

## Each vertex merges at most two (Lean, `QOU/Nuclear/StrandRoutingVertexBound.lean`)

6. `cycleCount_le_swap_mul_add_one`: for any permutation σ and strands a, b, the number of
   orbits of σ is at most the number of orbits of (a b)·σ plus one.
   `card_le_cycleCount_word_add`: for a list of L vertices (aᵢ bᵢ)(bᵢ cᵢ), the number of
   orbits of their product is at least n − 2L. So a bond word of length L merges at most 2L
   times. `cycleCount_eq` / `merges_add_cycleCount` prove that the orbit count equals
   #(nontrivial cycles) + #(fixed strands), so this is the same merges as item 1, and
   `merges_word_le` states merges(word) ≤ 2L directly.

## Confinement as block structure, and the computation (Lean `QOU/Nuclear/ConfinementBlockDecomposition.lean`)

Owner question (2026-12-04): is the block-matrix structure the Gelfand–Tsetlin (seminormal)
basis, and can confinement be used as subalgebra structure? Plain statements (any ring):

7. `completeOrthogonalIdempotents_blockIdem`: if nucleon a carries a complete orthogonal family
   of idempotents e_a (for H₃: p₃, p₂₁, p₁₁₁) and members of different nucleons commute, then
   the products e₀(c₀)⋯e_{A−1}(c_{A−1}) form a complete orthogonal family.
8. `eq_sum_blocks`, `commute_blockIdem`: an element commuting with every nucleon's family (the
   nucleon prefix x is such an element) equals Σ_c E_c x E_c.
9. `trace_mul_eq_sum_blocks`: for a cyclic functional τ, τ(x K) = Σ_c τ((E_c x E_c)(E_c K E_c)).
   Only the diagonal blocks of the bond word K enter.

Measured in the current code (GT basis): the nucleon prefix has at most 2·3^(A−1) nonzeros
per column (54 at A = 4, 162 at A = 5) in blocks of size up to 2002. This is confinement seen
in coordinates. Building it sparsely takes 1.8 s instead of 13.6 s at A = 4, and 81 s at A = 5.
Only the first nucleon's blocks are coordinate blocks in the GT basis; the others need the
nucleon-adapted basis change. Reading 3 uses every level m, and the nucleon blocks match the GT
levels only at m divisible by 3. So using item 9 for reading 3 needs more than this file.

## A = 3 check: which q0-passing words route through long cycles

Probe `computations/probes/strand_routing_cycle_type/` reads the 116 words that pass reading 3
at q0 (front A, #9587, proton pin) and classifies each strand permutation by cycle type.
Integer data; the merge count of every word agrees with the source witness.

| cycle type | words | merges | b3(q0) > 0 | b3(q0) range (merge units) | classical b3 |
|---|---|---|---|---|---|
| (2,2), pairs only | 105 | 2 | 82 | −2.067 to +0.655 | 0, −2 |
| (3) | 2 | 2 | 2 | +0.218 | 0 |
| (3,2,2) | 2 | 4 | 2 | +0.331 | 0 |
| (3,3) | 4 | 4 | 4 | +0.223 | 0 |
| (4,2) | 3 | 4 | 3 | +0.331 | 0 |

What this says:

- **Every four-merge word that passes at q0 contains a cycle of length 3 or 4.** No pair-only
  routing reaches four merges and passes: all 72 four-merge (2,2,2,2) words of length ≤ 4 fail.
  Length ≤ 4 is fully evaluated; at length 5 only part of the population was evaluated. So at
  A = 3 the top of the measured merge range is reached only through the long-cycle part of item 1.
- **All 11 long-cycle passers have b3(q0) > 0, but positive b3 is not specific to them.**
  82 of the 105 pair-only passers are also positive, and the largest value (+0.655) is pair-only.
  Classical b3 is 0 on every long-cycle passer. The positive part is a q-deformation at A = 3,
  not a classical count, so this check does not show a classical many-body merge term at A = 3.
- Some long cycles stay inside one nucleon (for example (6,7,8)). Cycles that span all three
  nucleons occur in the (3) and (3,3) classes only (6 words).

## A = 2, 3, 4: the merge-cap censuses by cycle type

The same probe classifies the merge-cap censuses (#9618: A = 2 length ≤ 6, A = 3 length ≤ 4,
A = 3 length 5 single-component four-merge, A = 4 length 5) and the A = 4 length ≤ 4 passers (#9786).

| A | pair bound ⌊3A/2⌋ | top merges that pass at q0 | cycle types of those passers | pair-only words at that count |
|---|---|---|---|---|
| 2 | 3 | 2 | (2,2) 358, (3) 4 | pass |
| 3 | 4 | 4 | (3,2,2) 13, (4,2) 9 (length 5) | (2,2,2,2): 72 of 72 fail (length ≤ 4) |
| 4 | 6 | 4 | (3,2,2) 12 (length ≤ 4) | none pass |

Above the pair bound (A = 3: 6 and 8 merges, 522 words; A = 4 length 5: 6 and 8 merges,
92 words) every word routes through long cycles, as item 2 forces, and every one fails reading 3
at q0.

So on the measured populations:
- At A = 3 and 4, the largest merge count that passes at q0 is reached **only** by routings
  with a cycle of length 3 or 4. Pair-only routings with the same count fail.
- Nothing measured passes above the pair bound. The many-body half of item 3 is not reached
  at A ≤ 4 and q0 on these word lengths.

**A = 4, length 6, above the pair bound (run 2026-12-04).** Every classically admissible
eight-merge bond word of length 6 bonding all three junctions was enumerated with
`binding_merge_cap/merge_cap_a4_targeted.py 6 8 c` for c = 1, 2, 3. Only c = 2 has words:
60 commutation classes, all of cycle type (5,4,2), and **all 60 fail reading 3 at q0**
(`merge-cap-A4-L6-m8-c2.jsonl`). So through length 6 at A = 4, nothing passes above ⌊3A/2⌋ = 6.

Scope (a): bounded word lengths, A ≤ 4. Whether longer words or larger A pass above ⌊3A/2⌋
is the question that decides whether the bulk reaches the W6 budget.

## Next derivation step

Find whether any bond word passes reading 3 at q0 above the pair bound ⌊3A/2⌋ at A = 5,
or at A = 4 with length ≥ 7 (length 6 done: none). Such a word is necessarily a long-cycle routing (item 2).
If none exists, the bulk cannot reach the W6 budget through classical merges.
