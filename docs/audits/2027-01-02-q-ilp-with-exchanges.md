# The q-ILP with exchanges between nucleons (2027-01-02)

Bean qou-6ldx. Follows [neutral bonds from the fewest crossings](2027-01-02-neutral-bonds-from-least-action.md) and
[the q-ILP with a fixed number of strands](2026-12-27-q-ilp-with-a-fixed-number-of-strands.md). No measured value is used.
The owner accepted the new wording of `def:fixed-strand-q-ilp` (card tap 15:48:20Z, "Yes, change it and open"). Below, "today" means
the definition before this change, and "proposed" the definition now. No number changes.

Status words: **Lean** = proved in `QOU/Nuclear/ExchangeQILP.lean`; **exact** = exact rational arithmetic at the values of q
named, so not a proof for every q; **by hand** = a short argument here.

Owner, 2027-01-02 15:29Z: "they qILP has to... otherwise how can two nucleons join? unless bound, it would pass throigh
trivially though. if not, there is a problem. use GS confiement levels"; 15:30Z: "An unbound exchange passes through
trivially--> need to prove".

## Answer

1. **The q-ILP can allow exchanges, with a condition on the separate pieces of the closed braid** (section 1). It is
   modelled on the factoring part of the Gröbner–Shirshov (GS) test that `def:confined-particle` already uses.
2. **An unbound state passes through trivially** (section 1a). If no piece holds strands of both nucleons, no strand has
   changed its nucleon (Lean). If the word itself factors, the braid is what each nucleon's strands do alone.
3. **There was a problem, and the condition removes it.** Without it a state can come apart into two pieces that are not
   nucleons (Lean, an explicit word with 20 crossings).
4. **Bound pairs exist.** Two cores with two exchange crossings that swap two pairs of strands do not split as a closed link, and
   pass positivity up to q between 1.18 and 1.38, depending on the signs of the crossings (exact, section 3).
5. **The cheapest states stay exactly those of today** (Lean). So two nucleons can join, and side by side still costs less.
   No number in the paper changes.
6. **With inverse crossings, fewest crossings is not least action** (section 4).

"Action" in this note is the rank-two Markov trace, as in `prop:least-action-principle`, or its degree in q where that is said.
It is not the full-trace action that the q-ILP compares third.

## 1. The clause

*What GS means in the paper.* `def:confined-particle` takes the Markov class of a closed braid, represented by its
Gröbner–Shirshov normal form GS(P) in the Hecke algebra. A particle is confined at q when (a) the closed braid is Brunnian and
GS(P) "does not factor into commuting words on disjoint sub-registers", and (b) every block character of GS(P) is not
negative. The confinement level there is 0 for a quark, 1 for a nucleon, 2 for an atom. Its four-level table also puts nuclei at
level 2. `def:confinement-level` is a different thing with the same name: it grades blocks by energy and does not
say whether two particles are joined. This note uses the first.

*No pair found here passes (a) as written.* Brunnian asks that every proper sublink is unlinked. Two linked nucleons that each
still close to Borromean rings contain those rings. For each of the 256 exchange words of section 3, deleting one strand that
does not move leaves a link that does not split. So for a pair only the factoring part of (a) is used.

| | Third constraint |
|---|---|
| Today | When the pairs are removed, the strands of each particle still close to a confined link, as the definition of a confined particle asks. |
| Proposed | When the pairs are removed, the closed braid falls into separate pieces that cannot be split further. Each piece holds all the strands of one or more particles. A piece with one particle closes to its confined link, as the definition of a confined particle asks. A piece with several particles is called *bound*. In a bound piece strands may be exchanged: it is enough that, after some crossings (possibly none) between strands of different particles are removed from the full word, what is left, with the same active pairs, satisfies all the constraints with every particle closing on its own. |

For two nucleons: either each closes as today, or the closed braid does not split and removing some crossings between them
leaves two nucleons.

To remove a crossing is to delete its letter from the word. Which particle a strand belongs to is fixed at the start of the
word and carried along it. A strand of a pair belongs to no particle, so its crossings cannot be removed in this way. The
state itself satisfies the other constraints as well, as today.

- *It excludes the empty braid*, which is what the constraint was put in for: each nucleon still needs its six crossings.
- *With one particle it is the constraint of today* (Lean, `removes_one_particle`), whatever pairs stand beside it.
- *Removal is still needed.* Without it six strands joined by fewer than twelve crossings could count as a pair of nucleons.
- *"Does not factor into words on each nucleon's own strands" is not enough.* The block S of section 1a, used three times, gives
  (σ₀·Sσ₁⁻¹S⁻¹)³·core·σ₂² with 38 crossings. It has an exchange of two swaps and passes the rows at q = 1.01 and 1.11, and it
  splits into pieces of two and four strands (found in the review). The condition on whole particles excludes it.

