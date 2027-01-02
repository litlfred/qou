# The q-ILP with exchanges between nucleons: a proposal (2027-01-02)

Bean qou-6ldx. Follows [neutral bonds from the fewest crossings](2027-01-02-neutral-bonds-from-least-action.md) and
[the q-ILP with a fixed number of strands](2026-12-27-q-ilp-with-a-fixed-number-of-strands.md). No measured value is used.
**Nothing in the paper changes.** `def:fixed-strand-q-ilp` is a core definition, so the new wording waits for the owner.

Status words: **Lean** = proved in `QOU/Nuclear/ExchangeQILP.lean`; **exact** = exact rational arithmetic at the values of q
named, so not a proof for every q; **by hand** = a short argument here.

## Answer

1. **One clause is enough.** Today the strands of each particle must close on themselves, so no strand can change its
   nucleon. Allow some crossings between strands of different particles to be removed before this is checked.
2. **The cheapest states stay exactly those of today** (Lean). So no result in the paper that uses the definition changes,
   and two nucleons still do not bind in this problem.
3. **Near q = 1, positivity lets through one kind of exchange between two nucleons: two swaps** (Lean for the count at q = 1).
   Every bond is then neutral. This uses neither least action nor a count of moved strands.
4. **With inverse crossings, fewest crossings is not least action.** One inverse crossing between two nucleons lowers the
   action from 8 to 5 while it raises the crossings from 12 to 13. So the order of the cost, crossings before action,
   is a real choice as soon as exchanges are allowed.

## 1. The clause

| | Third constraint |
|---|---|
| Today | When the pairs are removed, the strands of each particle still close to a confined link, as the definition of a confined particle asks. |
| Proposed | When the pairs are removed, and then, if needed, some crossings between strands of different particles, the strands of each particle close to a confined link, as the definition of a confined particle asks. The word that is left must satisfy the other constraints too. |

To remove a crossing is to delete its letter from the word. Which particle a strand belongs to is fixed at the start of the
word and carried along it. A strand of a pair belongs to no particle, so its crossings cannot be removed in this way.

- *It excludes the empty braid*, which is what the constraint was put in for: each nucleon still needs its six crossings.
- *With one particle it is the constraint of today* (Lean, `removes_one_particle`), whatever pairs stand beside it.
- *It is not the weakest possible change.* Dropping the constraint for a group of nucleons would be shorter, but then the
  empty braid wins again.

## 2. What it does to the results that use the definition

Lean, `least_iff`: for every action, a state is cheapest in the proposed problem exactly when it is allowed today and cheapest
there. Each new state has more crossings than the word that is left after the removal, and that word is allowed today with the
same active pairs. The theorem holds for any set of kept constraints.

| Where it is used | Effect |
|---|---|
| `prop:active-pair-crossings`, `prop:active-pair-emission-test`, `prop:active-pair-order`, `rem:` on their order, `prop:pair-activation` | none: one nucleon |
| `def:gluon`, `def:beta-decay-skein`, its separation page, the electron-linking page | none: they use the count of strands and the inactive pairs |
| Remark on super-time (crossings first, action second) | the statement stays; section 4 gives a case its price does not cover |
| `prop:neutral-bonds-least-action` | its third caveat, that the problem excludes all exchanges, would have to be rewritten |
| Lean `FixedStrandQILP`, `WickStepPressure` | none: the constraints are not encoded there |
| Audit of 27 December: two nucleons cost 12 apart | unchanged. New states that pass positivity start at 14 crossings |

No accuracy row uses the definition.

## 3. Which exchanges pass positivity

The rows are those of the audit of 27 December: isospin (6), (5,1), (4,2), (3,3), and colour (2,2,2), the block in which six
quarks are colourless.

**At q = 1** each crossing is a swap and the cores are the identity, so only the exchange counts. The character of a
permutation on the block (n − k, k) is the number of k-sets it keeps minus the number of (k − 1)-sets it keeps (Young's
rule). The colour row is the row (3,3) times the sign.

- **Two nucleons** (Lean, `two_nucleons`): of the 720 exchanges only "none" and the ones made of exactly two swaps pass. One swap
  fails on colour. Three swaps fail on isospin. Every loop of three or more fails.
- So every bond between two nucleons is neutral (Lean, `two_nucleons_neutral`).
- **Any number of strands** (Lean, `some_strand_stays`): the row (n − 1, 1) asks that at least one strand does not move. So an
  exchange in which all strands move is never allowed at q = 1.

The rows that fail at q = 1 are negative integers there. So each word whose exchange fails at q = 1 also fails for q close
enough to 1. How close depends on the word.

**At q = 1.01 and 1.11**, two Borromean cores (σ₀σ₁⁻¹)³ side by side, with one or two crossings of strands of
different nucleons inserted in every possible way (exact; the degree is read off at q = 10⁹):

