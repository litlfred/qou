# The outcome words of an interaction

2026-12-27. For litlfred's remark of 13:55Z that there is "more than one two potential words as the outcome of an interaction". Yes, there are many. This note lists them for the smallest case.
Nothing in the paper is changed, and no measured value is used.

## The question

With the strands fixed, every allowed word is a possible outcome. The q-ILP picks one, the cheapest. What are the others, and how likely is each?

## The case

Three quarks and one strand of a pair: four strands. Every braid with up to 10 crossings was made, 322400 of them at length 10. Kept are those in which

- each strand returns to its place,
- the three quarks are still a nucleon (zero linking in pairs, triple number +1 or -1),
- every block value is nonnegative (the positivity test).

Two words are of the same **kind** when they have the same block values and the same links with the pair.

## How many

| q | 6 crossings | 8 crossings | 10 crossings |
|---|---|---|---|
| 1.01, 1.11, 1.3 | 4 words, 1 kind | 36 words, 5 kinds | 328 words, 20 kinds |
| 1.5 | 4 words, 1 kind | 20 words, 3 kinds | 144 words, 7 kinds |

So at the first three values the test excludes nothing up to 10 crossings. Near the top of the range where the nucleon passes (q about 1.515) it excludes more than half of the words.

## The list at q = 1.11

Ordered by crossings, then by action, as in the q-ILP. a, b, c are σ₀, σ₁, σ₂ and capitals are inverses. The pair's strand is the last one. A link of +1 or -1 is one full loop of that quark round the pair's strand.

| Crossings | What happens to the pair | Words | Action | Chance that the pair is active | Example |
|---|---|---|---|---|---|
| 6 | pair not linked | 4 | 48.889 | 0.0 to 0.0 % | aBaBaB |
| 8 | 1 quark linked, -1 | 8 | 48.844 | 3.1 to 5.7 % | aBaBaBCC |
| 8 | pair not linked | 4 | 48.889 | 0.0 to 0.0 % | aaBaBaBA |
| 8 | 1 quark linked, -1 | 8 | 48.902 | 3.1 to 5.7 % | bAbAbACC |
| 8 | 1 quark linked, +1 | 8 | 52.465 | 2.4 to 4.3 % | bccAbAbA |
| 8 | 1 quark linked, +1 | 8 | 52.537 | 2.4 to 4.3 % | accBaBaB |
| 10 | 2 quarks linked, -1, -1 | 12 | 48.616 | 4.4 to 9.1 % | aBaBaBCBBC |
| 10 | pair not linked | 12 | 48.653 | 0.4 to 0.8 % | aBaBaCbCbC |
| 10 | 2 quarks linked, -1, -1 | 8 | 48.683 | 4.3 to 7.8 % | bAbAbACBBC |
| 10 | 2 quarks linked, -1, -1 | 10 | 48.730 | 4.7 to 8.7 % | bAbACCbACC |
| 10 | 1 quark linked, -1 | 32 | 48.844 | 1.7 to 10.1 % | aaBaBaBACC |
| 10 | pair not linked | 16 | 48.889 | 0.0 to 0.1 % | aaaBaBaBAA |
| 10 | 1 quark linked, -1 | 32 | 48.902 | 1.7 to 10.1 % | aabbAACCBB |
| 10 | 1 quark linked, -2 | 10 | 52.392 | 12.0 to 20.4 % | aBaBaBCCCC |
| 10 | 1 quark linked, +1 | 32 | 52.465 | 1.3 to 7.8 % | aabbccAABB |
| 10 | 1 quark linked, -2 | 10 | 52.505 | 12.1 to 20.4 % | bAbAbACCCC |
| 10 | 1 quark linked, +1 | 32 | 52.537 | 1.3 to 7.8 % | aaccBaBaBA |
| 10 | 2 quarks linked, -1, +1 | 22 | 52.703 | 6.4 to 14.5 % | bccAbAbACC |
| 10 | 2 quarks linked, -1, +1 | 22 | 52.715 | 6.5 to 15.4 % | accBaBaCCB |
| 10 | 2 quarks linked, -1, +1 | 14 | 52.762 | 6.6 to 15.7 % | bAbAbACbbC |
| 10 | 2 quarks linked, -1, +1 | 14 | 52.775 | 6.7 to 14.4 % | acBBcBaBaB |
| 10 | 2 quarks linked, +1, +1 | 12 | 56.030 | 1.7 to 3.6 % | bcbbcAbAbA |
| 10 | 2 quarks linked, +1, +1 | 8 | 56.100 | 1.7 to 3.1 % | acbbcBaBaB |
| 10 | 2 quarks linked, +1, +1 | 10 | 56.175 | 1.8 to 3.5 % | accBaccBaB |
| 10 | 1 quark linked, +2 | 10 | 60.262 | 7.4 to 12.9 % | bccccAbAbA |
| 10 | 1 quark linked, +2 | 10 | 60.432 | 7.3 to 13.0 % | accccBaBaB |

**How to read it**

- **The first line is the q-ILP's answer:** the nucleon with the pair untouched. The next are 2 crossings higher.
- **"Pair not linked" with a chance above 0** means that the word still acts on the pair, although no quark is linked with it. The clearest case is the kind with 12 words at 10 crossings.
- **The chance** uses the rule "By particle state": squared length of the part in which the pair is active, divided by the total. It is an assumption of this work, not a rule of the paper. It is for the colour pair.
- **The chance belongs to a word, not to a kind.** Words of one kind close to the same link but differ in the order of the steps, so a range is shown.
- **It does not say how often a word occurs.** The q-ILP gives costs, not frequencies. For that one needs a weight per crossing and a time.

## What is general

These hold for any number of nucleons, and are proved for signed braid words in Lean (`QOU/BraidsAndKnots/StrandDeletion.lean`):

- Deleting strands is well defined on braids, never adds crossings, and turns a path of words into a path of words. A step of a path is a change of word for the same braid, or a loop of two strands put in or taken out.
- A nucleons, each with zero linking in pairs and not trivial, have at least 6A crossings in any word, however they are entangled with each other or with other strands. With an electron the least is 6A + 3.
- So the cheapest outcomes with a beta decay lie 3 crossings above those without, and an alpha that leaves costs nothing.

## What is not covered

- An outcome with an alpha needs at least five nucleons, 15 strands. Those words are not listed.
- Nucleons that swap quarks into groups that are not nucleons one by one. The bound 6A for those is by hand (energy note §5.3 b).
- Four values of q were tested, not a whole interval.
- The kinds are told apart by block values and links only. Two different closed braids could share them.

## Literature

The listing is a direct search; no source for it was looked for. The positivity of the trace behind the chances is `algebraic-gns-embedding` (Jones 1985, Wenzl 1988). The companion note is `2026-12-27-joint-alpha-beta-moves.md`.

The script (`outcomes.py`) and the raw lists were run in the working folder of the thread and are not in this repository.