## 1a. An unbound exchange passes through trivially

*Unbound* means, for a closed braid: no piece holds strands of two particles. For a word it means: the braid w equals a·b, where a uses only the places of the first nucleon and b only those of the second.
Nothing is asked of a and b. *Trivially* can mean four things.

| Meaning | True? | How |
|---|---|---|
| No strand ends in the other nucleon | **yes** | Lean, `unbound_exchanges_nothing` for a word, `separate_pieces_exchange_nothing` for a closed braid |
| As a braid, w is what the strands of each nucleon do alone, side by side | **yes**, if w = a·b in the braid group | by hand below |
| The characters and the trace are those of the two pieces | **yes**, also if w = a·b only in the Hecke algebra | they are functions of that element, and the trace of a product on separate strands is the product |
| The two pieces are the two nucleons | **not by itself**; yes with the clause of section 1 | "not by itself": Lean, `stray_unbound`; "yes" is what the clause asks |

- *The first line.* At q = 1 a crossing becomes a swap. So the element of the Hecke algebra, for q a variable, determines the
  permutation. The permutation of a·b keeps each nucleon's places.
- *The second line.* Delete the strands of the second nucleon. This respects the braid relations, and it sends a·b to a.
  So a is the braid of the first nucleon's own strands in w, and the same for b.
- *The fourth line fails without the clause.* Put the block of four crossings σ₂σ₁σ₃σ₂ before the second crossing of the first
  core, and its inverse after it. All eight are crossings of strands of different nucleons. They carry σ₁⁻¹ to σ₃⁻¹, so that
  crossing now acts on the second nucleon. The result factors, so it is unbound. But each piece has two strands that change
  places, so neither is a nucleon. The joint rows do not notice: all are positive at q = 1.01, 1.11 and 1.20. That 20 is the
  least number of crossings for this is not claimed.
- *With the clause* each piece with one particle must close as today. So an unbound state is two separate nucleons. This is
  asked for, not derived: the 20-crossing word shows that it does not follow.
- *A test.* Of the words with two crossings inserted at the facing places, 18 have a normal form without the crossing that
  joins the two halves. All 18 are equal to the two cores,
  each started at some point of its cycle (exact, q = 1.11).

*Two limits.* (i) A word can have a joining crossing in its normal form and still close to two separate nucleons: g·(cores)·g⁻¹
does. This is why "bound" is asked of the closed braid and not of one word. For a closed braid the result is: if it is
unbound and each nucleon closes as today, the closed link is two separate Borromean rings, because the rings of one nucleon do
not split and so lie in one piece; that piece has only three strands, so it holds nothing else (by hand). (ii) Whether a factorisation in the Hecke algebra always comes from one in the
braid group is not known here. Then the third line holds and the second is open.

## 2. What it does to the results that use the definition

Lean, `least_iff`: for every action, a state is cheapest in the proposed problem exactly when it is allowed today and cheapest
there. Each new state has more crossings than the word that is left after the removal, and that word is allowed today with the
same active pairs. The theorem holds for any set of kept constraints.

| Where it is used | Effect |
|---|---|
| `prop:active-pair-crossings`, `prop:active-pair-emission-test`, `prop:active-pair-order`, `rem:` on their order, `prop:pair-activation` | none: one nucleon |
| `def:gluon`, `def:beta-decay-skein`, its separation page, the electron-linking page | none: they use the count of strands and the inactive pairs |
| Remark on super-time (crossings first, action second) | "a further meeting never lowers the action" at the price q now says "a further meeting of the same two strands", as the proposition it cites does (section 4) |
| `prop:neutral-bonds-least-action` | its caveat that the problem excludes all exchanges is rewritten |
| The intro on active pairs, the note on the neutrino knot; Lean `FixedStrandQILP`, `WickStepPressure`, `Particles.Words` | none: no constraint is used there |
| Audit of 27 December: two nucleons cost 12 apart | unchanged. Its 16 for a joined state is for zero linking. New states that pass positivity start at 14 crossings, checked at q = 1.01 and 1.11 |
| Audit of 27 December on the order of the cost | "crossings first" is unaffected; its "action first" part was computed on placements of bonds, which the clause does not touch |

No accuracy row uses the definition.

## 3. Which exchanges pass positivity

The rows are those of the audit of 27 December: isospin (6), (5,1), (4,2), (3,3), and colour (2,2,2), the block in which six
quarks are colourless.

**At q = 1** each crossing is a swap and the cores are the identity, so only the exchange counts. The character of a
permutation on the block (n − k, k) is the number of k-sets it keeps minus the number of (k − 1)-sets it keeps (Young's
rule). The colour row is the row (3,3) times the sign.

- **Two nucleons** (Lean, `two_nucleons`): of the 720 exchanges only "none" and the ones made of exactly two swaps pass. One swap
  fails on colour. Three swaps fail on isospin. Every loop of three or more fails.