| Inserted | Exchange | Passes | Action, as a degree | Trace at q = 1.11 |
|---|---|---|---|---|
| 0 | none | yes | 8 | 0.997 |
| 1, positive | one swap | **no** | 9 | 0.611 |
| 1, inverse | one swap | **no** | 5 | 0.403 |
| 2 | none (linked, or cancelling) | yes | 8 or 10 | 0.913 to 1.125 |
| 2, both positive | two swaps | yes | 10 | 0.374 |
| 2, one of each | two swaps | yes | 4 | 0.247 |
| 2, both inverse | two swaps | yes | 6 | 0.162 |
| 2 | loop of three | **no** | 4 to 10 | 0.159 to 0.379 |

So the first exchange that passes has 14 crossings, the same as a linked loop, and it has the smaller trace. The rows for the
degree come from the words with both crossings at the facing places 3 and 4.

**With more crossings the rule at q = 1 loosens at a fixed q.** In a random sample at q = 1.11 a few words with 15 crossings
and one swap pass, and a few with 16 crossings and two swaps fail. No loop of three or more passed in the sample of 8,000
words. So at the paper's value of q "only two swaps" is checked for cores of this form with up to two
inserted crossings, not proved in general.

**Three and more nucleons** (exact, q = 1). Positivity no longer leaves only swaps. On three nucleons a single loop of three
still fails, but two loops of three, or a loop of three with a swap elsewhere, pass. One swap passes too. So positivity alone
makes bonds neutral for two nucleons only.

## 4. Is fewest crossings still least action?

- **For positive crossings yes**, by `prop:least-action-principle`. In the table a single positive crossing between the cores
  adds exactly one to the action, in spite of the inverse crossings inside the cores.
- **For an inverse crossing no.** If a crossing joins a strand that is not yet joined, a Markov trace is multiplied by
  z = q³/(q² + 1). An inverse crossing gives z − (q − q⁻¹) = 1/(q(q² + 1)) (Lean, `inverse_join`), so the degree *falls* by three.
  In the table 8 becomes 5. The cores themselves are not the reason: this happens with two bare strands too.
- **The trace itself also falls**, for either sign, because each join closes two loops into one. At q = 1 the trace is
  one half for each join. Without exchanges this could not happen.
- **The price of a crossing does not repair it.** `prop:priced-least-action` singles out the price q for two further crossings
  *of the same two strands*. At that price two positive swaps have priced action q² · 0.374 = 0.46, below 0.997 for two
  separate nucleons. Near q = 1 a price of 2 for each crossing would be needed to keep crossings first.

So if exchanges are allowed there are two different problems:

| Order of the cost | Two nucleons |
|---|---|
| Crossings first (today) | apart, 12 crossings |
| Action first, with positivity | near q = 1 and for words of bounded length, two swaps: trace 1/4 against 1. This binds, by neutral bonds only |

The second row is by hand: at q = 1 the trace of a word is 2^(loops) / 2^6, and the only exchanges that pass have 6 loops or 4.
It is not proposed here. It does not tell a proton and a neutron from two neutrons, which the audit of 27 December already
found for linked loops, and a trace that falls is not by itself an energy.

## 5. Fit with what pays for a bond

The thread on [what pays for a nuclear bond](2027-01-02-what-pays-for-a-bond.md) (on its own branch) counts a gain in three
ways. Two of its conclusions change for two nucleons once positivity is asked for.

- **A gain for each strand that changes its nucleon** is best when every strand moves. At q = 1 positivity forbids that
  (`some_strand_stays`). For two nucleons the best allowed exchange is then two swaps between them, so at most two bonds of
  strands, not three.
- **A gain for each crossing**, which is what the logarithm of the trace gives, favours the longest loops. For two nucleons
  positivity removes all loops of three or more, so this gain gives neutral bonds as well. For three nucleons it does not:
  loops of four pass.
- **The bond operator with a cost for each bond** binds pairs of strands and is not an exchange, so positivity of the
  exchange says nothing about it.

The clause of section 1 is needed for the first two: without it no state of the problem carries such a gain.

## What is not claimed

- That nuclei bind. With crossings first they do not.
- Anything about the even split of a strand over more than three neighbours.
- Positivity for every q, or for words with more than two inserted crossings, except near q = 1 as stated.
- That the colour row (2,2,2) must be asked for. It is the row of the audit of 27 December. Without it one swap passes as well,
  and bonds are still neutral.

## Literature

- In the paper: the audits above, `prop:bond-factor-tree-vs-cycle` (the factor of a crossing that joins a fresh strand),
  `prop:alternating-word-degree` (words with inverse letters), `thm:photon-vertex-least-action` (action −2).
- Outside: the characters of two-row blocks as differences of counts of fixed sets are Young's rule, standard. Exchange of
  quarks between two colourless clusters is classical in the quark model; Mickevičius and
  Kamuntavičius, arXiv:nucl-th/0302079, treat colour-singlet clusters of six quarks (found by a short search; only the
  listing was read). No source was found for positivity
  of characters as a condition on exchanges. The search was short, so this is not a claim of novelty.

Scripts: `computations/probes/q_ilp_exchange/`.
