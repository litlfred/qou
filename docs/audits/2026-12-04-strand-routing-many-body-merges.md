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

## Next derivation step

Compute, for A = 3 and A = 4, which reading-3-passing bond words at q0 have strand
cycles of length ≥ 3 in their closure, and whether their deformation b3 is positive.
Front A (#9587) found b3(q0) > 0 on 93 passing words; splitting those by cycle type
tests item 1 directly.