- Between two nucleons as many strands come back as leave, for every exchange (Lean, `two_homes_balanced`). So the rows are
  not needed for neutrality there.
- **Any number of strands** (Lean, `some_strand_stays`): the row (n − 1, 1) asks that at least one strand does not move. So an
  exchange in which all strands move is never allowed at q = 1, for any number of nucleons.

The rows that fail at q = 1 are negative integers there. So each word whose exchange fails at q = 1 also fails for q close
enough to 1. How close depends on the word.

**At q = 1.01 and 1.11**, two Borromean cores (σ₀σ₁⁻¹)³ side by side, with one or two crossings of strands of
different nucleons inserted in every possible way (exact; the degree is read off at q = 10⁹):

| Inserted | Exchange | Passes | Degree of the rank-two Markov trace | Its value at q = 1.11 |
|---|---|---|---|---|
| 0 | none | yes | 8 | 0.997 |
| 1, positive | one swap | **no** | 9 | 0.611 |
| 1, inverse | one swap | **no** | 5 | 0.403 |
| 2 | none (linked, or cancelling) | yes | 8 or 10 | 0.913 to 1.125 |
| 2, both positive | two swaps | yes | 10 | 0.374 |
| 2, one of each | two swaps | yes | 4 | 0.247 |
| 2, both inverse | two swaps | yes | 6 | 0.162 |
| 2 | loop of three | **no** | 4 to 10 | 0.159 to 0.379 |

At these two values of q the first exchange that passes has 14 crossings, the same as a linked loop, and it has the smaller trace. The rows for the
degree come from the words with both crossings at the facing places 3 and 4. The start at 14 depends on q: at q = 1.3 one
positive swap, with 13 crossings, passes too (exact, found in the review).

**With more crossings the rule at q = 1 loosens at a fixed q.** In a random sample at
q = 1.11, with all inserted crossings at places 3 and 4, a few words with 15 crossings
and one swap pass, and a few with 16 crossings and two swaps fail. No loop of three or more passed in the sample of
8,000 words. So at the paper's value of q "only two swaps" is checked for cores of this form with up to two
inserted crossings, not proved in general.

**Are these pairs bound?** A closed braid that splits has det(1 − B) = 0, with B its reduced Burau matrix. At q = 1.11 this
determinant is not 0 for two swaps with crossings of the same sign, so none of the 128 words splits. For one crossing of each
sign it is 0. There, delete in turn each of the two strands that do not move. Both links that remain have a nonzero
determinant, and both contain the two loops that moved. So none of these 128 words splits either (exact). All
256 are bound as closed braids. For mixed signs the version in the Hecke algebra is not shown.

| Two swaps, signs of the two crossings | Words | All rows pass up to about | Still some at |
|---|---|---|---|
| both positive | 64 | q = 1.38 | 1.40 |
| one of each | 128 | q = 1.28 | 1.30 |
| both inverse | 64 | q = 1.18 | 1.20 |

The grid has step 0.02. The paper's value q ≈ 1.11 is inside all three ranges. At higher q other exchanges pass. One swap passes
between about 1.24 and 1.36. Of the 2016 words with a loop of three, which do not split either, 224 pass at 1.36 and 1.40
and 112 from 1.44 to 1.50, and none at 1.51. Pairs that are only linked pass up to about 1.46. In this set no joined pair was
found above about 1.50; single nucleons last up to 1.515. So some exchange pairs last slightly
longer than the bonded pairs of the audit of 28 November, which end at 1.4937.

**Proton–neutron and neutron–neutron.** The rows do not tell them apart. The trace separates isospin 0, which only a proton and
a neutron can have, from isospin 1, which all pairs can have. Put both nucleons in the
colour singlet and isospin ½, and take total isospin 0 or 1. At q = 1:

| State | Isospin 0 | Isospin 1 |
|---|---|---|
| Side by side | 4 | 4 |
| Two swaps | 2/9 | 14/27 |

(Exact arithmetic near q = 1, rounded values recognised as fractions.) So the exchange lowers the trace for both, and more for
isospin 0. At q = 1.11 the order is the same for each of the three exchange classes, though single words overlap. Spin is
not included, so these are not values for actual states of two nucleons.

**Three and more nucleons** (exact, q = 1). Positivity no longer leaves only swaps. On three nucleons a single loop of three
still fails, but two loops of three, or a loop of three with a swap elsewhere, pass. One swap passes too. Neutrality is a
real condition only from three nucleons on, and there positivity does not give it: two loops of three pass.

## 4. Is fewest crossings still least action?

- **For positive words yes**, by `prop:least-action-principle`. The cores have inverse letters, so it does not apply to them.
  In the table one positive crossing between the cores still adds exactly one to the action.
- **For an inverse crossing no.** If a crossing joins a strand that is not yet joined, a Markov trace is multiplied by
  z = q³/(q² + 1). An inverse crossing gives z − (q − q⁻¹) = 1/(q(q² + 1)) (Lean, `inverse_join`), so the degree *falls* by three.
  In the table 8 becomes 5, though that word itself fails positivity. With one crossing of each sign 8 becomes 4, and that
  word passes. The cores themselves are not the reason: this happens with two bare strands too.
- **For q near 1 the value of the trace also falls**, for either sign, because each join closes two loops into one. At q = 1
  each join halves it, and a word without an exchange has trace exactly 1, so there only exchanges lower it.
- **The price of a crossing does not repair it.** `prop:priced-least-action` singles out the price q for two further crossings
  *of the same two strands*. At that price two positive swaps have priced action q² · 0.374 = 0.46, below 0.997 for two
  separate nucleons. At q = 1 a price above 2 for each crossing is needed to keep
  crossings first, and for inverse crossings at q = 1.11 about 2.5.

So if exchanges are allowed there are two different problems:

| Order of the cost | Two nucleons |
|---|---|
| Crossings first (today) | apart, 12 crossings |
| Value of the Markov trace first, with positivity | near q = 1 and for words of bounded length, two swaps: trace 1/4 against 1. This binds |

The second row is by hand: at q = 1 the trace of a word is 2^(loops) / 2^6, and the only exchanges that pass have 6 loops or 4.
It is not proposed here.

**Is this a gain that pays for a bond?** Only under a premise the paper does not have.

- *The value of the trace falls*, from 1 to 1/4 at q = 1 and from 0.997 to between 0.162 and 0.374 at q = 1.11. Almost all of
  this is the joining of loops: each join costs one factor of about one half. It is the gain per crossing of section 5.
- *The degree is not evidence.* The fall from 8 to 4 describes large q, and these pairs do not pass positivity above about
  q = 1.3.
- *It does not grow with the strands exchanged.* Near q = 1 positivity allows two swaps and neither one nor three.
- *What stops it from falling further is positivity, not the action.* Without the rows each further inverse join lowers the
  trace again. With them, near q = 1, only 1 and 1/4 occur. At q = 1.11 the lowest value found in the samples is 0.13.
- *Isospin 0 and isospin 1 both gain*, isospin 0 more.
- To count it as binding, the trace would have to be compared before the crossings. That is a change of the order of the cost.

## 5. Fit with what pays for a bond

The thread on what pays for a nuclear bond (branch `claude/what-pays-for-a-bond-2027-01-02`, audit
`2027-01-02-what-pays-for-a-bond.md`) counts a gain on each bond, on each crossing, or on each strand that changes its nucleon.
It also studies the bond operator `e` with a cost for each bond. The rows at q = 1 change the first three conclusions.

- **Each strand that changes its nucleon.** The best exchange there has every strand swap. Positivity forbids that for any number
  of nucleons (`some_strand_stays`). For two nucleons the best allowed exchange is two swaps between them, not three.
- **Each crossing**, which is what the logarithm of the trace gives. This favours the longest loops. For two nucleons positivity
  removes them, so the best exchange is two swaps. For three nucleons it does not: one loop of four with two swaps passes, and
  it has the most crossings of all that pass.
- **Each bond.** On three nucleons its winner was a single loop of three strands. That loop fails positivity. Which exchange wins
  instead is not worked out.
- **The operator `e`** binds pairs of strands and is not an exchange, so the rows say nothing about it.

The clause of section 1 is needed for the gain on strands: without it no state has a strand that changes its nucleon.

## What is not claimed

- That a bound pair is the cheapest state. With crossings first it is not: "bound" here means joined and confined.
- Anything about the even split of a strand over more than three neighbours.
- Positivity for every q, for words with more than two inserted crossings, or for cores of another form, except near q = 1 as
  stated.
- That the colour row (2,2,2) must be asked for. It is the row of the audit of 27 December. Without it one swap, and a loop
  of three with a swap, pass as well.

## Literature

- In the paper: the audits above, `prop:bond-factor-tree-vs-cycle` (the factor of a crossing that joins a fresh strand),
  `prop:alternating-word-degree` (words with inverse letters), `thm:photon-vertex-least-action` (action −2).
- Outside: the characters of two-row blocks as differences of counts of fixed sets are Young's rule, standard. Exchange of
  quarks between two colourless clusters is classical in the quark model; Mickevičius and
  Kamuntavičius, arXiv:nucl-th/0302079, treat colour-singlet clusters of six quarks (found by a short search; only the
  listing was read). No source was found for positivity
  of characters as a condition on exchanges. The search was short, so this is not a claim of novelty.

Scripts: `computations/probes/q_ilp_exchange/`.
